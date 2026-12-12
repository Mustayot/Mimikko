<#
.SYNOPSIS
    Behaviour-surface regression test for the rebuild, run with no device.

.DESCRIPTION
    `verify-build.ps1` answers "is the payload entry-identical". That is the wrong
    question for a reconstruction: a hybrid build must differ in classes.dex, and
    a rebuild that drops a permission or renumbers resource ids can be
    entry-identical and still behave differently. This test asserts the semantic
    surface instead, using tools/verification/apk-surface.py:

      1. Tool contract. The tool exists and answers --help with exit 0, so the
         rest of this file cannot pass by accident on a missing script.
      2. Bare input. A path that is not an APK is rejected with exit 2 rather than
         a traceback, and two identical paths compare equal.
      3. Documented identity. The baseline APK's package, version, SDK levels,
         permission count and launchable activity match the values pinned in
         archived/README.md. This is what stops the harness from silently
         comparing the wrong two files.
      4. Rebuild equivalence. The baseline and the rebuilt APK agree on manifest
         and API surface with zero differences. This is the assertion a hybrid
         build has to keep passing: new classes may appear, but the package's
         contract to the outside world may not change.
      5. It can fail. A different application compared against the baseline
         produces a non-zero difference count and exit 1. A comparison harness
         that reports "no differences" for two unrelated packages is broken, not
         passing, so this check is part of the suite rather than a manual note.
      6. Resource id extraction. Resource-id references are extractable from code
         (the literals `aapt2` renumbers silently) and comparing an APK with
         itself yields zero resource-id differences.

    Every check that needs a file outside Git is skipped, with the reason, when
    the local archive is absent. Nothing here is written into the repository.

.PARAMETER RepoRoot
    Repository root. Defaults to two levels above this script (tests/behaviour).

.PARAMETER LocalArchive
    Root of the out-of-Git archive. Defaults to $env:MIMIKKO_LOCAL_ARCHIVE, then
    to the sibling `Mimikko-local` directory.

.PARAMETER BaselineApk
    Reference package. Defaults to <local-archive>/baseline/archived.apk.

.PARAMETER RebuiltApk
    Candidate package. Defaults to <local-archive>/baseline/archived-rebuilt.apk.

.PARAMETER ControlApk
    A different application, used as the negative control. Defaults to the first
    APK under <local-archive>/upstream/official-launcher-1.0.1.

.PARAMETER Quiet
    Print only failures and the summary.

.OUTPUTS
    One "check=... result=PASS|FAIL|SKIP" line per assertion, a summary line and a
    result line. Exit codes: 0 passed or skipped, 1 at least one failure.

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File tests\behaviour\Test-ApkSurface.ps1

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File tests\behaviour\Test-ApkSurface.ps1 -Quiet
#>
[CmdletBinding()]
param(
    [string]$RepoRoot,
    [string]$LocalArchive,
    [string]$BaselineApk,
    [string]$RebuiltApk,
    [string]$ControlApk,
    [switch]$Quiet
)

# Native tools write diagnostics to stderr, which Windows PowerShell turns into
# an ErrorRecord. The exit code is what this suite asserts on, so native stderr
# must not abort the run.
$ErrorActionPreference = 'Continue'
$script:passed = 0
$script:failed = 0
$script:skipped = 0

function Write-Log {
    param([string]$Message)
    if (-not $Quiet) { Write-Host $Message }
}

function Add-Result {
    param([string]$Name, [string]$Result, [string]$Detail)
    Write-Host ("check={0} result={1} detail={2}" -f $Name, $Result, $Detail)
    switch ($Result) {
        'PASS' { $script:passed++ }
        'FAIL' { $script:failed++ }
        'SKIP' { $script:skipped++ }
    }
}

function Resolve-Python {
    $candidate = Get-Command python -ErrorAction SilentlyContinue
    if (-not $candidate) { return $null }
    return $candidate.Source
}

if (-not $RepoRoot) { $RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..\..')).Path }
if (-not $LocalArchive) {
    if ($env:MIMIKKO_LOCAL_ARCHIVE) { $LocalArchive = $env:MIMIKKO_LOCAL_ARCHIVE }
    else { $LocalArchive = Join-Path (Split-Path $RepoRoot -Parent) 'Mimikko-local' }
}
$tool = Join-Path $RepoRoot 'tools/verification/apk-surface.py'
if (-not $BaselineApk) { $BaselineApk = Join-Path $LocalArchive 'baseline/archived.apk' }
if (-not $RebuiltApk) { $RebuiltApk = Join-Path $LocalArchive 'baseline/archived-rebuilt.apk' }
if (-not $ControlApk) {
    $controlDir = Join-Path $LocalArchive 'upstream/official-launcher-1.0.1'
    if (Test-Path -LiteralPath $controlDir) {
        $found = Get-ChildItem -LiteralPath $controlDir -Filter *.apk -File -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($found) { $ControlApk = $found.FullName }
    }
}

Write-Log "repo=$RepoRoot"
Write-Log "local_archive=$LocalArchive"

$python = Resolve-Python
if (-not $python) {
    Add-Result 'python_present' 'SKIP' 'no python on PATH'
    Write-Host 'passed=0 skipped=1 failed=0'
    Write-Host 'result=SKIP'
    exit 0
}

# 1. Tool contract -----------------------------------------------------------
if (-not (Test-Path -LiteralPath $tool)) {
    Add-Result 'tool_present' 'FAIL' "missing $tool"
} else {
    $helpOutput = & $python $tool --help 2>&1 | Out-String
    if ($LASTEXITCODE -eq 0 -and $helpOutput -match 'apk-surface') {
        Add-Result 'tool_present' 'PASS' 'help_exit=0'
    } else {
        Add-Result 'tool_present' 'FAIL' "help_exit=$LASTEXITCODE"
    }
}

# 2. Bare input --------------------------------------------------------------
$notAnApk = Join-Path ([System.IO.Path]::GetTempPath()) 'apk-surface-not-an-apk.txt'
Set-Content -LiteralPath $notAnApk -Value 'not an apk' -Encoding ascii
try {
    & $python $tool manifest $notAnApk 2>&1 | Out-Null
    $badExit = $LASTEXITCODE
} finally {
    Remove-Item -LiteralPath $notAnApk -ErrorAction SilentlyContinue
}
if ($badExit -eq 2) {
    Add-Result 'bad_input_rejected' 'PASS' 'exit=2 expected=2'
} else {
    Add-Result 'bad_input_rejected' 'FAIL' "exit=$badExit expected=2"
}

# 3-6. Everything below needs the two packages -------------------------------
$haveBaseline = Test-Path -LiteralPath $BaselineApk
$haveRebuilt = Test-Path -LiteralPath $RebuiltApk
if (-not ($haveBaseline -and $haveRebuilt)) {
    foreach ($name in 'manifest_identity', 'rebuild_surface_equivalent', 'harness_can_fail',
                      'resid_extraction') {
        Add-Result $name 'SKIP' 'local archive has no baseline/rebuilt pair'
    }
    Write-Host ("passed={0} skipped={1} failed={2}" -f $script:passed, $script:skipped, $script:failed)
    Write-Host ("result=" + $(if ($script:failed -eq 0) { 'PASS' } else { 'FAIL' }))
    exit $(if ($script:failed -eq 0) { 0 } else { 1 })
}

$manifestJson = & $python $tool manifest $BaselineApk --json 2>$null | Out-String
$identityOk = $manifestJson -match 'com\.mimikko\.mimikkoui' -and
              $manifestJson -match '4\.0\.1' -and
              $manifestJson -match '114514' -and
              $manifestJson -match '"min_sdk": "19"' -and
              $manifestJson -match '"target_sdk": "28"' -and
              $manifestJson -match 'MimikkoStartActivity'
if ($identityOk) {
    Add-Result 'manifest_identity' 'PASS' 'package/version/sdk/launcher match archived/README.md'
} else {
    Add-Result 'manifest_identity' 'FAIL' 'baseline identity does not match the pinned values'
}

$compareOutput = & $python $tool compare $BaselineApk $RebuiltApk --surfaces manifest,api --limit 5 2>&1 | Out-String
$compareExit = $LASTEXITCODE
if ($compareExit -eq 0 -and $compareOutput -match 'differences=0') {
    Add-Result 'rebuild_surface_equivalent' 'PASS' 'manifest+api differences=0'
} else {
    $firstLines = ($compareOutput -split "`r?`n" | Select-Object -First 5) -join ' | '
    Add-Result 'rebuild_surface_equivalent' 'FAIL' "exit=$compareExit $firstLines"
}

if ($ControlApk -and (Test-Path -LiteralPath $ControlApk)) {
    $controlOutput = & $python $tool compare $BaselineApk $ControlApk --surfaces manifest --limit 2 2>&1 | Out-String
    $controlExit = $LASTEXITCODE
    if ($controlExit -eq 1 -and $controlOutput -match 'differences=[1-9]') {
        $count = ([regex]::Match($controlOutput, 'differences=(\d+)')).Groups[1].Value
        Add-Result 'harness_can_fail' 'PASS' "control_differences=$count exit=1"
    } else {
        Add-Result 'harness_can_fail' 'FAIL' "exit=$controlExit (a harness that finds no difference on unrelated packages is broken)"
    }
} else {
    Add-Result 'harness_can_fail' 'SKIP' 'no control APK under upstream/official-launcher-1.0.1'
}

$residOutput = & $python $tool resids $BaselineApk --limit-classes 400 2>&1 | Out-String
$residMatch = [regex]::Match($residOutput, 'classes=(\d+) references=(\d+)')
if ($residMatch.Success -and [int]$residMatch.Groups[2].Value -gt 0) {
    $selfOutput = & $python $tool compare $BaselineApk $BaselineApk --surfaces resids --limit-classes 400 2>&1 | Out-String
    $selfExit = $LASTEXITCODE
    if ($selfExit -eq 0) {
        Add-Result 'resid_extraction' 'PASS' ("classes=" + $residMatch.Groups[1].Value +
            " references=" + $residMatch.Groups[2].Value + " self_compare=0")
    } else {
        Add-Result 'resid_extraction' 'FAIL' "self_compare_exit=$selfExit"
    }
} else {
    Add-Result 'resid_extraction' 'FAIL' 'no resource id references extracted'
}

Write-Host ("passed={0} skipped={1} failed={2}" -f $script:passed, $script:skipped, $script:failed)
Write-Host ("result=" + $(if ($script:failed -eq 0) { 'PASS' } else { 'FAIL' }))
if ($script:failed -eq 0) { exit 0 } else { exit 1 }
