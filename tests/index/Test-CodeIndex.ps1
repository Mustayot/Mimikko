<#
.SYNOPSIS
    Availability and self-consistency test for the code index of the archived
    smali tree.

.DESCRIPTION
    Every research claim in this repository that was measured rather than read
    comes out of the SQLite index built by tools/analysis/code-index.py, so the
    index has to be present, complete and internally consistent before anyone
    quotes a number from it. This test asserts six things, all with read-only
    queries:

      1. Presence. The database file and the tool exist, and all fourteen
         documented tables are in it.
      2. Non-emptiness. Every table has rows.
      3. Agreement with the tree. The class count equals the file count equals
         the number of .smali files actually on disk under archived/decoded.
      4. Referential integrity. No method, field, interface, call, field
         reference or type reference points at a class that is not in the table;
         every method is abstract, native or has instructions.
      5. Query surface. class, method, strings, callers and search each return
         results for a known symbol and exit 0.
      6. Line ranges. A sample of methods is re-read from the frozen smali and
         each row's first_line/last_line must cut a non-empty .method block; an
         index whose line ranges had drifted would silently print the wrong body.

    Two failure paths are asserted rather than assumed: a non-SELECT statement
    must be refused with exit 2, and an absent class must exit non-zero.

    The index is never rebuilt here. Rebuilding is slow, it writes 136 MB into the
    out-of-Git archive, and it would race any other agent that is querying the
    database. When the database is absent this test reports SKIP, so a fresh clone
    stays green.

.PARAMETER RepoRoot
    Repository root. Defaults to two levels above this script (tests/index).

.PARAMETER LocalArchive
    Root of the out-of-Git archive that holds the index. Defaults to
    $env:MIMIKKO_LOCAL_ARCHIVE, then to the sibling `Mimikko-local` directory.

.PARAMETER Database
    Index database. Defaults to <local-archive>/index/mimikko-index.sqlite.

.PARAMETER SampleSize
    How many method line ranges to re-read from the smali. Defaults to 25.

.PARAMETER Quiet
    Print only failures and the summary.

.OUTPUTS
    One "check=... result=PASS|FAIL|SKIP" line per assertion, then a summary line
    and a result line. Exit codes: 0 passed or skipped, 1 at least one failure.

.EXAMPLE
    pwsh -File tests/index/Test-CodeIndex.ps1

.EXAMPLE
    pwsh -File tests/index/Test-CodeIndex.ps1 -SampleSize 100 -Quiet
#>
[CmdletBinding()]
param(
    [string]$RepoRoot,
    [string]$LocalArchive,
    [string]$Database,
    [int]$SampleSize = 25,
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

function Invoke-IndexSql {
    # Runs one read-only query through the tool's documented escape hatch and
    # returns the rows as arrays of cells. The first output line is the header.
    param([string]$PythonExe, [string]$Tool, [string]$Db, [string]$Query)
    $run = Invoke-Native -Exe $PythonExe -Arguments @($Tool, 'sql', $Db, $Query)
    $rows = New-Object System.Collections.Generic.List[string[]]
    $first = $true
    foreach ($line in $run.Out) {
        $text = [string]$line
        if ($first) { $first = $false; continue }
        if ([string]::IsNullOrWhiteSpace($text)) { continue }
        $rows.Add(@($text -split ' \| '))
    }
    return @{ Exit = $run.Exit; Rows = $rows; Raw = ($run.Out | Out-String) }
}

function Invoke-IndexCount {
    # Returns -1 when the query did not run or did not produce one integer.
    param([string]$PythonExe, [string]$Tool, [string]$Db, [string]$Query)
    $result = Invoke-IndexSql -PythonExe $PythonExe -Tool $Tool -Db $Db -Query $Query
    if ($result.Exit -ne 0) { return -1 }
    if ($result.Rows.Count -lt 1) { return -1 }
    $cell = [string]$result.Rows[0][0]
    $value = 0
    if ([int]::TryParse($cell.Trim(), [ref]$value)) { return $value }
    return -1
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

$tool = Join-Path $RepoRoot 'tools/analysis/code-index.py'
$tree = Join-Path $RepoRoot 'archived/decoded'

Write-Output "repo_root=$RepoRoot"
Write-Output "database=$Database"

$expectedTables = @('annotations', 'calls', 'classes', 'field_refs', 'fields', 'files', 'interfaces',
    'manifest_components', 'methods', 'native_loads', 'res_names', 'resources', 'strings', 'type_refs')

Write-Check -Name 'index_tool_present' -Ok (Test-Path -LiteralPath $tool) -Detail $tool
Write-Check -Name 'archived_tree_present' -Ok (Test-Path -LiteralPath $tree) -Detail $tree
if (-not (Test-Path -LiteralPath $tool) -or -not (Test-Path -LiteralPath $tree)) {
    Write-Output ("passed={0} skipped={1} failed={2}" -f $script:PassCount, $script:SkipCount, $script:Failures.Count)
    Write-Output 'result=FAIL'
    foreach ($failure in $script:Failures) { Write-Output "failure=$failure" }
    exit 1
}

$python = Get-Command python -ErrorAction SilentlyContinue
if ($null -eq $python) { $python = Get-Command py -ErrorAction SilentlyContinue }

if ($null -eq $python) {
    Write-Skip -Name 'index_census' -Reason 'python is not on PATH; the code-index tool cannot be run'
    Write-Skip -Name 'index_queries' -Reason 'python is not on PATH; the code-index tool cannot be run'
    Write-Skip -Name 'index_failure_paths' -Reason 'python is not on PATH; the code-index tool cannot be run'
} elseif (-not (Test-Path -LiteralPath $Database)) {
    Write-Skip -Name 'index_census' -Reason ("index database not present at '$Database'; it is excluded from version control and built by code-index.py build")
    Write-Skip -Name 'index_queries' -Reason 'no index database'
    Write-Skip -Name 'index_failure_paths' -Reason 'no index database'
} else {
    $py = $python.Source
    Write-Output ("index_bytes=" + (Get-Item -LiteralPath $Database).Length)

    # --- 1. tables present -------------------------------------------------
    $tableResult = Invoke-IndexSql -PythonExe $py -Tool $tool -Db $Database -Query "select name from sqlite_master where type='table' order by name"
    $presentTables = @($tableResult.Rows | ForEach-Object { ([string]($_[0])).Trim() })
    $missingTables = @($expectedTables | Where-Object { $presentTables -notcontains $_ })
    Write-Check -Name 'documented_tables_present' -Ok (($tableResult.Exit -eq 0) -and ($missingTables.Count -eq 0)) -Detail ("exit=" + $tableResult.Exit + ' tables=' + $presentTables.Count + ' missing=' + ($missingTables -join ','))

    # --- 2. every table non-empty -----------------------------------------
    $emptyTables = New-Object System.Collections.Generic.List[string]
    $counts = @{}
    foreach ($tableName in $expectedTables) {
        if ($missingTables -contains $tableName) { continue }
        $count = Invoke-IndexCount -PythonExe $py -Tool $tool -Db $Database -Query ("select count(*) as n from " + $tableName)
        $counts[$tableName] = $count
        if ($count -le 0) { $emptyTables.Add(($tableName + '=' + $count)) }
    }
    Write-Check -Name 'documented_tables_nonempty' -Ok ($emptyTables.Count -eq 0) -Detail ((@($expectedTables | ForEach-Object { $_ + '=' + $counts[$_] })) -join ' ')

    # --- 3. agreement with the tree ---------------------------------------
    $smaliCount = 0
    foreach ($dexRoot in @('smali', 'smali_classes2', 'smali_classes3', 'smali_classes4')) {
        $dexDir = Join-Path $tree $dexRoot
        if (Test-Path -LiteralPath $dexDir) {
            $smaliCount += @([System.IO.Directory]::EnumerateFiles($dexDir, '*.smali', [System.IO.SearchOption]::AllDirectories)).Count
        }
    }
    Write-Check -Name 'classes_equal_files' -Ok (($counts['classes'] -gt 0) -and ($counts['classes'] -eq $counts['files'])) -Detail ("classes=" + $counts['classes'] + ' files=' + $counts['files'])
    Write-Check -Name 'classes_equal_smali_on_disk' -Ok ($counts['classes'] -eq $smaliCount) -Detail ("classes=" + $counts['classes'] + ' smali_files_on_disk=' + $smaliCount)

    # --- 4. referential integrity -----------------------------------------
    $orphanQueries = [ordered]@{
        'methods'     = 'select count(*) as n from methods m left join classes c on c.id = m.class_id where c.id is null'
        'fields'      = 'select count(*) as n from fields f left join classes c on c.id = f.class_id where c.id is null'
        'interfaces'  = 'select count(*) as n from interfaces i left join classes c on c.id = i.class_id where c.id is null'
        'calls'       = 'select count(*) as n from calls k left join methods m on m.id = k.method_id where m.id is null'
        'field_refs'  = 'select count(*) as n from field_refs r left join methods m on m.id = r.method_id where m.id is null'
        'type_refs'   = 'select count(*) as n from type_refs t left join methods m on m.id = t.method_id where m.id is null'
        'strings'     = 'select count(*) as n from strings s left join classes c on c.id = s.class_id where c.id is null'
    }
    $orphans = New-Object System.Collections.Generic.List[string]
    foreach ($key in $orphanQueries.Keys) {
        $count = Invoke-IndexCount -PythonExe $py -Tool $tool -Db $Database -Query $orphanQueries[$key]
        if ($count -ne 0) { $orphans.Add(($key + '=' + $count)) }
    }
    Write-Check -Name 'no_orphan_rows' -Ok ($orphans.Count -eq 0) -Detail ($(if ($orphans.Count -eq 0) { 'every child row resolves to its owner' } else { $orphans -join ' ' }))

    $abstractCount = Invoke-IndexCount -PythonExe $py -Tool $tool -Db $Database -Query 'select count(*) as n from methods where is_abstract = 1'
    $nativeCount = Invoke-IndexCount -PythonExe $py -Tool $tool -Db $Database -Query 'select count(*) as n from methods where is_native = 1'
    $emptyBodied = Invoke-IndexCount -PythonExe $py -Tool $tool -Db $Database -Query 'select count(*) as n from methods where is_abstract = 0 and is_native = 0 and insns = 0'
    Write-Check -Name 'every_method_has_a_body_or_a_reason' -Ok ($emptyBodied -eq 0) -Detail ("abstract=" + $abstractCount + ' native=' + $nativeCount + ' empty_non_abstract=' + $emptyBodied)

    $abstractSplit = Invoke-IndexCount -PythonExe $py -Tool $tool -Db $Database -Query 'select count(*) as n from methods where is_abstract in (0,1)'
    Write-Check -Name 'abstract_flag_is_total' -Ok ($abstractSplit -eq $counts['methods']) -Detail ("flagged=" + $abstractSplit + ' methods=' + $counts['methods'])

    # --- 5. query surface --------------------------------------------------
    $classRun = Invoke-Native -Exe $py -Arguments @($tool, 'class', $Database, 'Ldef/ath;')
    $classText = ($classRun.Out | Out-String)
    Write-Check -Name 'query_class_known_symbol' -Ok (($classRun.Exit -eq 0) -and ($classText -match 'fields \(\d+\)') -and ($classText -match 'methods \(\d+\)')) -Detail ("exit=" + $classRun.Exit + ' keys_class_with_members')

    $methodRun = Invoke-Native -Exe $py -Arguments @($tool, 'method', $Database, 'Ldef/ath;-><clinit>()V')
    $methodText = ($methodRun.Out | Out-String)
    Write-Check -Name 'query_method_prints_smali' -Ok (($methodRun.Exit -eq 0) -and ($methodText -match '\.method ') -and ($methodText -match 'lines=\d+-\d+')) -Detail ("exit=" + $methodRun.Exit + ' reports_a_line_range_and_a_body')

    $stringsRun = Invoke-Native -Exe $py -Arguments @($tool, 'strings', $Database, '--regex', 'mimikko\.cn')
    Write-Check -Name 'query_strings_returns_rows' -Ok (($stringsRun.Exit -eq 0) -and (@($stringsRun.Out).Count -gt 1)) -Detail ("exit=" + $stringsRun.Exit + ' rows=' + (@($stringsRun.Out).Count - 1))

    $callersRun = Invoke-Native -Exe $py -Arguments @($tool, 'callers', $Database, 'Lcom/android/launcher3/CellLayout;->hz()Z')
    $callersText = ($callersRun.Out | Out-String)
    Write-Check -Name 'query_callers_returns_sites' -Ok (($callersRun.Exit -eq 0) -and ($callersText -match 'call site')) -Detail ("exit=" + $callersRun.Exit)

    $searchRun = Invoke-Native -Exe $py -Arguments @($tool, 'search', $Database, 'BufferedOutputStream')
    Write-Check -Name 'query_search_returns_rows' -Ok (($searchRun.Exit -eq 0) -and (@($searchRun.Out).Count -gt 1)) -Detail ("exit=" + $searchRun.Exit + ' rows=' + (@($searchRun.Out).Count - 1))

    $statsRun = Invoke-Native -Exe $py -Arguments @($tool, 'stats', $Database)
    $statsExit = $statsRun.Exit
    $statsClasses = -1; $statsMethods = -1; $statsFields = -1
    foreach ($line in $statsRun.Out) {
        $text = [string]$line
        if ($text -match '^classes\s+(\d+)$') { $statsClasses = [int]$Matches[1] }
        if ($text -match '^methods\s+(\d+)$') { $statsMethods = [int]$Matches[1] }
        if ($text -match '^fields\s+(\d+)$') { $statsFields = [int]$Matches[1] }
    }
    Write-Check -Name 'stats_agrees_with_sql' -Ok (($statsExit -eq 0) -and ($statsClasses -eq $counts['classes']) -and ($statsMethods -eq $counts['methods']) -and ($statsFields -eq $counts['fields'])) -Detail ("stats=" + $statsClasses + '/' + $statsMethods + '/' + $statsFields + ' sql=' + $counts['classes'] + '/' + $counts['methods'] + '/' + $counts['fields'])

    # --- 6. line ranges cut a real method ---------------------------------
    $sampleQuery = 'select c.smali_path, m.first_line, m.last_line, m.name from methods m join classes c on c.id = m.class_id where m.is_abstract = 0 and m.id % 4000 = 7 order by m.id limit ' + $SampleSize
    $sampleResult = Invoke-IndexSql -PythonExe $py -Tool $tool -Db $Database -Query $sampleQuery
    $badSlices = New-Object System.Collections.Generic.List[string]
    $checked = 0
    if ($sampleResult.Exit -eq 0) {
        foreach ($row in $sampleResult.Rows) {
            if ($row.Count -lt 4) { continue }
            $relative = [string]$row[0]
            $firstLine = 0; $lastLine = 0
            if (-not [int]::TryParse(([string]$row[1]).Trim(), [ref]$firstLine)) { continue }
            if (-not [int]::TryParse(([string]$row[2]).Trim(), [ref]$lastLine)) { continue }
            $full = Join-Path $RepoRoot $relative
            if (-not [System.IO.File]::Exists($full)) {
                $badSlices.Add(($relative + ' missing'))
                continue
            }
            $lines = [System.IO.File]::ReadAllLines($full)
            if (($firstLine -lt 1) -or ($lastLine -lt $firstLine) -or ($lastLine -gt $lines.Count)) {
                $badSlices.Add(($relative + ':' + $firstLine + '-' + $lastLine + ' outside 1-' + $lines.Count))
                continue
            }
            $slice = $lines[($firstLine - 1)..($lastLine - 1)] -join "`n"
            if (($slice -notmatch '\.method ') -or ($slice -notmatch '\.end method')) {
                $badSlices.Add(($relative + ':' + $firstLine + '-' + $lastLine + ' does not cut a method block'))
                continue
            }
            $checked++
        }
    }
    Write-Check -Name 'line_ranges_cut_a_method' -Ok (($sampleResult.Exit -eq 0) -and ($checked -gt 0) -and ($checked -eq $sampleResult.Rows.Count) -and ($badSlices.Count -eq 0)) -Detail ($(if ($badSlices.Count -eq 0) { 'slices_verified=' + $checked + ' of ' + $sampleResult.Rows.Count + ' sampled' } else { 'slices_verified=' + $checked + ' bad=' + (($badSlices | Select-Object -First 3) -join '; ') }))

    # --- failure paths -----------------------------------------------------
    $beforeDelete = Invoke-IndexCount -PythonExe $py -Tool $tool -Db $Database -Query 'select count(*) as n from classes'
    $deleteRun = Invoke-Native -Exe $py -Arguments @($tool, 'sql', $Database, 'delete from classes')
    $deleteText = ($deleteRun.Out | Out-String)
    $afterDelete = Invoke-IndexCount -PythonExe $py -Tool $tool -Db $Database -Query 'select count(*) as n from classes'
    Write-Check -Name 'sql_refuses_a_mutation' -Ok (($deleteRun.Exit -eq 2) -and ($deleteText -match 'only SELECT')) -Detail ("exit=" + $deleteRun.Exit + ' expected=2')
    Write-Check -Name 'sql_refusal_changed_nothing' -Ok (($beforeDelete -gt 0) -and ($beforeDelete -eq $afterDelete)) -Detail ("classes_before=" + $beforeDelete + ' classes_after=' + $afterDelete)

    $absentRun = Invoke-Native -Exe $py -Arguments @($tool, 'class', $Database, 'Ldef/__absent__;')
    Write-Check -Name 'query_absent_class_fails' -Ok ($absentRun.Exit -ne 0) -Detail ("exit=" + $absentRun.Exit + ' expected=non-zero')
}

Write-Output ("passed={0} skipped={1} failed={2}" -f $script:PassCount, $script:SkipCount, $script:Failures.Count)
if ($script:Failures.Count -gt 0) {
    Write-Output 'result=FAIL'
    foreach ($failure in $script:Failures) { Write-Output "failure=$failure" }
    exit 1
}
Write-Output 'result=PASS'
exit 0
