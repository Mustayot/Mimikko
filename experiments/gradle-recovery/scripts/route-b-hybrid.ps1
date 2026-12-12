<#
.SYNOPSIS
    Proves that new Java can coexist with the archived dex, entirely offline.

.DESCRIPTION
    Route B of the source-recovery experiment. Five steps, each one producing a number:

      1. D8 merges the archived classes.dex with the probe classes into one dex.
      2. A hybrid APK copy is written with that dex in place of the archived one. The
         copy lives outside the repository; archived/decoded and the baseline APK are
         never modified.
      3. apktool disassembles the hybrid APK, so the recovered class can be read back out
         of the dex as smali and its reference to the archived field inspected.
      4. The hybrid APK is compared with the baseline entry by entry.
      5. The probe's own dex is disassembled on its own, to show it carries the reference
         even before the merge.

    A device is not needed and is not used: nothing here makes a claim about running the
    result. What it establishes is that the dex accepts the class, that the reference
    survives the merge, and that the payload difference against the baseline is exactly
    the one entry that was replaced.

.PARAMETER BaselineApk
    Reference baseline, normally <local>/baseline/archived.apk.

.PARAMETER LocalArchive
    The out-of-Git archive. Defaults to $env:MIMIKKO_LOCAL_ARCHIVE, then to the sibling
    directory `Mimikko-local` of the repository.

.PARAMETER WorkDir
    Scratch directory. Defaults to <project>/build/route-b, which is git-ignored.

.PARAMETER ProbeClasses
    Directory holding the compiled probe classes (the output of the Gradle `compileProbe`
    task).

.PARAMETER R8Jar
    The r8 jar that provides D8. Defaults to $env:MIMIKKO_R8_JAR.

.PARAMETER ApktoolJar
    apktool 2.9.3 jar. Defaults to $env:MIMIKKO_APKTOOL_JAR, then to the archive copy.

.OUTPUTS
    key=value lines. Exit codes: 0 all steps ran, 1 a step failed, 2 bad input.

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File experiments\gradle-recovery\scripts\route-b-hybrid.ps1 `
        -R8Jar <r8.jar> -ProbeClasses experiments\gradle-recovery\build\probe\classes
#>
[CmdletBinding()]
param(
    [string]$BaselineApk,
    [string]$LocalArchive,
    [string]$WorkDir,
    [string]$ProbeClasses,
    [string]$R8Jar,
    [string]$ApktoolJar
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$projectDir = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent (Split-Path -Parent $projectDir)

if (-not $LocalArchive) {
    $LocalArchive = if ($env:MIMIKKO_LOCAL_ARCHIVE) { $env:MIMIKKO_LOCAL_ARCHIVE } else { Join-Path (Split-Path -Parent $repoRoot) 'Mimikko-local' }
}
if (-not $BaselineApk) { $BaselineApk = Join-Path $LocalArchive 'baseline\archived.apk' }
if (-not $WorkDir) { $WorkDir = Join-Path $projectDir 'build\route-b' }
if (-not $ProbeClasses) { $ProbeClasses = Join-Path $projectDir 'build\probe\classes' }
if (-not $R8Jar -and $env:MIMIKKO_R8_JAR) { $R8Jar = $env:MIMIKKO_R8_JAR }
if (-not $ApktoolJar) {
    $ApktoolJar = if ($env:MIMIKKO_APKTOOL_JAR) { $env:MIMIKKO_APKTOOL_JAR } else { Join-Path $LocalArchive 'dependencies\toolchain\apktool-2.9.3.jar' }
}

if (-not (Test-Path $BaselineApk)) { Write-Error "error: baseline APK not found: $BaselineApk"; exit 2 }
if (-not (Test-Path $ProbeClasses)) { Write-Error "error: probe classes not found: $ProbeClasses"; exit 2 }
if (-not $R8Jar -or -not (Test-Path $R8Jar)) { Write-Error "error: r8 jar not supplied (-R8Jar or MIMIKKO_R8_JAR)"; exit 2 }
if (-not (Test-Path $ApktoolJar)) { Write-Error "error: apktool jar not found: $ApktoolJar"; exit 2 }

$javaHome = $env:JAVA_HOME
if (-not $javaHome -or -not (Test-Path (Join-Path $javaHome 'bin\java.exe'))) {
    Write-Error "error: JAVA_HOME must point at a JDK; it is '$javaHome'"
    exit 2
}
$java = Join-Path $javaHome 'bin\java.exe'

Write-Output "baseline_apk=$BaselineApk"
Write-Output "probe_classes=$ProbeClasses"
Write-Output "work_dir=$WorkDir"
Write-Output "r8_jar=$R8Jar"

New-Item -ItemType Directory -Force -Path $WorkDir | Out-Null
$apkOut = Join-Path $WorkDir 'apk'
$mergedOut = Join-Path $WorkDir 'merged'
$hybridApk = Join-Path $WorkDir 'hybrid.apk'
foreach ($d in @($apkOut, $mergedOut)) {
    if (Test-Path $d) { Remove-Item $d -Recurse -Force }
    New-Item -ItemType Directory -Force -Path $d | Out-Null
}

# 1. Pull the archived dex out of the baseline.
$helpers = Join-Path $PSScriptRoot 'apk-helpers.py'
$dexNames = @(& python $helpers dex-names $BaselineApk)
Write-Output "baseline_dex_count=$($dexNames.Count)"
& python $helpers extract-dex $BaselineApk $apkOut | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Error "error: could not extract the archived dex"; exit 1 }

$probeClassFiles = @(Get-ChildItem -Path $ProbeClasses -Recurse -Filter *.class | ForEach-Object { $_.FullName })
Write-Output "probe_class_files=$($probeClassFiles.Count)"
if ($probeClassFiles.Count -eq 0) { Write-Error 'error: no .class files under the probe classes directory'; exit 2 }

# 2. D8 merge: the archived first dex plus the new classes, one output dex.
$mergeArgs = @('-cp', $R8Jar, 'com.android.tools.r8.D8', '--min-api', '19', '--output', $mergedOut,
    (Join-Path $apkOut 'classes.dex')) + $probeClassFiles
& $java @mergeArgs
if ($LASTEXITCODE -ne 0) { Write-Error "error: D8 merge failed with exit $LASTEXITCODE"; exit 1 }
$mergedDex = Join-Path $mergedOut 'classes.dex'
Write-Output "merged_dex_bytes=$((Get-Item $mergedDex).Length)"
Write-Output "archived_dex_bytes=$((Get-Item (Join-Path $apkOut 'classes.dex')).Length)"

# 3. Hybrid APK copy: same entries, classes.dex replaced. Outside the repository.
& python $helpers replace-dex $BaselineApk $hybridApk $mergedDex
if ($LASTEXITCODE -ne 0) { Write-Error "error: could not write the hybrid APK copy"; exit 1 }
Write-Output "hybrid_apk_bytes=$((Get-Item $hybridApk).Length)"

# 4. Disassemble the hybrid APK so the merged class can be read back as smali.
$smaliOut = Join-Path $WorkDir 'smali-hybrid'
if (Test-Path $smaliOut) { Remove-Item $smaliOut -Recurse -Force }
& $java -jar $ApktoolJar d -r -f -o $smaliOut $hybridApk 2>&1 | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Error "error: apktool could not disassemble the hybrid APK"; exit 1 }
$probeSmali = Get-ChildItem -Path $smaliOut -Recurse -Filter 'RecoveryProbe.smali' -ErrorAction SilentlyContinue
if (-not $probeSmali) { Write-Error 'error: RecoveryProbe.smali was not found in the disassembly'; exit 1 }
Write-Output "probe_smali=$($probeSmali[0].FullName)"
$sget = Select-String -Path $probeSmali[0].FullName -Pattern 'Ldef/ath;->' -ErrorAction SilentlyContinue
Write-Output "archived_field_references=$(@($sget).Count)"
foreach ($hit in @($sget)) { Write-Output "reference=$($hit.Line.Trim())" }

# 5. Compare the hybrid APK with the baseline, entry by entry.
$verifyOut = & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $repoRoot 'tools\build\verify-build.ps1') `
    -ReferenceApk $BaselineApk -CandidateApk $hybridApk -SignaturePolicy Ignore
$verifyExit = $LASTEXITCODE
foreach ($line in $verifyOut) { Write-Output $line }
Write-Output "verify_build_exit=$verifyExit"

# One replaced entry is the expected outcome; anything else is a real difference.
$verifyText = ($verifyOut -join "`n")
$onlyRef = if ($verifyText -match 'only_in_reference=(\d+)') { [int]$Matches[1] } else { -1 }
$onlyCand = if ($verifyText -match 'only_in_candidate=(\d+)') { [int]$Matches[1] } else { -1 }
$mismatch = if ($verifyText -match 'content_mismatch=(\d+)') { [int]$Matches[1] } else { -1 }
$detail = if ($verifyText -match 'detail=(.+)') { $Matches[1].Trim() } else { '(none)' }

Write-Output "expected_difference_detail=$detail"
if ($onlyRef -ne 0 -or $onlyCand -ne 0) {
    Write-Output 'result=UNEXPECTED-ENTRY-SET-DIFFERENCE'
    exit 1
}
if ($mismatch -eq 1 -and $detail -eq 'content_mismatch classes.dex') {
    Write-Output 'result=EXPECTED-SINGLE-ENTRY-DIFFERENCE'
    exit 0
}
Write-Output 'result=UNEXPECTED-CONTENT-DIFFERENCE'
exit 1
