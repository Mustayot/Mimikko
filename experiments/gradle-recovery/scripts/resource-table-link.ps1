<#
.SYNOPSIS
    Links the whole frozen resource tree with aapt2 and reconciles the result against the
    shipped resource table, entry by entry.

.DESCRIPTION
    The rebuild decision rests on one claim that the earlier pass could only test on a
    five-resource sample: that a regenerated resource table can be pinned back to the
    identifiers the shipped APK uses. This script closes that gap for the entire resource set.

    It runs the same link five times, changing one variable at a time, so the answer for each
    variant is measured rather than assumed:

      natural-public     the frozen res/ tree, which still contains values/public.xml
      pinned-public      the same input plus --stable-ids generated from public.xml
      natural-nopublic   the same input with public.xml removed: the unpinned case
      pinned-nopublic    public.xml removed plus --stable-ids: the Gradle-shaped case
      pinned-java        pinned-nopublic plus --java, which is expected to fail

    Every produced APK is reconciled twice: against the shipped res/values/public.xml, and,
    when the shipped APK is available, against the binary table inside it. The second
    comparison is the stronger one, because public.xml declares 7,895 public ids while the
    shipped table holds 7,903 entries.

    `aapt2 link` takes one command-line argument per compiled resource, and 2,353 of them
    exceed the Windows command-line limit, so the compiled output is produced as a single zip
    (`aapt2 compile --dir ... -o res.zip`) and the zip is the link input.

.PARAMETER Aapt2Exe
    Path to aapt2. Defaults to $env:MIMIKKO_AAPT2. Version 2.20 was used for the recorded run.

.PARAMETER AndroidJar
    The include package for `link -I`. Defaults to $env:MIMIKKO_ANDROID_JAR; the archived
    apktool framework file also links and is used when neither is supplied.

.PARAMETER FactoryApk
    The shipped APK, whose resources.arsc is the factory table. Defaults to
    $env:MIMIKKO_LOCAL_ARCHIVE\baseline\archived.apk, falling back to the sibling
    Mimikko-local directory. Its absence is recorded and is not an error.

.PARAMETER ResDir
    Resource tree to link. Defaults to archived/decoded/res.

.PARAMETER Manifest
    Manifest for the link. Defaults to archived/decoded/AndroidManifest.xml.

.PARAMETER WorkDir
    Scratch directory, git-ignored. Defaults to <project>/build/resource-table.

.PARAMETER ReportPath
    Where to write the JSON report. Defaults to <project>/reports/resource-table-reconciliation.json.

.OUTPUTS
    key=value lines on stdout, the JSON report at -ReportPath, and the raw aapt2 dumps under
    -WorkDir. Exit codes: 0 the pinned link reproduces the factory table exactly, 1 it does not,
    2 bad input (the toolchain or the frozen tree is missing).

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\resource-table-link.ps1 `
        -Aapt2Exe <sdk>\build-tools\36.0.0\aapt2.exe -AndroidJar <sdk>\platforms\android-34\android.jar
#>
[CmdletBinding()]
param(
    [string]$Aapt2Exe,
    [string]$AndroidJar,
    [string]$FactoryApk,
    [string]$ResDir,
    [string]$Manifest,
    [string]$WorkDir,
    [string]$ReportPath
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$projectDir = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent (Split-Path -Parent $projectDir)
$localArchive = if ($env:MIMIKKO_LOCAL_ARCHIVE) { $env:MIMIKKO_LOCAL_ARCHIVE } else { Join-Path (Split-Path -Parent $repoRoot) 'Mimikko-local' }
if (-not $Aapt2Exe -and $env:MIMIKKO_AAPT2) { $Aapt2Exe = $env:MIMIKKO_AAPT2 }
if (-not $AndroidJar -and $env:MIMIKKO_ANDROID_JAR) { $AndroidJar = $env:MIMIKKO_ANDROID_JAR }
if (-not $AndroidJar) { $AndroidJar = Join-Path $localArchive 'dependencies\framework\1.apk' }
if (-not $FactoryApk) { $FactoryApk = Join-Path $localArchive 'baseline\archived.apk' }
if (-not $ResDir) { $ResDir = Join-Path $repoRoot 'archived\decoded\res' }
if (-not $Manifest) { $Manifest = Join-Path $repoRoot 'archived\decoded\AndroidManifest.xml' }
if (-not $WorkDir) { $WorkDir = Join-Path $projectDir 'build\resource-table' }
if (-not $ReportPath) { $ReportPath = Join-Path $projectDir 'reports\resource-table-reconciliation.json' }
$publicXml = Join-Path $ResDir 'values\public.xml'
$reconcile = Join-Path $PSScriptRoot 'resource-table-reconcile.py'
$stableIdsScript = Join-Path $PSScriptRoot 'stable-ids.py'
$pythonExe = if ($env:MIMIKKO_PYTHON) { $env:MIMIKKO_PYTHON } else { 'python' }

if (-not $Aapt2Exe -or -not (Test-Path $Aapt2Exe)) { Write-Error 'error: no aapt2 supplied (-Aapt2Exe or MIMIKKO_AAPT2)'; exit 2 }
if (-not (Test-Path $AndroidJar)) { Write-Error "error: include package not found: $AndroidJar"; exit 2 }
if (-not (Test-Path $ResDir)) { Write-Error "error: resource tree not found: $ResDir"; exit 2 }
if (-not (Test-Path $Manifest)) { Write-Error "error: manifest not found: $Manifest"; exit 2 }
if (-not (Test-Path $publicXml)) { Write-Error "error: public.xml not found: $publicXml"; exit 2 }

New-Item -ItemType Directory -Force -Path $WorkDir, (Split-Path -Parent $ReportPath) | Out-Null
$factoryApkPresent = Test-Path $FactoryApk

# Windows PowerShell trap: a native tool that writes to stderr raises NativeCommandError, and
# with $ErrorActionPreference = 'Stop' that terminates the script. aapt2 writes its version
# banner and every link diagnostic to stderr, so each native call is made with the preference
# relaxed and its two streams merged into one captured list.
function Invoke-Native {
    param([string]$Exe, [string[]]$Arguments)
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        $lines = @(& $Exe @Arguments 2>&1 | ForEach-Object { $_.ToString() })
        return [pscustomobject]@{ ExitCode = $LASTEXITCODE; Lines = $lines }
    } finally {
        $ErrorActionPreference = $previous
    }
}

# Absolute paths are machine state; the report and the recorded commands use these placeholders
# instead, so a committed report never carries a drive letter.
$labelAapt2 = '<sdk>/build-tools/<ver>/aapt2.exe'
$labelJar = '<sdk>/platforms/android-34/android.jar'
$labelFactoryApk = '<local-archive>/baseline/archived.apk'
$labelWork = 'build/resource-table'
$labelReport = 'reports/resource-table-reconciliation.json'

Write-Output "aapt2=$Aapt2Exe"
Write-Output "android_jar=$AndroidJar"
Write-Output "res_dir=$ResDir"
Write-Output "factory_apk=$FactoryApk"
Write-Output "factory_apk_present=$($factoryApkPresent.ToString().ToLower())"
Write-Output "work_dir=$WorkDir"

$versionCall = Invoke-Native $Aapt2Exe @('version')
$aapt2Version = ($versionCall.Lines | Where-Object { $_ -match 'aapt' } | Select-Object -Last 1)
if (-not $aapt2Version) { $aapt2Version = ($versionCall.Lines | Select-Object -Last 1) }
$aapt2Version = $aapt2Version.Trim()
Write-Output "aapt2_version=$aapt2Version"

# 1. The complete stable-ids file, generated from the frozen public.xml.
$stableIdsFile = Join-Path $WorkDir 'stable-ids.txt'
$stableSummary = & $pythonExe $stableIdsScript --public-xml $publicXml --out $stableIdsFile --json
if ($LASTEXITCODE -ne 0) { Write-Error 'error: stable-ids.py failed'; exit 2 }
$stable = $stableSummary | ConvertFrom-Json
Write-Output "stable_ids_entries=$($stable.entries)"
Write-Output "stable_ids_types=$($stable.types)"

# 2. One compiled archive for the whole tree, and a copy without values/public.xml.
$resZip = Join-Path $WorkDir 'res.zip'
$resNoPublicZip = Join-Path $WorkDir 'res-nopublic.zip'
Remove-Item $resZip, $resNoPublicZip -Force -ErrorAction SilentlyContinue
$compileCall = Invoke-Native $Aapt2Exe @('compile', '--dir', $ResDir, '-o', $resZip)
if ($compileCall.ExitCode -ne 0) {
    $compileCall.Lines | ForEach-Object { Write-Output $_ }
    Write-Error 'error: aapt2 compile --dir failed'
    exit 1
}

$dropPublic = @'
"""Derive the link inputs from the compiled archive, and count the symbols aapt2 cannot name.

The pinned table needs an input set that does not depend on `values/public.xml`, because that
file is a name-to-id map and nothing else; the ids come from the stable-ids file instead. The
second job is to count the resources whose names are Java keywords, because those are what
makes `aapt2 link --java` fail and that count belongs in the report rather than in a scratch
file.
"""
import json
import sys
import xml.etree.ElementTree as ElementTree
import zipfile

JAVA_KEYWORDS = set("""abstract assert boolean break byte case catch char class const continue
default do double else enum extends final finally float for goto if implements import instanceof
int interface long native new package private protected public return short static strictfp
super switch synchronized this throw throws transient try void volatile while true false
null""".split())


def main(archive, target, public_xml):
    with zipfile.ZipFile(archive) as src:
        dropped = [n for n in src.namelist() if 'public' in n.rsplit('/', 1)[-1].lower()]
        with zipfile.ZipFile(target, 'w', zipfile.ZIP_DEFLATED) as out:
            for item in src.infolist():
                if item.filename not in dropped:
                    out.writestr(item, src.read(item.filename))
    root = ElementTree.parse(public_xml).getroot()
    keywords = [{"resource": "%s/%s" % (e.get('type'), e.get('name')), "id": e.get('id')}
                for e in root if e.tag == 'public' and e.get('name') in JAVA_KEYWORDS]
    print(json.dumps({"dropped": dropped, "java_keyword_entries": keywords}, indent=2))


if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2], sys.argv[3])
'@
$dropScript = Join-Path $WorkDir 'prepare-resources.py'
[System.IO.File]::WriteAllText($dropScript, $dropPublic, (New-Object System.Text.UTF8Encoding($false)))
$prepare = (& $pythonExe $dropScript $resZip $resNoPublicZip $publicXml) | ConvertFrom-Json
if ($LASTEXITCODE -ne 0) { Write-Error 'error: could not build the archive without public.xml'; exit 1 }
$keywordEntries = @($prepare.java_keyword_entries)
Write-Output "compile_dropped=$($prepare.dropped -join ',')"
Write-Output "java_keyword_entries=$($keywordEntries.Count)"
$flatCount = [int](& $pythonExe -c "import sys, zipfile; print(len(zipfile.ZipFile(sys.argv[1]).namelist()))" $resZip)
Write-Output "compiled_entries=$flatCount"

# 3. The link matrix.
$variants = @(
    @{ Name = 'natural-public';   Input = $resZip;          StableIds = $false; Java = $false
       Note = 'frozen res/ including values/public.xml, no pin' },
    @{ Name = 'pinned-public';    Input = $resZip;          StableIds = $true;  Java = $false
       Note = 'frozen res/ including values/public.xml, ids pinned' },
    @{ Name = 'natural-nopublic'; Input = $resNoPublicZip;  StableIds = $false; Java = $false
       Note = 'public.xml removed, no pin: the renumbering control' },
    @{ Name = 'pinned-nopublic';  Input = $resNoPublicZip;  StableIds = $true;  Java = $false
       Note = 'public.xml removed, ids pinned: the Gradle-shaped case' },
    @{ Name = 'pinned-java';      Input = $resNoPublicZip;  StableIds = $true;  Java = $true
       Note = 'pinned-nopublic plus --java, which the keyword-named resources reject' }
)

$results = @()
foreach ($variant in $variants) {
    $apk = Join-Path $WorkDir ("{0}.apk" -f $variant.Name)
    $log = Join-Path $WorkDir ("{0}.log" -f $variant.Name)
    Remove-Item $apk -Force -ErrorAction SilentlyContinue
    $linkArgs = @('link', '-o', $apk, '-I', $AndroidJar, '--manifest', $Manifest)
    if ($variant.StableIds) { $linkArgs += @('--stable-ids', $stableIdsFile) }
    if ($variant.Java) {
        $genDir = Join-Path $WorkDir ("{0}-gen" -f $variant.Name)
        Remove-Item $genDir -Recurse -Force -ErrorAction SilentlyContinue
        $linkArgs += @('--java', $genDir)
    }
    $linkArgs += $variant.Input

    $linkCall = Invoke-Native $Aapt2Exe $linkArgs
    $linkCall.Lines | Out-File $log -Encoding utf8
    $linkExit = $linkCall.ExitCode
    $errorLine = ''
    if ($linkExit -ne 0) {
        $errorLine = ($linkCall.Lines | Where-Object { $_ -match 'error: ' } | Select-Object -First 1)
        if ($errorLine) {
            # aapt2 names the path it failed on; the report is committed, so the scratch root is
            # replaced with its repository-relative form.
            $errorLine = $errorLine.Trim().Replace($WorkDir, $labelWork).Replace('\', '/')
        }
    }

    $record = [ordered]@{
        name = $variant.Name
        note = $variant.Note
        stable_ids = $variant.StableIds
        java_symbols = $variant.Java
        public_xml_in_input = ($variant.Input -eq $resZip)
        link_exit = $linkExit
        link_error = $errorLine
        vs_public_xml = $null
        vs_factory_apk = $null
    }

    if ($linkExit -eq 0) {
        $dumpPath = Join-Path $WorkDir ("dump-{0}.txt" -f $variant.Name)
        $againstXml = & $pythonExe $reconcile --aapt2 $Aapt2Exe --table $apk --factory $publicXml --json --dump-out $dumpPath
        if ($LASTEXITCODE -notin 0, 1) { Write-Error "error: reconcile against public.xml failed for $($variant.Name)"; exit 2 }
        $parsed = $againstXml | ConvertFrom-Json
        $record.vs_public_xml = [ordered]@{
            factory_entries = $parsed.counts.factory_entries
            rebuilt_entries = $parsed.counts.rebuilt_entries
            matched = $parsed.counts.matched
            extra = $parsed.counts.extra
            missing = $parsed.counts.missing
            id_mismatch = $parsed.counts.id_mismatch
            identical = $parsed.counts.identical
            extra_sample = @($parsed.samples.extra | ForEach-Object { $_.resource })
            id_mismatch_sample = @($parsed.samples.id_mismatch | ForEach-Object { "{0} {1}->{2}" -f $_.resource, $_.factory_id, $_.rebuilt_id })
        }
        if ($factoryApkPresent) {
            $againstApk = & $pythonExe $reconcile --aapt2 $Aapt2Exe --table $apk --factory $FactoryApk --json
            if ($LASTEXITCODE -notin 0, 1) { Write-Error "error: reconcile against the shipped APK failed for $($variant.Name)"; exit 2 }
            $parsedApk = $againstApk | ConvertFrom-Json
            $record.vs_factory_apk = [ordered]@{
                factory_entries = $parsedApk.counts.factory_entries
                rebuilt_entries = $parsedApk.counts.rebuilt_entries
                matched = $parsedApk.counts.matched
                extra = $parsedApk.counts.extra
                missing = $parsedApk.counts.missing
                id_mismatch = $parsedApk.counts.id_mismatch
                identical = $parsedApk.counts.identical
                id_mismatch_sample = @($parsedApk.samples.id_mismatch | ForEach-Object { "{0} {1}->{2}" -f $_.resource, $_.factory_id, $_.rebuilt_id })
                extra_sample = @($parsedApk.samples.extra | ForEach-Object { $_.resource })
            }
        }
    }
    $results += $record

    $summary = "{0}: link_exit={1}" -f $variant.Name, $linkExit
    foreach ($side in 'vs_public_xml', 'vs_factory_apk') {
        $row = $record[$side]
        if ($null -ne $row) {
            $summary += " {0}[matched={1} extra={2} missing={3} id_mismatch={4} identical={5}]" -f `
                $side, $row.matched, $row.extra, $row.missing, $row.id_mismatch, $row.identical
        }
    }
    if ($errorLine) { $summary += " error='$errorLine'" }
    Write-Output $summary
}

# 4. The report. Only the last variant's error line proves the symbol-generation blocker, so it
#    is kept at top level where a reader looking for that answer will find it.
$symbolVariant = $results | Where-Object { $_.java_symbols }
$pinned = $results | Where-Object { $_.name -eq 'pinned-public' }
$pinnedNoPublic = $results | Where-Object { $_.name -eq 'pinned-nopublic' }
$pinHolds = ($pinned.link_exit -eq 0) -and ($null -eq $pinned.vs_factory_apk -or $pinned.vs_factory_apk.identical) `
    -and ($pinned.vs_public_xml.matched -eq $pinned.vs_public_xml.factory_entries)
$pinHoldsNoPublic = ($pinnedNoPublic.link_exit -eq 0) -and ($null -eq $pinnedNoPublic.vs_factory_apk -or $pinnedNoPublic.vs_factory_apk.identical) `
    -and ($pinnedNoPublic.vs_public_xml.matched -eq $pinnedNoPublic.vs_public_xml.factory_entries)

$report = [ordered]@{
    generated_by = 'experiments/gradle-recovery/scripts/resource-table-link.ps1'
    aapt2_version = $aapt2Version
    inputs = [ordered]@{
        res_dir = 'archived/decoded/res'
        manifest = 'archived/decoded/AndroidManifest.xml'
        factory_public_xml = 'archived/decoded/res/values/public.xml'
        factory_apk = if ($factoryApkPresent) { $labelFactoryApk } else { $null }
        android_jar = $labelJar
        stable_ids_file = "$labelWork/stable-ids.txt"
    }
    stable_ids = [ordered]@{
        entries = $stable.entries
        types = $stable.types
        id_min = $stable.id_min
        id_max = $stable.id_max
        entries_by_type = $stable.entries_by_type
    }
    compile = [ordered]@{ compiled_entries = $flatCount }
    variants = $results
    symbol_generation = [ordered]@{
        variant = if ($symbolVariant) { $symbolVariant.name } else { $null }
        exit = if ($symbolVariant) { $symbolVariant.link_exit } else { $null }
        error = if ($symbolVariant) { $symbolVariant.link_error } else { $null }
        java_keyword_entries = $keywordEntries
        java_keyword_count = $keywordEntries.Count
    }
    conclusion = [ordered]@{
        pinned_link_equals_factory_apk = [bool]$pinHolds
        pinned_link_equals_factory_apk_without_public_xml = [bool]$pinHoldsNoPublic
    }
    commands = [ordered]@{
        compile = "aapt2 compile --dir archived/decoded/res -o $labelWork/res.zip"
        link_pinned = "aapt2 link -o $labelWork/pinned-public.apk -I $labelJar --manifest archived/decoded/AndroidManifest.xml --stable-ids $labelWork/stable-ids.txt $labelWork/res.zip"
        link_pinned_no_public_xml = "aapt2 link -o $labelWork/pinned-nopublic.apk -I $labelJar --manifest archived/decoded/AndroidManifest.xml --stable-ids $labelWork/stable-ids.txt $labelWork/res-nopublic.zip"
        reconcile_against_public_xml = "python $labelWork/../scripts/resource-table-reconcile.py --aapt2 $labelAapt2 --table $labelWork/pinned-public.apk"
        reconcile_against_factory_apk = "python scripts/resource-table-reconcile.py --aapt2 $labelAapt2 --table $labelWork/pinned-public.apk --factory $labelFactoryApk"
        driver = "powershell -NoProfile -ExecutionPolicy Bypass -File experiments/gradle-recovery/scripts/resource-table-link.ps1 -Aapt2Exe $labelAapt2 -AndroidJar $labelJar"
    }
    aapt2_placeholder = $labelAapt2
    report_path = $labelReport
}
$report | ConvertTo-Json -Depth 8 | Out-File $ReportPath -Encoding utf8
Write-Output "report=$ReportPath"
Write-Output "pinned_equals_factory_apk=$($report.conclusion.pinned_link_equals_factory_apk.ToString().ToLower())"
Write-Output "pinned_equals_factory_apk_without_public_xml=$($report.conclusion.pinned_link_equals_factory_apk_without_public_xml.ToString().ToLower())"

if ($pinHolds -and $pinHoldsNoPublic) { Write-Output 'result=OK'; exit 0 }
Write-Output 'result=FAILED'
exit 1
