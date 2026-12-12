<#
.SYNOPSIS
    Regression test for the symbol semantic map under data/mappings/symbols.

.DESCRIPTION
    The symbol map is the only place an obfuscated identifier is given a meaning,
    so a schema slip, a duplicate claim or an identifier that does not exist in
    the archived tree has to be caught before anyone reads a name out of it. This
    test runs offline and asserts four things:

      1. Schema. Every module file parses, carries schema_version 1, names itself
         after its file, and every entry carries the required fields with values
         from the documented vocabularies. A `confirmed` entry must have a
         non-empty semantic name that is not the obfuscated name, and at least
         one evidence reference.
      2. Identifier integrity. The canonical identifier an entry carries must be
         the one its own owner/name/descriptor fields derive, no two entries in a
         module may claim the same identifier, and no identifier may be claimed by
         two modules.
      3. Index resolution. Every canonical identifier must resolve in the code
         index built by tools/analysis/code-index.py, checked with the map tool's
         own `coverage` join rather than with a second implementation.
      4. Reproducibility. `merge` over the module files must reproduce the
         committed data/mappings/symbol-map.json. This is the assertion that
         catches a merged document that nobody regenerated after the last module
         edit.

    The module files are the source of truth; the merged map is a build product.
    Nothing here writes into data/: the merged copy is produced in a temporary
    directory and removed afterwards.

.PARAMETER RepoRoot
    Repository root. Defaults to two levels above this script (tests/symbols).

.PARAMETER LocalArchive
    Root of the out-of-Git archive that holds the index database. Defaults to
    $env:MIMIKKO_LOCAL_ARCHIVE, then to the sibling `Mimikko-local` directory.

.PARAMETER Database
    Index database. Defaults to <local-archive>/index/mimikko-index.sqlite.

.PARAMETER Quiet
    Print only failures and the summary.

.OUTPUTS
    One "check=... result=PASS|FAIL|SKIP" line per assertion, then a summary line
    and a result line. Exit codes: 0 passed or skipped, 1 at least one failure.

.EXAMPLE
    pwsh -File tests/symbols/Test-SymbolMap.ps1

.EXAMPLE
    pwsh -File tests/symbols/Test-SymbolMap.ps1 -Quiet
#>
[CmdletBinding()]
param(
    [string]$RepoRoot,
    [string]$LocalArchive,
    [string]$Database,
    [switch]$Quiet
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$script:Failures = New-Object System.Collections.Generic.List[string]
$script:PassCount = 0
$script:SkipCount = 0

function Write-Check {
    param([string]$Name, [bool]$Ok, [string]$Detail)
    if ($Ok) {
        $script:PassCount++
        if (-not $Quiet) { Write-Output ('check={0} result=PASS detail={1}' -f $Name, $Detail) }
    } else {
        $script:Failures.Add("$Name : $Detail")
        Write-Output ('check={0} result=FAIL detail={1}' -f $Name, $Detail)
    }
}

function Write-Skip {
    param([string]$Name, [string]$Reason)
    $script:SkipCount++
    Write-Output ('check={0} result=SKIP detail={1}' -f $Name, $Reason)
}

function Invoke-Native {
    # Runs an external command and captures stdout+stderr without turning the
    # child's stderr into a terminating error under $ErrorActionPreference=Stop.
    param([string]$Exe, [string[]]$Arguments)
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $output = & $Exe @Arguments 2>&1
        return @{ Exit = $LASTEXITCODE; Out = $output }
    } finally {
        $ErrorActionPreference = $previous
    }
}

function Get-Detail {
    param([int]$Count, [string[]]$Items, [string]$OkText)
    if ($Count -eq 0) { return $OkText }
    return (($Items | Select-Object -First 3) -join '; ')
}

function Get-EntryValue {
    param($Entry, [string]$Key)
    if ($null -eq $Entry) { return $null }
    if ($Entry.PSObject.Properties.Name -contains $Key) { return $Entry.$Key }
    return $null
}

function Get-CanonicalId {
    # Mirrors the derivation in tools/analysis/symbol-map.py: symbol_id().
    param($Entry)
    $kind = [string](Get-EntryValue -Entry $Entry -Key 'kind')
    $owner = [string](Get-EntryValue -Entry $Entry -Key 'owner')
    $name = [string](Get-EntryValue -Entry $Entry -Key 'name')
    switch ($kind) {
        'class' {
            $id = [string](Get-EntryValue -Entry $Entry -Key 'id')
            if (-not [string]::IsNullOrWhiteSpace($id)) { return $id }
            return $owner
        }
        'field' {
            $type = [string](Get-EntryValue -Entry $Entry -Key 'type')
            return ('{0}->{1}:{2}' -f $owner, $name, $type)
        }
        default {
            $descriptor = [string](Get-EntryValue -Entry $Entry -Key 'descriptor')
            return ('{0}->{1}{2}' -f $owner, $name, $descriptor)
        }
    }
}

$here = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($here)) { throw 'Cannot resolve $PSScriptRoot; run this script from a file.' }
if ([string]::IsNullOrWhiteSpace($RepoRoot)) {
    $RepoRoot = [System.IO.Path]::GetFullPath((Join-Path $here '..\..'))
} else {
    $RepoRoot = [System.IO.Path]::GetFullPath($RepoRoot)
}
if ([string]::IsNullOrWhiteSpace($LocalArchive)) {
    $LocalArchive = if ($env:MIMIKKO_LOCAL_ARCHIVE) { $env:MIMIKKO_LOCAL_ARCHIVE } else { Join-Path (Split-Path -Parent $RepoRoot) 'Mimikko-local' }
}
if ([string]::IsNullOrWhiteSpace($Database)) { $Database = Join-Path $LocalArchive 'index/mimikko-index.sqlite' }

$symbolsDir = Join-Path $RepoRoot 'data/mappings/symbols'
$mergedPath = Join-Path $RepoRoot 'data/mappings/symbol-map.json'
$tool = Join-Path $RepoRoot 'tools/analysis/symbol-map.py'
$indexTool = Join-Path $RepoRoot 'tools/analysis/code-index.py'

Write-Output "repo_root=$RepoRoot"
Write-Output "symbols_dir=$symbolsDir"
Write-Output "database=$Database"

$knownKinds = @('class', 'method', 'field')
$knownConfidence = @('high', 'medium', 'low')
$knownStatus = @('confirmed', 'candidate', 'no-rename', 'undetermined', 'third-party', 'compiler-generated')
$requiredFields = @('id', 'owner', 'kind', 'name', 'descriptor', 'type', 'semantic_name', 'module', 'description', 'confidence', 'status', 'evidence', 'alternatives')

Write-Check -Name 'symbols_directory_present' -Ok (Test-Path -LiteralPath $symbolsDir) -Detail $symbolsDir
Write-Check -Name 'symbol_map_tool_present' -Ok (Test-Path -LiteralPath $tool) -Detail $tool
if (-not (Test-Path -LiteralPath $symbolsDir) -or -not (Test-Path -LiteralPath $tool)) {
    Write-Output ("passed={0} skipped={1} failed={2}" -f $script:PassCount, $script:SkipCount, $script:Failures.Count)
    Write-Output 'result=FAIL'
    foreach ($failure in $script:Failures) { Write-Output "failure=$failure" }
    exit 1
}

$python = Get-Command python -ErrorAction SilentlyContinue
if ($null -eq $python) { $python = Get-Command py -ErrorAction SilentlyContinue }

# --- per-module schema, identifier integrity and evidence ------------------
$moduleFiles = @(Get-ChildItem -LiteralPath $symbolsDir -Filter '*.json' -File | Sort-Object Name)
Write-Check -Name 'module_files_present' -Ok ($moduleFiles.Count -gt 0) -Detail ("modules=" + $moduleFiles.Count)

$claimedBy = @{}
$totalEntries = 0
foreach ($moduleFile in $moduleFiles) {
    $label = $moduleFile.Name
    $payload = $null
    try {
        $payload = Get-Content -LiteralPath $moduleFile.FullName -Raw | ConvertFrom-Json
    } catch {
        Write-Check -Name ("parse_" + $label) -Ok $false -Detail ("not valid JSON: " + $_.Exception.Message)
        continue
    }
    Write-Check -Name ("parse_" + $label) -Ok ($null -ne $payload) -Detail 'valid JSON'

    $schemaVersion = Get-EntryValue -Entry $payload -Key 'schema_version'
    Write-Check -Name ("schema_version_" + $label) -Ok ("$schemaVersion" -eq '1') -Detail ("schema_version=" + $schemaVersion + ' expected=1')

    $expectedModule = [System.IO.Path]::GetFileNameWithoutExtension($label)
    $declaredModule = [string](Get-EntryValue -Entry $payload -Key 'module')
    Write-Check -Name ("module_name_" + $label) -Ok ($declaredModule -eq $expectedModule) -Detail ("module=" + $declaredModule + ' expected=' + $expectedModule)

    $generated = [string](Get-EntryValue -Entry $payload -Key 'generated')
    Write-Check -Name ("generated_date_" + $label) -Ok ($generated -match '^\d{4}-\d{2}-\d{2}$') -Detail ("generated=" + $generated)

    $entries = @(Get-EntryValue -Entry $payload -Key 'symbols')
    Write-Check -Name ("symbols_present_" + $label) -Ok ($entries.Count -gt 0) -Detail ("symbols=" + $entries.Count)
    $totalEntries += $entries.Count

    $missingFields = New-Object System.Collections.Generic.List[string]
    $badKind = New-Object System.Collections.Generic.List[string]
    $badConfidence = New-Object System.Collections.Generic.List[string]
    $badStatus = New-Object System.Collections.Generic.List[string]
    $badEvidence = New-Object System.Collections.Generic.List[string]
    $badSemantic = New-Object System.Collections.Generic.List[string]
    $idDrift = New-Object System.Collections.Generic.List[string]
    $duplicates = New-Object System.Collections.Generic.List[string]
    $seen = @{}
    $confirmed = 0

    foreach ($entry in $entries) {
        $canonical = Get-CanonicalId -Entry $entry
        $obfuscatedName = [string](Get-EntryValue -Entry $entry -Key 'name')

        $absent = @($requiredFields | Where-Object { -not ($entry.PSObject.Properties.Name -contains $_) })
        if ($absent.Count -gt 0) { $missingFields.Add($canonical + ' missing:' + ($absent -join ',')) }

        $kind = [string](Get-EntryValue -Entry $entry -Key 'kind')
        if ($knownKinds -notcontains $kind) { $badKind.Add($canonical + '=' + $kind) }
        $confidence = [string](Get-EntryValue -Entry $entry -Key 'confidence')
        if ($knownConfidence -notcontains $confidence) { $badConfidence.Add($canonical + '=' + $confidence) }
        $status = [string](Get-EntryValue -Entry $entry -Key 'status')
        if ($knownStatus -notcontains $status) { $badStatus.Add($canonical + '=' + $status) }

        $declaredId = [string](Get-EntryValue -Entry $entry -Key 'id')
        if (-not [string]::IsNullOrWhiteSpace($declaredId) -and $declaredId -ne $canonical) {
            $idDrift.Add($declaredId + ' derives ' + $canonical)
        }

        if ($seen.ContainsKey($canonical)) {
            $duplicates.Add($canonical)
        } else {
            $seen[$canonical] = $true
            if ($claimedBy.ContainsKey($canonical)) {
                $duplicates.Add($canonical + ' (also claimed by ' + $claimedBy[$canonical] + ')')
            } else {
                $claimedBy[$canonical] = $label
            }
        }

        if ($status -eq 'confirmed') {
            $confirmed++
            $semantic = [string](Get-EntryValue -Entry $entry -Key 'semantic_name')
            if ([string]::IsNullOrWhiteSpace($semantic)) {
                $badSemantic.Add($canonical + ' confirmed without a semantic name')
            } elseif ($semantic -eq $obfuscatedName) {
                $badSemantic.Add($canonical + ' semantic name restates the obfuscated name')
            }
            $evidence = @(Get-EntryValue -Entry $entry -Key 'evidence' | Where-Object { -not [string]::IsNullOrWhiteSpace([string]$_) })
            if ($evidence.Count -eq 0) { $badEvidence.Add($canonical + ' confirmed without evidence') }
        }
    }

    Write-Check -Name ("required_fields_" + $label) -Ok ($missingFields.Count -eq 0) -Detail (Get-Detail -Count $missingFields.Count -Items $missingFields -OkText 'every entry carries the required keys')
    Write-Check -Name ("kinds_" + $label) -Ok ($badKind.Count -eq 0) -Detail (Get-Detail -Count $badKind.Count -Items $badKind -OkText 'class|method|field')
    Write-Check -Name ("confidence_" + $label) -Ok ($badConfidence.Count -eq 0) -Detail (Get-Detail -Count $badConfidence.Count -Items $badConfidence -OkText 'high|medium|low')
    Write-Check -Name ("status_" + $label) -Ok ($badStatus.Count -eq 0) -Detail (Get-Detail -Count $badStatus.Count -Items $badStatus -OkText ($knownStatus -join '|'))
    Write-Check -Name ("id_matches_derivation_" + $label) -Ok ($idDrift.Count -eq 0) -Detail (Get-Detail -Count $idDrift.Count -Items $idDrift -OkText 'the id field is the owner/name/descriptor derivation')
    Write-Check -Name ("no_duplicate_ids_" + $label) -Ok ($duplicates.Count -eq 0) -Detail (Get-Detail -Count $duplicates.Count -Items $duplicates -OkText 'no identifier claimed twice')
    $semanticProblems = @($badSemantic) + @($badEvidence)
    Write-Check -Name ("confirmed_has_name_and_evidence_" + $label) -Ok ($semanticProblems.Count -eq 0) -Detail (Get-Detail -Count $semanticProblems.Count -Items $semanticProblems -OkText ("confirmed=" + $confirmed))

    if ($null -ne $python) {
        $validateRun = Invoke-Native -Exe $python.Source -Arguments @($tool, 'validate', $moduleFile.FullName)
        foreach ($line in $validateRun.Out) { if (-not $Quiet) { Write-Output ("log=" + $line) } }
        Write-Check -Name ("tool_validate_" + $label) -Ok ($validateRun.Exit -eq 0) -Detail ("exit=" + $validateRun.Exit + ' expected=0')
    }
}

Write-Output ("modules={0} symbols={1}" -f $moduleFiles.Count, $totalEntries)

# --- index resolution through the map tool's own join ----------------------
if ($null -eq $python) {
    Write-Skip -Name 'index_resolution' -Reason 'python is not on PATH; the symbol-map tool cannot be run'
    Write-Skip -Name 'merge_reproducibility' -Reason 'python is not on PATH; the symbol-map tool cannot be run'
} elseif (-not (Test-Path -LiteralPath $Database)) {
    Write-Skip -Name 'index_resolution' -Reason ("index database not present at '$Database'; it is excluded from version control and built by code-index.py build")
    Write-Skip -Name 'merge_reproducibility' -Reason 'depends on the merged copy produced for the index check'
} else {
    $scratch = Join-Path ([System.IO.Path]::GetTempPath()) ('mimikko-symbolmap-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
    New-Item -ItemType Directory -Path $scratch -Force | Out-Null
    try {
        $freshPath = Join-Path $scratch 'symbol-map.json'
        $mergeRun = Invoke-Native -Exe $python.Source -Arguments @($tool, 'merge', '-i', $symbolsDir, '-o', $freshPath)
        foreach ($line in $mergeRun.Out) { if (-not $Quiet) { Write-Output ("log=" + $line) } }
        Write-Check -Name 'tool_merge' -Ok ($mergeRun.Exit -eq 0) -Detail ("exit=" + $mergeRun.Exit + ' expected=0')

        if ($mergeRun.Exit -eq 0 -and (Test-Path -LiteralPath $freshPath)) {
            $coverageRun = Invoke-Native -Exe $python.Source -Arguments @($tool, 'coverage', $freshPath, $Database)
            $coverageText = ($coverageRun.Out | Out-String)
            foreach ($line in $coverageRun.Out) { if (-not $Quiet) { Write-Output ("log=" + $line) } }
            $unknown = if ($coverageText -match '"unknown_ids"\s*:\s*(\d+)') { [int]$Matches[1] } else { -1 }
            Write-Check -Name 'index_resolution' -Ok (($coverageRun.Exit -eq 0) -and ($unknown -eq 0)) -Detail ("exit=" + $coverageRun.Exit + " unknown_ids=" + $unknown + ' expected=0/0')

            $fresh = Get-Content -LiteralPath $freshPath -Raw | ConvertFrom-Json
            Write-Check -Name 'merged_map_present' -Ok (Test-Path -LiteralPath $mergedPath) -Detail $mergedPath
            if (Test-Path -LiteralPath $mergedPath) {
                $committed = Get-Content -LiteralPath $mergedPath -Raw | ConvertFrom-Json
                $freshCount = [int](Get-EntryValue -Entry $fresh.counts -Key 'symbols')
                $committedCount = [int](Get-EntryValue -Entry $committed.counts -Key 'symbols')
                Write-Check -Name 'merged_symbol_count_reproducible' -Ok ($freshCount -eq $committedCount) -Detail ("committed=" + $committedCount + ' regenerated=' + $freshCount)

                $freshModules = @((Get-EntryValue -Entry $fresh.counts -Key 'by_module').PSObject.Properties.Name | Sort-Object)
                $committedModules = @((Get-EntryValue -Entry $committed.counts -Key 'by_module').PSObject.Properties.Name | Sort-Object)
                $moduleDiff = (Compare-Object -ReferenceObject $committedModules -DifferenceObject $freshModules)
                $moduleDetail = if ($null -eq $moduleDiff) { 'modules=' + ($freshModules -join ',') } else { 'committed=' + ($committedModules -join ',') + ' regenerated=' + ($freshModules -join ',') }
                Write-Check -Name 'merged_module_set_reproducible' -Ok ($null -eq $moduleDiff) -Detail $moduleDetail

                $freshIds = @($fresh.symbols | ForEach-Object { Get-CanonicalId -Entry $_ } | Sort-Object -Unique)
                $committedIds = @($committed.symbols | ForEach-Object { [string](Get-EntryValue -Entry $_ -Key 'id') } | Sort-Object -Unique)
                $idDiff = (Compare-Object -ReferenceObject $committedIds -DifferenceObject $freshIds)
                $driftCount = if ($null -eq $idDiff) { 0 } else { @($idDiff).Count }
                Write-Check -Name 'merged_ids_reproducible' -Ok ($driftCount -eq 0) -Detail ("committed_ids=" + $committedIds.Count + ' regenerated_ids=' + $freshIds.Count + ' differing=' + $driftCount + ' (run: python tools/analysis/symbol-map.py merge -i data/mappings/symbols -o data/mappings/symbol-map.json)')
            }
        } else {
            Write-Skip -Name 'index_resolution' -Reason 'merge did not produce a map; the join cannot be measured'
            Write-Skip -Name 'merge_reproducibility' -Reason 'merge did not produce a map'
        }
    } finally {
        if (Test-Path -LiteralPath $scratch) { Remove-Item -LiteralPath $scratch -Recurse -Force }
    }
}

Write-Output ("passed={0} skipped={1} failed={2}" -f $script:PassCount, $script:SkipCount, $script:Failures.Count)
if ($script:Failures.Count -gt 0) {
    Write-Output 'result=FAIL'
    foreach ($failure in $script:Failures) { Write-Output "failure=$failure" }
    exit 1
}
Write-Output 'result=PASS'
exit 0
