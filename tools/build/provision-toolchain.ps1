<#
.SYNOPSIS
    Provisions the external Android reverse-engineering toolchain for the Mimikko
    archived build, pinned by version and SHA-256 into a local git-ignored cache.

.DESCRIPTION
    Downloads and verifies the artifacts that must NOT be committed to the
    repository:

        apktool              (jar)  - rebuilds the decoded smali/res tree
        uber-apk-signer      (jar)  - zipaligns and signs the rebuilt APK
        Android platform-tools       - optional; adb/install tooling only, not
                                       needed by apktool build or signing

    Every artifact is pinned to an exact version and an expected SHA-256. A
    mismatch is a hard error: the provisioner never installs an artifact it
    cannot verify.

    Once the cache is populated the build chain runs fully offline. Nothing in
    this script is required at build time except the verified cache contents.

    Verification levels differ per artifact and this matters:

        apktool.jar, uber-apk-signer.jar
            SHA-256 pinned and verified against the exact bytes that produced
            the archived rebuild result. Verified locally.

        platform-tools
            The upstream zip archive hash was NOT pinned in this pass because
            the provisioning host had no network access. Two mitigations are
            applied: pass -PlatformToolsSha256 with a hash you trust to pin the
            archive, and after extraction the SHA-256 of adb.exe is always
            verified against the pinned file hash. This is weaker than an
            archive pin; treat it as such.

.PARAMETER CacheDir
    Cache root. Defaults to <repo>/tools/build/.cache/toolchain, which is
    git-ignored. Must be outside version control.

.PARAMETER Check
    Verify-only mode. Never downloads and never writes. Reports every artifact
    as PRESENT-OK, PRESENT-BAD-HASH or MISSING, and exits non-zero if anything
    is not usable. This is the mode to use inside tests and CI.

.PARAMETER Force
    Re-download even when a verified artifact is already cached.

.PARAMETER BuildOnly
    Provision or check only apktool for unsigned reconstruction. Do not fetch
    signing or device tools. Existing full-toolchain callers are unchanged.

.PARAMETER SkipPlatformTools
    Do not provision Android platform-tools. The apktool build and the signing
    step do not need them; only adb-based install workflows do.

.PARAMETER PlatformToolsSha256
    Optional SHA-256 of the platform-tools zip archive. When supplied, the
    archive is verified before extraction. When omitted, only the extracted
    adb.exe hash is verified and a warning is printed.

.PARAMETER JavaHome
    Optional JDK home used only to report the resolved java.exe in the summary.
    Not required by provisioning itself.

.OUTPUTS
    Machine-readable "key=value" lines on stdout. Exit codes: 0 success,
    1 usage or verification failure, 2 download failure.

.EXAMPLE
    pwsh -File tools/build/provision-toolchain.ps1

.EXAMPLE
    pwsh -File tools/build/provision-toolchain.ps1 -Check

.NOTES
    Network access is only used when an artifact has to be downloaded from
    scratch. -Check never touches the network.
#>
[CmdletBinding()]
param(
    [string]$CacheDir,
    [switch]$Check,
    [switch]$Force,
    [switch]$BuildOnly,
    [switch]$SkipPlatformTools,
    [string]$PlatformToolsSha256,
    [string]$JavaHome
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# ---------------------------------------------------------------------------
# Pinned artifact catalogue.
#
# Sha256 values were computed from the exact local bytes used to reproduce the
# archived build; the jars also exist byte-identically in the historical
# workspace toolchain, which is a second independent sample.
# ---------------------------------------------------------------------------
$Artifacts = @(
    [pscustomobject]@{
        Name        = 'apktool'
        Version     = '2.9.3'
        Kind        = 'jar'
        FileName    = 'apktool-2.9.3.jar'
        Url         = 'https://github.com/iBotPeaches/Apktool/releases/download/v2.9.3/apktool_2.9.3.jar'
        Sha256      = '7956EB04194300CE0D0A84AD18771EEBC94B89FB8D1DDCCE8EA4C056818646F4'
        HashPinned  = $true
    },
    [pscustomobject]@{
        Name        = 'uber-apk-signer'
        Version     = '1.3.0'
        Kind        = 'jar'
        FileName    = 'uber-apk-signer-1.3.0.jar'
        Url         = 'https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar'
        Sha256      = 'E1299FD6FCF4DA527DD53735B56127E8EA922A321128123B9C32D619BBA1D835'
        HashPinned  = $true
    }
)

$PlatformTools = [pscustomobject]@{
    Name     = 'platform-tools'
    Version  = '37.0.1'
    Kind     = 'zip'
    FileName = 'platform-tools_r37.0.1-win.zip'
    Url      = 'https://dl.google.com/android/repository/platform-tools_r37.0.1-win.zip'
    # Archive hash not pinned in this pass (no network on the provisioning
    # host). Post-extraction file hash below is pinned and always enforced.
    Sha256   = $null
    Files    = @{
        'adb.exe' = 'B4A6B455702684652CCCF7B46258B29E653538904359A58FD4931CF3EF286B3F'
    }
}

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------
function Resolve-RepoRoot {
    # tools/build -> repo root
    $here = $PSScriptRoot
    if ([string]::IsNullOrWhiteSpace($here)) { throw 'Cannot resolve $PSScriptRoot; run this script from a file, not a string.' }
    return [System.IO.Path]::GetFullPath((Join-Path $here '..\..'))
}

function Get-Sha256 {
    param([Parameter(Mandatory)][string]$Path)
    $stream = [System.IO.File]::OpenRead($Path)
    $hasher = [System.Security.Cryptography.SHA256]::Create()
    try {
        return [BitConverter]::ToString($hasher.ComputeHash($stream)).Replace('-', '')
    } finally {
        $hasher.Dispose()
        $stream.Dispose()
    }
}

function Write-Result {
    param([string]$Key, [string]$Value)
    Write-Output ('{0}={1}' -f $Key, $Value)
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------
$repoRoot = Resolve-RepoRoot
if ([string]::IsNullOrWhiteSpace($CacheDir)) {
    $CacheDir = Join-Path $repoRoot 'tools/build/.cache/toolchain'
}
$CacheDir = [System.IO.Path]::GetFullPath($CacheDir)

Write-Result 'repo_root' $repoRoot
Write-Result 'cache_dir' $CacheDir
Write-Result 'mode' $(if ($Check) { 'check' } else { 'provision' })

$failures = New-Object System.Collections.Generic.List[string]

if ($JavaHome) {
    $javaExe = Join-Path $JavaHome 'bin/java.exe'
    if (Test-Path -LiteralPath $javaExe) {
        # Native stderr is a terminating error under $ErrorActionPreference Stop
        # in Windows PowerShell; capture through a file instead.
        $versionLog = [System.IO.Path]::GetTempFileName()
        $previous = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        try { & $javaExe -version *> $versionLog } finally { $ErrorActionPreference = $previous }
        $javaVersion = (Get-Content -LiteralPath $versionLog -ErrorAction SilentlyContinue |
            Where-Object { $_ -match 'java version|openjdk version' } |
            Select-Object -First 1)
        if ([string]::IsNullOrWhiteSpace($javaVersion)) {
            $javaVersion = (Get-Content -LiteralPath $versionLog -ErrorAction SilentlyContinue | Select-Object -First 1)
        }
        $javaVersion = ([string]$javaVersion) -replace '^[^:]*java\.exe\s*:\s*', ''
        Remove-Item -LiteralPath $versionLog -Force -ErrorAction SilentlyContinue
        Write-Result 'java_executable' $javaExe
        Write-Result 'java_version' $javaVersion.Trim()
    } else {
        Write-Result 'java_executable' 'MISSING'
        $failures.Add("No java.exe under -JavaHome '$JavaHome'.")
    }
}

if (-not $Check) {
    if (-not (Test-Path -LiteralPath $CacheDir)) {
        New-Item -ItemType Directory -Force -Path $CacheDir | Out-Null
    }
}

function Install-Jar {
    param($Artifact)
    $target = Join-Path $CacheDir $Artifact.FileName
    $label  = $Artifact.Name

    if ((Test-Path -LiteralPath $target) -and -not $Force) {
        $actual = Get-Sha256 -Path $target
        if ($actual -eq $Artifact.Sha256) {
            Write-Result "$label.status" 'PRESENT-OK'
            Write-Result "$label.path" $target
            Write-Result "$label.sha256" $actual
            return
        }
        Write-Result "$label.status" 'PRESENT-BAD-HASH'
        Write-Result "$label.expected_sha256" $Artifact.Sha256
        Write-Result "$label.actual_sha256" $actual
        $failures.Add("$label at '$target' has the wrong SHA-256. Delete it and re-run with -Force.")
        return
    }

    if ($Check) {
        Write-Result "$label.status" 'MISSING'
        Write-Result "$label.expected_path" $target
        $failures.Add("$label is not provisioned at '$target'. Run this script without -Check on a host with network access, or place the file there manually and re-run -Check.")
        return
    }

    $tmp = "$target.download"
    if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force }
    Write-Result "$label.status" 'DOWNLOADING'
    Write-Result "$label.url" $Artifact.Url
    try {
        $ProgressPreference = 'SilentlyContinue'
        Invoke-WebRequest -Uri $Artifact.Url -OutFile $tmp -UseBasicParsing -TimeoutSec 300
    } catch {
        if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp -Force }
        Write-Result "$label.status" 'DOWNLOAD-FAILED'
        Write-Result "$label.error" $_.Exception.Message
        $failures.Add("$label could not be downloaded from $($Artifact.Url). Place a verified copy at '$target' manually (expected SHA-256 $($Artifact.Sha256)) and re-run -Check.")
        return
    }

    $actual = Get-Sha256 -Path $tmp
    if ($actual -ne $Artifact.Sha256) {
        Remove-Item -LiteralPath $tmp -Force
        Write-Result "$label.status" 'DOWNLOAD-BAD-HASH'
        Write-Result "$label.expected_sha256" $Artifact.Sha256
        Write-Result "$label.actual_sha256" $actual
        $failures.Add("$label downloaded from $($Artifact.Url) does not match the pinned SHA-256. Refusing to install it.")
        return
    }

    Move-Item -LiteralPath $tmp -Destination $target -Force
    Write-Result "$label.status" 'PROVISIONED'
    Write-Result "$label.path" $target
    Write-Result "$label.sha256" $actual
}

foreach ($artifact in $Artifacts) {
    if ($BuildOnly -and $artifact.Name -ne 'apktool') { continue }
    Install-Jar -Artifact $artifact
}

if ($BuildOnly -or $SkipPlatformTools) {
    Write-Result 'platform-tools.status' 'SKIPPED'
} else {
    $ptDir     = Join-Path $CacheDir 'platform-tools'
    $adbPath   = Join-Path $ptDir 'adb.exe'
    $ptPinned  = if ($PlatformToolsSha256) { $PlatformToolsSha256.ToUpperInvariant() } else { $PlatformTools.Sha256 }

    if ((Test-Path -LiteralPath $adbPath) -and -not $Force) {
        $actual = Get-Sha256 -Path $adbPath
        if ($actual -eq $PlatformTools.Files['adb.exe']) {
            Write-Result 'platform-tools.status' 'PRESENT-OK'
            Write-Result 'platform-tools.path' $ptDir
            Write-Result 'platform-tools.adb_sha256' $actual
        } else {
            Write-Result 'platform-tools.status' 'PRESENT-BAD-HASH'
            Write-Result 'platform-tools.expected_adb_sha256' $PlatformTools.Files['adb.exe']
            Write-Result 'platform-tools.actual_adb_sha256' $actual
            $failures.Add("Android platform-tools adb.exe at '$adbPath' does not match the pinned hash. Delete the folder and re-provision.")
        }
    } elseif ($Check) {
        Write-Result 'platform-tools.status' 'MISSING'
        Write-Result 'platform-tools.expected_path' $ptDir
        $failures.Add("Android platform-tools are not provisioned at '$ptDir'. Not required for the APK build; provision them only for adb install workflows.")
    } else {
        $zip = Join-Path $CacheDir $PlatformTools.FileName
        Write-Result 'platform-tools.status' 'DOWNLOADING'
        Write-Result 'platform-tools.url' $PlatformTools.Url
        try {
            Invoke-WebRequest -Uri $PlatformTools.Url -OutFile $zip -UseBasicParsing -TimeoutSec 900
            if ($ptPinned) {
                $actualZip = Get-Sha256 -Path $zip
                if ($actualZip -ne $ptPinned) {
                    Remove-Item -LiteralPath $zip -Force
                    throw "archive SHA-256 mismatch: expected $ptPinned, got $actualZip"
                }
                Write-Result 'platform-tools.archive_sha256' $actualZip
            } else {
                Write-Warning 'platform-tools archive hash is not pinned in this pass; only adb.exe will be verified after extraction.'
            }
            if (Test-Path -LiteralPath $ptDir) { Remove-Item -LiteralPath $ptDir -Recurse -Force }
            Expand-Archive -LiteralPath $zip -DestinationPath $CacheDir -Force
            # The archive extracts into a platform-tools/ folder already.
            Remove-Item -LiteralPath $zip -Force
            $actual = Get-Sha256 -Path $adbPath
            if ($actual -ne $PlatformTools.Files['adb.exe']) {
                Write-Result 'platform-tools.status' 'EXTRACT-BAD-HASH'
                Write-Result 'platform-tools.expected_adb_sha256' $PlatformTools.Files['adb.exe']
                Write-Result 'platform-tools.actual_adb_sha256' $actual
                $failures.Add("Extracted adb.exe does not match the pinned hash at '$adbPath'.")
            } else {
                Write-Result 'platform-tools.status' 'PROVISIONED'
                Write-Result 'platform-tools.path' $ptDir
                Write-Result 'platform-tools.adb_sha256' $actual
            }
        } catch {
            if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force }
            Write-Result 'platform-tools.status' 'DOWNLOAD-FAILED'
            Write-Result 'platform-tools.error' $_.Exception.Message
            $failures.Add("Android platform-tools could not be provisioned. Not required for the build; place them at '$ptDir' manually if you need adb.")
        }
    }
}

if ($failures.Count -gt 0) {
    Write-Result 'result' 'FAIL'
    foreach ($message in $failures) { Write-Result 'problem' $message }
    exit 1
}

Write-Result 'result' 'OK'
if (-not $Check) {
    Write-Output 'hint=the build chain runs offline from here; pass -ApktoolJar/-SignerJar pointing at this cache if you moved it'
}
exit 0
