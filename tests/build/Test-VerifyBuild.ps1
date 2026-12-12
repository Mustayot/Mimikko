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

    The reference APK is tracked at baseline/archived.apk, so the expected-policy
    path runs in a bare clone. The historical rebuilt APK is not tracked (it is a
    duplicate rebuild of the same tree); without it the test compares the baseline
    against itself, which asserts the same PASS/zero-difference behaviour and drops
    only the "one differing signature entry" assertion, reporting that one as SKIP.
    The negative control is then the tracked official 2.7.6 sample, which must
    produce payload differences: a comparator that passes everything is worse than
    no comparator.

.PARAMETER RepoRoot
    Repository root. Defaults to two levels above this script (tests/build).

.PARAMETER BaselineApk
    Reference APK. Defaults to baseline/archived.apk in this repository, falling
    back to <local>/baseline/archived.apk.

.PARAMETER RebuiltApk
    Comparison APK. Defaults to <local>/baseline/archived-rebuilt.apk when it
    exists, otherwise to the reference APK itself (self-comparison).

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
if ([string]::IsNullOrWhiteSpace($BaselineApk)) {
    $trackedBaseline = Join-Path $RepoRoot 'baseline/archived.apk'
    if (Test-Path -LiteralPath $trackedBaseline) {
        $BaselineApk = $trackedBaseline
    } else {
        $BaselineApk = Join-Path $localArchive 'baseline/archived.apk'
    }
}
$selfComparison = $false
if ([string]::IsNullOrWhiteSpace($RebuiltApk)) {
    $historicalRebuild = Join-Path $localArchive 'baseline/archived-rebuilt.apk'
    if (Test-Path -LiteralPath $historicalRebuild) {
        $RebuiltApk = $historicalRebuild
    } else {
        $RebuiltApk = $BaselineApk
        $selfComparison = $true
    }
}
if ([System.IO.Path]::GetFullPath($RebuiltApk) -eq [System.IO.Path]::GetFullPath($BaselineApk)) {
    $selfComparison = $true
}
$negativeControl = Join-Path $RepoRoot 'upstream/official-2.7.6.apk'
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
    if ($selfComparison) {
        Write-Skip -Name 'baseline_single_signature_difference' -Reason 'the historical rebuilt APK (archived-rebuilt.apk) is not tracked, so the pair that differs only in its signature is not available; set -RebuiltApk to run this assertion'
        Write-Check -Name 'baseline_signature_identical_under_self_comparison' -Ok (((Get-SummaryValue -Lines $expectedOutput -Key 'signature_content_differing') -eq '0') -and ((Get-SummaryValue -Lines $expectedOutput -Key 'signer_certificate_identical') -eq 'True')) -Detail 'a file compared with itself has no signature difference either'
    } else {
        Write-Check -Name 'baseline_single_signature_difference' -Ok (((Get-SummaryValue -Lines $expectedOutput -Key 'signature_content_differing') -eq '1') -and ($expectedOutput -match 'signature_content_mismatch META-INF/ANDROIDD\.RSA')) -Detail 'exactly one differing signature entry: META-INF/ANDROIDD.RSA'
    }
    Write-Check -Name 'baseline_manifest_identical' -Ok ((Get-SummaryValue -Lines $expectedOutput -Key 'meta_inf_manifest_identical') -eq 'True') -Detail 'META-INF/MANIFEST.MF hashes agree'
    Write-Check -Name 'summary_fields_present' -Ok (
        ($null -ne (Get-SummaryValue -Lines $expectedOutput -Key 'entries_hashed')) -and
        ($null -ne (Get-SummaryValue -Lines $expectedOutput -Key 'reference_signer_cert_sha256')) -and
        ($null -ne (Get-SummaryValue -Lines $expectedOutput -Key 'candidate_signer_cert_sha256')) -and
        ($null -ne (Get-SummaryValue -Lines $expectedOutput -Key 'unexpected_differences'))
    ) -Detail 'entries_hashed, signer fingerprints and unexpected_differences are reported'

    # --- strict policy ------------------------------------------------------
    # Strict fails on a signature difference. Under a self-comparison there is no
    # such difference to fail on, so the negative control carries this assertion:
    # a different application must fail loudly whatever the policy.
    if ($selfComparison) {
        $strictTarget = if (Test-Path -LiteralPath $negativeControl) { $negativeControl } else { $null }
        if ($null -eq $strictTarget) {
            Write-Skip -Name 'strict_policy_fails_on_signature_difference' -Reason "neither a signature-differing pair nor the negative control at '$negativeControl' is available"
        } else {
            $strictOutput = & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $verifyScript -ReferenceApk $BaselineApk -CandidateApk $strictTarget -SignaturePolicy Strict 2>&1
            $strictExit = $LASTEXITCODE
            foreach ($line in $strictOutput) { if (-not $Quiet) { Write-Output ("log=" + $line) } }
            Write-Check -Name 'strict_policy_fails_on_signature_difference' -Ok ($strictExit -eq 2) -Detail ("negative control '$([System.IO.Path]::GetFileName($strictTarget))' exit=$strictExit expected=2")
        }
    } else {
        $strictOutput = & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $verifyScript -ReferenceApk $BaselineApk -CandidateApk $RebuiltApk -SignaturePolicy Strict 2>&1
        $strictExit = $LASTEXITCODE
        foreach ($line in $strictOutput) { if (-not $Quiet) { Write-Output ("log=" + $line) } }
        Write-Check -Name 'strict_policy_fails_on_signature_difference' -Ok ($strictExit -eq 2) -Detail ("exit=$strictExit expected=2")
    }

    # --- negative control ---------------------------------------------------
    if (Test-Path -LiteralPath $negativeControl) {
        $controlOutput = & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $verifyScript -ReferenceApk $BaselineApk -CandidateApk $negativeControl 2>&1
        $controlExit = $LASTEXITCODE
        foreach ($line in $controlOutput) { if (-not $Quiet) { Write-Output ("log=" + $line) } }
        $controlDifferences = [int](Get-SummaryValue -Lines $controlOutput -Key 'unexpected_differences')
        Write-Check -Name 'negative_control_reports_differences' -Ok (($controlExit -eq 2) -and ($controlDifferences -gt 100)) -Detail ("official 2.7.6 vs baseline: exit=$controlExit unexpected_differences=$controlDifferences expected=exit 2 and more than 100")
    } else {
        Write-Skip -Name 'negative_control_reports_differences' -Reason "the official 2.7.6 sample is not present at '$negativeControl'"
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
