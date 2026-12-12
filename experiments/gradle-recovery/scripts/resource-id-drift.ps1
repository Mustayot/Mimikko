<#
.SYNOPSIS
    Measures whether aapt2 keeps resource identifiers stable, and whether --stable-ids can
    pin them to the identifiers the shipped APK uses.

.DESCRIPTION
    The rebuild decision turns on one question: if the resource table is regenerated, do the
    integer identifiers that thousands of decompiled call sites carry still point at the same
    resources? This script answers it with three links of the same small resource subset:

      1. baseline   compile + link, twice. Determinism check.
      2. inserted   the same subset plus one extra string. Does an insertion move the other
                    identifiers?
      3. pinned     link with --stable-ids, where the ids come from the shipped
                    resources.arsc. Does aapt2 honour them?

    The stable-ids file is generated from the shipped resource-name table of the smali index
    for the three resource names this subset copies verbatim out of
    archived/decoded/res/values/strings.xml, so a successful pin is a real restoration of the
    shipped identifiers, not an arbitrary number.

.PARAMETER Aapt2Exe
    Path to aapt2. Defaults to $env:MIMIKKO_AAPT2.

.PARAMETER AndroidJar
    Platform android.jar for the link. Defaults to $env:MIMIKKO_ANDROID_JAR.

.PARAMETER IndexDb
    Smali index database holding the shipped resource names.

.PARAMETER WorkDir
    Scratch directory. Defaults to <project>/build/resource-ids.

.OUTPUTS
    key=value lines and the generated R.java identifiers. Exit codes: 0 all links succeeded,
    1 a link failed, 2 bad input.

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\resource-id-drift.ps1 `
        -Aapt2Exe <sdk>\build-tools\35.0.0\aapt2.exe -AndroidJar <sdk>\platforms\android-34\android.jar
#>
[CmdletBinding()]
param(
    [string]$Aapt2Exe,
    [string]$AndroidJar,
    [string]$IndexDb,
    [string]$WorkDir
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$projectDir = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent (Split-Path -Parent $projectDir)
if (-not $Aapt2Exe -and $env:MIMIKKO_AAPT2) { $Aapt2Exe = $env:MIMIKKO_AAPT2 }
if (-not $AndroidJar -and $env:MIMIKKO_ANDROID_JAR) { $AndroidJar = $env:MIMIKKO_ANDROID_JAR }
if (-not $IndexDb) { $IndexDb = Join-Path (Split-Path -Parent $repoRoot) 'Mimikko-local\index\mimikko-index.sqlite' }
if (-not $WorkDir) { $WorkDir = Join-Path $projectDir 'build\resource-ids' }
if (-not $Aapt2Exe -or -not (Test-Path $Aapt2Exe)) { Write-Error 'error: no aapt2 supplied (-Aapt2Exe or MIMIKKO_AAPT2)'; exit 2 }
if (-not $AndroidJar -or -not (Test-Path $AndroidJar)) { Write-Error 'error: no android.jar supplied (-AndroidJar or MIMIKKO_ANDROID_JAR)'; exit 2 }

New-Item -ItemType Directory -Force -Path $WorkDir | Out-Null
$resDir = Join-Path $projectDir 'app\src\main\res'
$manifest = Join-Path $projectDir 'app\src\main\AndroidManifest.xml'

function Invoke-Link {
    param([string]$ResDir, [string]$Name, [string]$StableIds)
    $compiled = Join-Path $WorkDir "$Name-compiled"
    $gen = Join-Path $WorkDir "$Name-gen"
    Remove-Item $compiled, $gen -Recurse -Force -ErrorAction SilentlyContinue
    New-Item -ItemType Directory -Force -Path $compiled, $gen | Out-Null
    & $Aapt2Exe compile --dir $ResDir -o $compiled | Out-Null
    if ($LASTEXITCODE -ne 0) { Write-Error "error: aapt2 compile failed for $Name"; exit 1 }
    $flat = @(Get-ChildItem $compiled -Filter *.flat | ForEach-Object { $_.FullName })
    $args = @('link', '-o', (Join-Path $WorkDir "$Name.apk"), '-I', $AndroidJar,
              '--manifest', $manifest, '--java', $gen)
    if ($StableIds) { $args += @('--stable-ids', $StableIds) }
    & $Aapt2Exe @args $flat | Out-Null
    if ($LASTEXITCODE -ne 0) { Write-Error "error: aapt2 link failed for $Name"; exit 1 }
    return (Join-Path $gen 'com\mimikko\recovery\R.java')
}

function Show-Ids {
    param([string]$RJava, [string]$Label)
    foreach ($line in (Select-String -Path $RJava -Pattern 'final int' | ForEach-Object { $_.Line.Trim() })) {
        Write-Output "$Label $line"
    }
}

Write-Output "aapt2=$Aapt2Exe"
Write-Output "android_jar=$AndroidJar"
Write-Output "work_dir=$WorkDir"

$r1 = Invoke-Link -ResDir $resDir -Name 'baseline1'
$r2 = Invoke-Link -ResDir $resDir -Name 'baseline2'
$same = -not (Compare-Object (Get-Content $r1) (Get-Content $r2))
Write-Output "deterministic_across_identical_links=$($same.ToString().ToLower())"
Show-Ids -RJava $r1 -Label 'baseline'

# One extra string, nothing else changed.
$resInserted = Join-Path $WorkDir 'res-inserted'
New-Item -ItemType Directory -Force -Path (Join-Path $resInserted 'values') | Out-Null
$xml = Get-Content (Join-Path $resDir 'values\recovery.xml') -Raw
$xml = $xml.Replace('<string name="recovery_app_label">', '<string name="aa">inserted</string>' + [Environment]::NewLine + '    ' + '<string name="recovery_app_label">')
[System.IO.File]::WriteAllText((Join-Path $resInserted 'values\recovery.xml'), $xml, (New-Object System.Text.UTF8Encoding($false)))
$r3 = Invoke-Link -ResDir $resInserted -Name 'inserted'
Show-Ids -RJava $r3 -Label 'inserted'

# Pin the identifiers to the ones the shipped resources.arsc uses for these names.
$shipped = @{}
if (Test-Path $IndexDb) {
    $rows = & python (Join-Path $PSScriptRoot 'shipped-ids.py') --db $IndexDb a b c
    foreach ($row in $rows) {
        if ($row -match '^(\w+)=(\d+)$') {
            $shipped[$Matches[1]] = [int]$Matches[2]
        }
    }
}
if ($shipped.Count -lt 3) { Write-Error "error: could not read the shipped ids for a, b, c from $IndexDb"; exit 2 }
$stableFile = Join-Path $WorkDir 'stable-ids.txt'
$stableLines = @()
foreach ($name in @('a', 'b', 'c')) {
    $stableLines += ('com.mimikko.recovery:string/{0} = 0x{1:x8}' -f $name, $shipped[$name])
    Write-Output "shipped_id string/$name=0x$('{0:x8}' -f $shipped[$name])"
}
$stableLines += 'com.mimikko.recovery:string/recovery_app_label = 0x7f0b0003'
$stableLines += 'com.mimikko.recovery:id/recovery_probe_container = 0x7f010000'
[System.IO.File]::WriteAllLines($stableFile, $stableLines, (New-Object System.Text.UTF8Encoding($false)))
$r4 = Invoke-Link -ResDir $resDir -Name 'pinned' -StableIds $stableFile
Show-Ids -RJava $r4 -Label 'pinned'
Write-Output 'result=OK'
exit 0
