<#
.SYNOPSIS
    End-to-end install / cold-launch / capture smoke test for one Android device.

.DESCRIPTION
    Windows-native counterpart of tools/device/adb-probe.py for the "did the build
    actually start on the device" check. It performs, in order:

      1. resolve adb (parameter, $env:ADB, $env:ANDROID_HOME, PATH)
      2. optionally install an APK
      3. clear logcat, force-stop the package, cold start its launcher activity
      4. poll for the process, capture a screenshot and the crash lines of logcat
      5. write a plain-text report into -OutDir and exit non-zero if any step failed

    Read-only towards the repository: everything it writes goes into -OutDir.

.PARAMETER Adb
    Path to adb. Falls back to $env:ADB, then $env:ANDROID_HOME/platform-tools/adb.exe,
    then adb on PATH.

.PARAMETER Package
    Application id to smoke test, for example com.mimikko.mimikkoui.

.PARAMETER Apk
    Optional APK to install first (installed with -r).

.PARAMETER Activity
    Optional explicit component. When omitted the launcher activity is resolved
    with `cmd package resolve-activity --brief`.

.PARAMETER OutDir
    Directory for the report, the screenshot and the logcat dump.

.PARAMETER LaunchTimeoutSeconds
    How long to wait for the process after the start intent (default 25).

.EXAMPLE
    pwsh -File device-smoke.ps1 -Package com.mimikko.mimikkoui -Apk ..\build\app.apk -OutDir .\smoke

.NOTES
    Requires: PowerShell 7+ (or Windows PowerShell 5.1), Android platform-tools,
    a device in the `device` state. No drive letters, no hardcoded package names.
#>
[CmdletBinding()]
param(
    [string]$Adb = '',
    [string]$Package = '',
    [string]$Apk = '',
    [string]$Activity = '',
    [string]$OutDir = '',
    [int]$LaunchTimeoutSeconds = 25,
    [switch]$Help
)

$ErrorActionPreference = 'Stop'

function Show-Usage {
    Get-Help $PSCommandPath -Detailed
}

if ($Help -or -not $Package -or -not $OutDir) {
    Show-Usage
    if (-not $Help) { exit 2 }
    exit 0
}

function Resolve-Adb {
    param([string]$Explicit)
    $candidates = @()
    if ($Explicit) { $candidates += $Explicit }
    if ($env:ADB) { $candidates += $env:ADB }
    foreach ($var in @('ANDROID_HOME', 'ANDROID_SDK_ROOT')) {
        $root = [Environment]::GetEnvironmentVariable($var)
        if ($root) { $candidates += (Join-Path $root 'platform-tools/adb.exe') }
    }
    $onPath = Get-Command adb -ErrorAction SilentlyContinue
    if ($onPath) { $candidates += $onPath.Source }
    foreach ($candidate in $candidates) {
        if ($candidate -and (Test-Path -LiteralPath $candidate)) { return $candidate }
    }
    throw 'adb not found. Pass -Adb <path>, set $env:ADB, or set ANDROID_HOME.'
}

$report = [System.Collections.Generic.List[string]]::new()
function Add-Line {
    param([string]$Text)
    $report.Add($Text)
    Write-Host $Text
}

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$reportPath = Join-Path $OutDir 'smoke-report.txt'
$shotPath = Join-Path $OutDir 'smoke-launch.png'
$logPath = Join-Path $OutDir 'smoke-logcat.txt'

$failures = 0
function Fail {
    param([string]$Text)
    Add-Line "FAIL $Text"
    $script:failures++
}

try {
    $adbExe = Resolve-Adb -Explicit $Adb
}
catch {
    Add-Line "FAIL $($_.Exception.Message)"
    Set-Content -LiteralPath $reportPath -Value $report -Encoding utf8
    exit 1
}

function Invoke-Adb {
    param([string[]]$Arguments)
    $output = & $adbExe @Arguments 2>&1 | Out-String
    return $output.Trim()
}

Add-Line "adb      = $adbExe"
Add-Line "package  = $Package"
Add-Line "apk      = $(if ($Apk) { $Apk } else { '(none, not installing)' })"
Add-Line "out      = $OutDir"
Add-Line ''

Add-Line '== step 1: device state =='
$devices = Invoke-Adb @('devices')
if ($devices -match '\tdevice') { Add-Line 'ok device present' } else { Fail 'no device in device state' }

if ($Apk) {
    Add-Line ''
    Add-Line '== step 2: install =='
    if (-not (Test-Path -LiteralPath $Apk)) {
        Fail "APK not found: $Apk"
    }
    else {
        $installOut = Invoke-Adb @('install', '-r', (Resolve-Path -LiteralPath $Apk).Path)
        Add-Line $installOut
        if ($installOut -notmatch 'Success') { Fail 'install did not report Success' }
        else { Add-Line 'ok installed' }
    }
}

Add-Line ''
Add-Line '== step 3: cold launch =='
Invoke-Adb @('logcat', '-c') | Out-Null
Invoke-Adb @('shell', 'am', 'force-stop', $Package) | Out-Null
Start-Sleep -Milliseconds 1200

$component = $Activity
if (-not $component) {
    $resolved = Invoke-Adb @('shell', 'cmd', 'package', 'resolve-activity', '--brief', $Package)
    $component = ($resolved -split "`n" | Where-Object { $_ -match '/' } | Select-Object -Last 1)
    if ($component) { $component = $component.Trim() }
}
if (-not $component) {
    Fail 'could not resolve a launcher activity; pass -Activity <pkg/Activity>'
}
else {
    Add-Line "component = $component"
    $startOut = Invoke-Adb @('shell', 'am', 'start', '-W', '-n', $component)
    Add-Line $startOut
}

$pidValue = ''
$deadline = (Get-Date).AddSeconds($LaunchTimeoutSeconds)
while ((Get-Date) -lt $deadline) {
    $pidValue = (Invoke-Adb @('shell', 'pidof', $Package)).Trim()
    if ($pidValue) { break }
    Start-Sleep -Seconds 1
}
if ($pidValue) { Add-Line "ok running, pid $pidValue" } else { Fail "process not alive after $LaunchTimeoutSeconds s" }

Add-Line ''
Add-Line '== step 4: capture =='
& $adbExe 'exec-out' 'screencap' '-p' > $shotPath
if ((Test-Path -LiteralPath $shotPath) -and ((Get-Item -LiteralPath $shotPath).Length -gt 100)) {
    Add-Line "ok screenshot $shotPath ($((Get-Item -LiteralPath $shotPath).Length) bytes)"
}
else {
    Fail 'screenshot is empty or too small'
}

$log = Invoke-Adb @('logcat', '-d', '-v', 'time')
Set-Content -LiteralPath $logPath -Value $log -Encoding utf8
$crashKeys = @('FATAL EXCEPTION', 'AndroidRuntime', 'VerifyError', 'NoSuchMethodError', 'ClassNotFoundException', 'ANR in')
$crashLines = @($log -split "`n" | Where-Object { $line = $_; ($crashKeys | Where-Object { $line -match $_ }) })
Add-Line "logcat dumped to $logPath"

Add-Line ''
Add-Line '== step 5: verdict =='
if ($crashLines.Count -gt 0) {
    Fail "$($crashLines.Count) crash-like logcat line(s)"
    $crashLines | Select-Object -First 20 | ForEach-Object { Add-Line "  $_" }
}
else {
    Add-Line 'ok no crash-like logcat lines'
}

Set-Content -LiteralPath $reportPath -Value $report -Encoding utf8
Add-Line "report written to $reportPath"

if ($failures -gt 0) {
    Write-Host "$failures check(s) failed"
    exit 1
}
Write-Host 'smoke test passed'
exit 0
