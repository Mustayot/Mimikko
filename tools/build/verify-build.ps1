<#
.SYNOPSIS
    Compares two APKs entry by entry: name sets, per-entry SHA-256, entry counts
    and the signing certificate fingerprint of META-INF/*.RSA.

.DESCRIPTION
    This is the acceptance gate for the archived rebuild. It answers one
    question with evidence: does the rebuilt APK carry the same payload as the
    reference baseline, and is the only difference the signature?

    Comparison rules:

      * Entry name sets are compared both ways and every common entry is hashed
        with SHA-256.
      * Signature entries are META-INF/*.SF, *.RSA, *.DSA, *.EC and
        META-INF/MANIFEST.MF at the top level of META-INF only. META-INF/services
        entries are payload, not signature, and are always compared strictly,
        like every other payload entry.
      * Payload differences are unexpected by definition and always fail the
        comparison.
      * Signature differences are reported separately, because a rebuild signed
        with a different key is the normal case:
            Expected (default) - signature differences are reported, not fatal.
            Strict             - signature differences fail the comparison.
            Ignore             - signature difference details are suppressed;
                                 only the certificate fingerprints are printed.
      * The X.509 certificate inside each META-INF/*.RSA is decoded and
        fingerprinted with SHA-256, so two runs are compared by signer identity
        rather than by opaque signature bytes.
      * META-INF/MANIFEST.MF is additionally compared as a single hash, because
        the signer derives it from the whole payload: one equal hash is a
        second, independent confirmation that no payload entry differs.

.PARAMETER ReferenceApk
    The reference APK. Defaults to baseline/archived.apk in this repository,
    which is the archived baseline and is now tracked (docs/decisions/0009).
    Pass an explicit path when comparing against another build.

.PARAMETER CandidateApk
    The APK under test, normally the signed output of sign-apk.ps1.

.PARAMETER SignaturePolicy
    Expected (default), Strict or Ignore. See the description.

.PARAMETER MaxDetail
    Maximum number of individual difference lines to print. Defaults to 50.

.PARAMETER Json
    Emit a single JSON object instead of key=value lines.

.PARAMETER OutFile
    Optional path that receives the same summary, written as UTF-8 without BOM.

.OUTPUTS
    A machine-readable summary. Exit codes: 0 comparison passed, 2 unexpected
    differences, 1 usage or IO error.

.EXAMPLE
    pwsh -File tools/build/verify-build.ps1 -ReferenceApk <local>/baseline/archived.apk -CandidateApk out/v19-signed.apk

.EXAMPLE
    pwsh -File tools/build/verify-build.ps1 -ReferenceApk baseline.apk -CandidateApk rebuilt.apk -SignaturePolicy Strict -Json
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $false)]
    [string]$ReferenceApk,

    [Parameter(Mandatory = $true)]
    [string]$CandidateApk,

    [ValidateSet('Expected', 'Strict', 'Ignore')]
    [string]$SignaturePolicy = 'Expected',

    [int]$MaxDetail = 50,

    [switch]$Json,

    [string]$OutFile
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Add-Type -AssemblyName System.IO.Compression.FileSystem

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
function Fail {
    param([string]$Problem)
    Write-Host "ERROR: $Problem" -ForegroundColor Red
    exit 1
}

function Test-SignatureEntry {
    param([string]$Name)
    if (-not $Name.StartsWith('META-INF/', [StringComparison]::Ordinal)) { return $false }
    $rest = $Name.Substring('META-INF/'.Length)
    if ($rest.Contains('/')) { return $false }   # META-INF/services/* is payload
    return (($rest -cmatch '^MANIFEST\.MF$') -or ($rest -cmatch '\.(SF|RSA|DSA|EC)$'))
}

function Get-FileHashBytes {
    param([byte[]]$Bytes)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try { return [BitConverter]::ToString($sha.ComputeHash($Bytes)).Replace('-', '').ToLowerInvariant() }
    finally { $sha.Dispose() }
}

function Read-DerLength {
    param([byte[]]$Bytes, [int]$Offset, [ref]$HeaderLength)
    $first = $Bytes[$Offset]
    if ($first -lt 0x80) { $HeaderLength.Value = 1; return [int]$first }
    $count = $first -band 0x7F
    if ($count -lt 1 -or $count -gt 4) { return -1 }
    $value = 0
    for ($i = 0; $i -lt $count; $i++) { $value = ($value -shl 8) -bor $Bytes[$Offset + 1 + $i] }
    $HeaderLength.Value = 1 + $count
    return [int]$value
}

function Get-CertificateFromPkcs7 {
    # The signature block is a PKCS#7 SignedData that embeds the signer's X.509
    # certificate as a plain DER SEQUENCE. A PKCS#7 parser is not available in
    # every PowerShell edition, so scan for candidate DER SEQUENCEs and keep the
    # first that parses as an X.509 certificate. The scan is bounded by the
    # signature block size (about 1 KB in practice).
    param([byte[]]$Bytes)
    for ($i = 0; $i -lt $Bytes.Length - 4; $i++) {
        if ($Bytes[$i] -ne 0x30) { continue }
        $headerLength = 0
        $length = Read-DerLength -Bytes $Bytes -Offset ($i + 1) -HeaderLength ([ref]$headerLength)
        if ($length -le 100) { continue }
        $total = 1 + $headerLength + $length
        if (($i + $total) -gt $Bytes.Length) { continue }
        $candidate = New-Object byte[] $total
        [Array]::Copy($Bytes, $i, $candidate, 0, $total)
        try {
            $cert = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2(, $candidate)
            if ($cert.Subject) { return $cert }
        } catch {
            continue
        }
    }
    return $null
}

function Get-EntryBytes {
    param($Entry)
    $stream = $Entry.Open()
    try {
        $memory = New-Object System.IO.MemoryStream
        $stream.CopyTo($memory)
        return $memory.ToArray()
    } finally {
        $stream.Dispose()
    }
}

function Get-SignerInfo {
    param($Zip)
    $results = New-Object System.Collections.Generic.List[object]
    foreach ($entry in $Zip.Entries) {
        if ($entry.FullName -notmatch '^META-INF/[^/]+\.(RSA|DSA|EC)$') { continue }
        $bytes = Get-EntryBytes -Entry $entry
        $cert = Get-CertificateFromPkcs7 -Bytes $bytes
        if ($null -eq $cert) {
            $results.Add([pscustomobject]@{
                Entry   = $entry.FullName
                Subject = '<undecodable>'
                Sha256  = (Get-FileHashBytes -Bytes $bytes)
                Decoded = $false
            })
        } else {
            $sha = [System.Security.Cryptography.SHA256]::Create()
            try { $fingerprint = [BitConverter]::ToString($sha.ComputeHash($cert.RawData)).Replace('-', '').ToLowerInvariant() }
            finally { $sha.Dispose() }
            $results.Add([pscustomobject]@{
                Entry   = $entry.FullName
                Subject = $cert.Subject
                Sha256  = $fingerprint
                Decoded = $true
            })
        }
    }
    return $results
}

function Get-EntryHashMap {
    param($Zip, [System.Security.Cryptography.SHA256]$Hasher)
    $map = [hashtable]::new([StringComparer]::Ordinal)
    foreach ($entry in $Zip.Entries) {
        $stream = $entry.Open()
        try {
            $Hasher.Initialize()
            $map[$entry.FullName] = [BitConverter]::ToString($Hasher.ComputeHash($stream)).Replace('-', '').ToLowerInvariant()
        } finally {
            $stream.Dispose()
        }
    }
    return $map
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
if ([string]::IsNullOrWhiteSpace($ReferenceApk)) {
    $defaultReference = Join-Path ([System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))) 'baseline/archived.apk'
    if (-not (Test-Path -LiteralPath $defaultReference)) {
        Write-Output 'result=FAIL'
        Write-Output ('problem=No -ReferenceApk supplied and the tracked baseline is missing at ' + $defaultReference)
        exit 1
    }
    $ReferenceApk = $defaultReference
}

foreach ($path in @($ReferenceApk, $CandidateApk)) {
    if (-not (Test-Path -LiteralPath $path)) { Fail "APK not found: '$path'" }
}
$ReferenceApk = [System.IO.Path]::GetFullPath($ReferenceApk)
$CandidateApk = [System.IO.Path]::GetFullPath($CandidateApk)

$refZip = $null
$candZip = $null
try {
    $refZip = [System.IO.Compression.ZipFile]::OpenRead($ReferenceApk)
    $candZip = [System.IO.Compression.ZipFile]::OpenRead($CandidateApk)

    # ZIP names are case sensitive. A repeated name cannot be given an
    # unambiguous payload identity, even when the final occurrence matches.
    $refNames = [hashtable]::new([StringComparer]::Ordinal)
    $candNames = [hashtable]::new([StringComparer]::Ordinal)
    foreach ($entry in $refZip.Entries) {
        if ($refNames.ContainsKey($entry.FullName)) { Fail 'Duplicate reference entry.' }
        $refNames.Add($entry.FullName, $true)
    }
    foreach ($entry in $candZip.Entries) {
        if ($candNames.ContainsKey($entry.FullName)) { Fail 'Duplicate candidate entry.' }
        $candNames.Add($entry.FullName, $true)
    }

    $onlyReference = New-Object System.Collections.Generic.List[string]
    foreach ($name in $refNames.Keys) { if (-not $candNames.ContainsKey($name)) { $onlyReference.Add($name) } }
    $onlyCandidate = New-Object System.Collections.Generic.List[string]
    foreach ($name in $candNames.Keys) { if (-not $refNames.ContainsKey($name)) { $onlyCandidate.Add($name) } }
    $onlyReference.Sort()
    $onlyCandidate.Sort()

    $hasher = [System.Security.Cryptography.SHA256]::Create()
    try {
        $refHashMap = Get-EntryHashMap -Zip $refZip -Hasher $hasher
        $candHashMap = Get-EntryHashMap -Zip $candZip -Hasher $hasher
    } finally {
        $hasher.Dispose()
    }

    $payloadContentMismatch = New-Object System.Collections.Generic.List[string]
    $signatureContentMismatch = New-Object System.Collections.Generic.List[string]
    foreach ($name in $refHashMap.Keys) {
        if (-not $candHashMap.ContainsKey($name)) { continue }
        if ($refHashMap[$name] -eq $candHashMap[$name]) { continue }
        if (Test-SignatureEntry -Name $name) { $signatureContentMismatch.Add($name) } else { $payloadContentMismatch.Add($name) }
    }
    $payloadContentMismatch.Sort()
    $signatureContentMismatch.Sort()

    $payloadOnlyReference = @($onlyReference | Where-Object { -not (Test-SignatureEntry -Name $_) })
    $payloadOnlyCandidate = @($onlyCandidate | Where-Object { -not (Test-SignatureEntry -Name $_) })
    $signatureOnlyReference = @($onlyReference | Where-Object { Test-SignatureEntry -Name $_ })
    $signatureOnlyCandidate = @($onlyCandidate | Where-Object { Test-SignatureEntry -Name $_ })

    $refSigners = @(Get-SignerInfo -Zip $refZip)
    $candSigners = @(Get-SignerInfo -Zip $candZip)

    # META-INF/MANIFEST.MF holds one digest per payload entry, so one equal hash
    # confirms the whole payload independently of the per-entry pass.
    $manifestHashes = @{}
    foreach ($pair in @(
        @{ Key = 'reference'; Zip = $refZip },
        @{ Key = 'candidate'; Zip = $candZip }
    )) {
        $manifestEntry = $pair.Zip.GetEntry('META-INF/MANIFEST.MF')
        if ($null -eq $manifestEntry) {
            $manifestHashes[$pair.Key] = 'ABSENT'
        } else {
            $manifestHashes[$pair.Key] = (Get-FileHashBytes -Bytes (Get-EntryBytes -Entry $manifestEntry))
        }
    }
} finally {
    if ($null -ne $refZip) { $refZip.Dispose() }
    if ($null -ne $candZip) { $candZip.Dispose() }
}

$refFingerprints = @($refSigners | ForEach-Object { $_.Sha256 })
$candFingerprints = @($candSigners | ForEach-Object { $_.Sha256 })
$signerIdentical = ($refFingerprints.Count -gt 0) -and ($refFingerprints.Count -eq $candFingerprints.Count)
if ($signerIdentical) {
    for ($i = 0; $i -lt $refFingerprints.Count; $i++) {
        if ($refFingerprints[$i] -ne $candFingerprints[$i]) { $signerIdentical = $false; break }
    }
}

$payloadUnexpected = $payloadOnlyReference.Count + $payloadOnlyCandidate.Count + $payloadContentMismatch.Count
$signatureDifferences = $signatureContentMismatch.Count + $signatureOnlyReference.Count + $signatureOnlyCandidate.Count

$pass = ($payloadUnexpected -eq 0)
if ($SignaturePolicy -eq 'Strict' -and $signatureDifferences -gt 0) { $pass = $false }

$details = New-Object System.Collections.Generic.List[string]
foreach ($name in $payloadOnlyReference) { $details.Add("only_in_reference $name") }
foreach ($name in $payloadOnlyCandidate) { $details.Add("only_in_candidate $name") }
foreach ($name in $payloadContentMismatch) { $details.Add("content_mismatch $name") }
if ($SignaturePolicy -ne 'Ignore') {
    foreach ($name in $signatureOnlyReference) { $details.Add("signature_only_in_reference $name") }
    foreach ($name in $signatureOnlyCandidate) { $details.Add("signature_only_in_candidate $name") }
    foreach ($name in $signatureContentMismatch) { $details.Add("signature_content_mismatch $name") }
}

$summary = [ordered]@{
    reference_apk                   = $ReferenceApk
    candidate_apk                   = $CandidateApk
    signature_policy                = $SignaturePolicy
    reference_entries               = $refNames.Count
    candidate_entries               = $candNames.Count
    entries_hashed                  = $refHashMap.Count
    only_in_reference               = $payloadOnlyReference.Count
    only_in_candidate               = $payloadOnlyCandidate.Count
    content_mismatch                = $payloadContentMismatch.Count
    unexpected_differences          = $payloadUnexpected
    signature_only_in_reference     = $(if ($SignaturePolicy -eq 'Ignore') { 0 } else { $signatureOnlyReference.Count })
    signature_only_in_candidate     = $(if ($SignaturePolicy -eq 'Ignore') { 0 } else { $signatureOnlyCandidate.Count })
    signature_content_differing     = $(if ($SignaturePolicy -eq 'Ignore') { 0 } else { $signatureContentMismatch.Count })
    signature_differences           = $(if ($SignaturePolicy -eq 'Ignore') { 0 } else { $signatureDifferences })
    reference_signer_count          = $refSigners.Count
    candidate_signer_count          = $candSigners.Count
    reference_signer_cert_sha256    = ($refFingerprints -join ',')
    candidate_signer_cert_sha256    = ($candFingerprints -join ',')
    reference_signer_subject        = (@($refSigners | ForEach-Object { $_.Subject }) -join ' | ')
    candidate_signer_subject        = (@($candSigners | ForEach-Object { $_.Subject }) -join ' | ')
    signer_certificate_identical    = $signerIdentical
    reference_manifest_sha256       = $manifestHashes['reference']
    candidate_manifest_sha256       = $manifestHashes['candidate']
    meta_inf_manifest_identical     = ($manifestHashes['reference'] -eq $manifestHashes['candidate'])
    detail_truncated                = ($details.Count -gt $MaxDetail)
    details                         = @($details | Select-Object -First $MaxDetail)
    result                          = $(if ($pass) { 'PASS' } else { 'FAIL' })
}

if ($Json) {
    $rendered = ($summary | ConvertTo-Json -Depth 4)
} else {
    $lines = New-Object System.Collections.Generic.List[string]
    foreach ($key in $summary.Keys) {
        if ($key -eq 'details') { continue }
        $lines.Add(('{0}={1}' -f $key, $summary[$key]))
    }
    foreach ($detail in $summary.details) { $lines.Add("detail=$detail") }
    $rendered = ($lines -join [Environment]::NewLine)
}

Write-Output $rendered

if (-not [string]::IsNullOrWhiteSpace($OutFile)) {
    $OutFile = [System.IO.Path]::GetFullPath($OutFile)
    $parent = Split-Path -Parent $OutFile
    if ($parent -and -not (Test-Path -LiteralPath $parent)) { New-Item -ItemType Directory -Force -Path $parent | Out-Null }
    [System.IO.File]::WriteAllText($OutFile, $rendered + [Environment]::NewLine, (New-Object System.Text.UTF8Encoding($false)))
}

if ($pass) { exit 0 }
exit 2
