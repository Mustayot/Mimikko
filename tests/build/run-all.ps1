<#
.SYNOPSIS
    Runs every smoke test under tests/build and aggregates the result.

.DESCRIPTION
    Each Test-*.ps1 script is executed in a fresh Windows PowerShell process so
    that one failing test cannot poison the state of the next. A test passes when
    it exits 0, which includes the documented SKIP paths (checks that need
    material excluded from version control).

    This runner needs no network, no JDK and no Android tooling: it only exercises
    the archived tree and the comparator script.

.PARAMETER RepoRoot
    Repository root. Defaults to two levels above this script (tests/build).

.PARAMETER Quiet
    Pass -Quiet to the individual tests.

.OUTPUTS
    One "test=<name> exit=<code> result=PASS|FAIL" line per test, then a summary.
    Exit codes: 0 all tests passed, 1 at least one test failed.

.EXAMPLE
    pwsh -File tests/build/run-all.ps1

.EXAMPLE
    pwsh -File tests/build/run-all.ps1 -Quiet
#>
[CmdletBinding()]
param(
    [string]$RepoRoot,
    [switch]$Quiet
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$here = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($here)) { throw 'Cannot resolve $PSScriptRoot; run this script from a file.' }
if ([string]::IsNullOrWhiteSpace($RepoRoot)) {
    $RepoRoot = [System.IO.Path]::GetFullPath((Join-Path $here '..\..'))
} else {
    $RepoRoot = [System.IO.Path]::GetFullPath($RepoRoot)
}

$shell = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
if (-not (Test-Path -LiteralPath $shell)) { $shell = 'powershell.exe' }

Write-Output "repo_root=$RepoRoot"
Write-Output "test_host=$shell"

$tests = @(Get-ChildItem -LiteralPath $here -Filter 'Test-*.ps1' -File | Sort-Object Name)
if ($tests.Count -eq 0) {
    Write-Output 'result=FAIL'
    Write-Output "failure=no Test-*.ps1 files found in $here"
    exit 1
}

$failures = New-Object System.Collections.Generic.List[string]
foreach ($test in $tests) {
    $arguments = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $test.FullName, '-RepoRoot', $RepoRoot)
    if ($Quiet) { $arguments += '-Quiet' }
    & $shell @arguments
    $exitCode = $LASTEXITCODE
    if ($exitCode -eq 0) {
        Write-Output ('test={0} exit={1} result=PASS' -f $test.Name, $exitCode)
    } else {
        Write-Output ('test={0} exit={1} result=FAIL' -f $test.Name, $exitCode)
        $failures.Add($test.Name)
    }
}

Write-Output ("tests={0} failed={1}" -f $tests.Count, $failures.Count)
if ($failures.Count -gt 0) {
    Write-Output 'result=FAIL'
    foreach ($failure in $failures) { Write-Output "failure=$failure" }
    exit 1
}
Write-Output 'result=PASS'
exit 0
