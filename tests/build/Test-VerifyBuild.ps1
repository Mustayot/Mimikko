<#
.SYNOPSIS
    Smoke test for tools/build/verify-build.ps1, using the archived baseline
    APKs as the fixture.

.DESCRIPTION
    verify-build.ps1 is the gate that decides whether a rebuild is equivalent to
    the reference baseline, so it has to be tested against known inputs. This
    test does three things:

      1. Runs the comparator over the archived baseline pair
         (<local>/baseline/archived.apk vs archived-rebuilt.apk) and asserts
         that it reports PASS with zero payload differences and exactly one
         differing signature entry, META-INF/ANDROIDD.RSA. That difference is the
         recorded, expected outcome of the historical rebuild.
      2. Asserts the machine-readable summary contains the fields the rest of
         the tooling depends on.
      3. Runs the comparator in Strict mode over the same pair and asserts a
         non-zero exit, proving the pass/fail path is wired up and that the
         comparator is not silently ignoring differences.

    The baseline APKs are excluded from version control (they are 74 MB each and
    are third-party builds). When they are absent this test reports SKIP with the
    reason instead of failing, so a fresh clone stays green.

.PARAMETER RepoRoot
    Repository root. Defaults to two levels above this script (tests/build).

.PARAMETER BaselineApk
    Reference APK. Defaults to <local>/baseline/archived.apk.

.PARAMETER RebuiltApk
    Comparison APK. Defaults to <local>/baseline/archived-rebuilt.apk.

.PARAMETER Quiet
    Print only failures and the summary.

.OUTPUTS
    One "check=... result=PASS|FAIL|SKIP" line per assertion, then a summary.
    Exit codes: 0 passed or skipped, 1 at least one failure.

.EXAMPLE
    pwsh -File tests/build/Test-VerifyBuild.ps1
#>
[CmdletBinding()]
param(
    [string]$RepoRoot,
    [string]$BaselineApk,
    [string]$RebuiltApk,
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

function Get-SummaryValue {
    param([string[]]$Lines, [string]$Key)
    foreach ($line in $Lines) {
        if ($line -like "$Key=*") { return $line.Substring($Key.Length + 1) }
    }
    return $null
}

$here = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($here)) { throw 'Cannot resolve $PSScriptRoot; run this script from a file.' }
if ([string]::IsNullOrWhiteSpace($RepoRoot)) {
    $RepoRoot = [System.IO.Path]::GetFullPath((Join-Path $here '..\..'))
} else {
    $RepoRoot = [System.IO.Path]::GetFullPath($RepoRoot)
}
$localArchive = if ($env:MIMIKKO_LOCAL_ARCHIVE) {
    $env:MIMIKKO_LOCAL_ARCHIVE
} else {
    Join-Path (Split-Path -Parent $RepoRoot) 'Mimikko-local'
}
if ([string]::IsNullOrWhiteSpace($BaselineApk)) { $BaselineApk = Join-Path $localArchive 'baseline/archived.apk' }
if ([string]::IsNullOrWhiteSpace($RebuiltApk)) { $RebuiltApk = Join-Path $localArchive 'baseline/archived-rebuilt.apk' }
$verifyScript = Join-Path $RepoRoot 'tools/build/verify-build.ps1'

Write-Output "repo_root=$RepoRoot"

Write-Check -Name 'verify_build_script_present' -Ok (Test-Path -LiteralPath $verifyScript) -Detail $verifyScript
if (-not (Test-Path -LiteralPath $verifyScript)) {
    Write-Output 'result=FAIL'
    exit 1
}

if (-not (Test-Path -LiteralPath $BaselineApk)) {
    Write-Skip -Name 'baseline_pair_comparison' -Reason "reference APK not present at '$BaselineApk'; it is excluded from version control"
} elseif (-not (Test-Path -LiteralPath $RebuiltApk)) {
    Write-Skip -Name 'baseline_pair_comparison' -Reason "comparison APK not present at '$RebuiltApk'; it is excluded from version control"
} else {
    # --- expected policy ----------------------------------------------------
    $expectedOutput = & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $verifyScript -ReferenceApk $BaselineApk -CandidateApk $RebuiltApk 2>&1
    $expectedExit = $LASTEXITCODE
    foreach ($line in $expectedOutput) { if (-not $Quiet) { Write-Output ("log=" + $line) } }

    Write-Check -Name 'expected_policy_exit_code' -Ok ($expectedExit -eq 0) -Detail ("exit=$expectedExit expected=0")
    $resultValue = Get-SummaryValue -Lines $expectedOutput -Key 'result'
    Write-Check -Name 'expected_policy_result_field' -Ok ($resultValue -eq 'PASS') -Detail ("result=$resultValue")

    Write-Check -Name 'baseline_reference_entries' -Ok ((Get-SummaryValue -Lines $expectedOutput -Key 'reference_entries') -eq '2393') -Detail ("reference_entries=" + (Get-SummaryValue -Lines $expectedOutput -Key 'reference_entries') + ' expected=2393')
    Write-Check -Name 'baseline_candidate_entries' -Ok ((Get-SummaryValue -Lines $expectedOutput -Key 'candidate_entries') -eq '2393') -Detail ("candidate_entries=" + (Get-SummaryValue -Lines $expectedOutput -Key 'candidate_entries') + ' expected=2393')
    Write-Check -Name 'baseline_no_unique_entries' -Ok (((Get-SummaryValue -Lines $expectedOutput -Key 'only_in_reference') -eq '0') -and ((Get-SummaryValue -Lines $expectedOutput -Key 'only_in_candidate') -eq '0')) -Detail 'no entry exists on one side only'
    Write-Check -Name 'baseline_payload_identical' -Ok ((Get-SummaryValue -Lines $expectedOutput -Key 'content_mismatch') -eq '0') -Detail ("content_mismatch=" + (Get-SummaryValue -Lines $expectedOutput -Key 'content_mismatch') + ' expected=0')
    Write-Check -Name 'baseline_single_signature_difference' -Ok (((Get-SummaryValue -Lines $expectedOutput -Key 'signature_content_differing') -eq '1') -and ($expectedOutput -match 'signature_content_mismatch META-INF/ANDROIDD\.RSA')) -Detail 'exactly one differing signature entry: META-INF/ANDROIDD.RSA'
    Write-Check -Name 'baseline_manifest_identical' -Ok ((Get-SummaryValue -Lines $expectedOutput -Key 'meta_inf_manifest_identical') -eq 'True') -Detail 'META-INF/MANIFEST.MF hashes agree'
    Write-Check -Name 'summary_fields_present' -Ok (
        ($null -ne (Get-SummaryValue -Lines $expectedOutput -Key 'entries_hashed')) -and
        ($null -ne (Get-SummaryValue -Lines $expectedOutput -Key 'reference_signer_cert_sha256')) -and
        ($null -ne (Get-SummaryValue -Lines $expectedOutput -Key 'candidate_signer_cert_sha256')) -and
        ($null -ne (Get-SummaryValue -Lines $expectedOutput -Key 'unexpected_differences'))
    ) -Detail 'entries_hashed, signer fingerprints and unexpected_differences are reported'

    # --- strict policy ------------------------------------------------------
    $strictOutput = & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $verifyScript -ReferenceApk $BaselineApk -CandidateApk $RebuiltApk -SignaturePolicy Strict 2>&1
    $strictExit = $LASTEXITCODE
    foreach ($line in $strictOutput) { if (-not $Quiet) { Write-Output ("log=" + $line) } }
    Write-Check -Name 'strict_policy_fails_on_signature_difference' -Ok ($strictExit -eq 2) -Detail ("exit=$strictExit expected=2")
}

Write-Output ("passed={0} skipped={1} failed={2}" -f $script:PassCount, $script:SkipCount, $script:Failures.Count)
if ($script:Failures.Count -gt 0) {
    Write-Output 'result=FAIL'
    foreach ($failure in $script:Failures) { Write-Output "failure=$failure" }
    exit 1
}
Write-Output 'result=PASS'
exit 0
