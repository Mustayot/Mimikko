<#
.SYNOPSIS
    Zipaligns and signs a rebuilt APK with uber-apk-signer, using a keystore that
    is supplied from outside the repository.

.DESCRIPTION
    Signing material is treated as a credential. This script therefore:

      * accepts the keystore only through -Keystore or the environment variable
        MIMIKKO_KEYSTORE;
      * never searches the repository, the working directory, the user profile
        or any "tools/" folder for a keystore;
      * refuses to run if the resolved keystore path is inside the repository
        working tree, so an accidentally committed keystore cannot be used;
      * never writes a password to stdout, to the machine-readable summary, or
        into the process listing it echoes back.

    Passwords come from -StorePass / -KeyPass or, preferably, from
    MIMIKKO_KEYSTORE_PASS / MIMIKKO_KEYSTORE_KEYPASS. They are forwarded to the
    signer process because uber-apk-signer has no other input channel, but they
    are redacted in every message this script prints.

    Note on the resulting certificate: the archived v19 baseline was signed with
    the standard Android debug key (subject "CN=Android Debug, O=Android,
    C=US") shipped inside uber-apk-signer. That private key is not part of the
    project and must not be. A rebuild signed with any other key installs as a
    different application identity; it cannot update the baseline in place.

.PARAMETER Apk
    Unsigned APK produced by rebuild.ps1.

.PARAMETER OutDir
    Directory that receives the aligned and signed APK. Defaults to
    <repo>/tools/build/.cache/out/signed.

.PARAMETER OutFile
    Optional explicit output path for the signed APK. When supplied the produced
    file is moved to this path.

.PARAMETER Keystore
    Path to the signing keystore. Must NOT resolve inside the repository.
    Falls back to $env:MIMIKKO_KEYSTORE.

.PARAMETER Alias
    Key alias inside the keystore. Falls back to $env:MIMIKKO_KEYSTORE_ALIAS.

.PARAMETER StorePass
    Keystore password. Falls back to $env:MIMIKKO_KEYSTORE_PASS.

.PARAMETER KeyPass
    Key password. Falls back to $env:MIMIKKO_KEYSTORE_KEYPASS; defaults to the
    keystore password when that is unavailable, matching PKCS#12 behaviour.

.PARAMETER SignerJar
    Path to uber-apk-signer.jar. Defaults to the provisioned cache copy, falling
    back to <local-archive>/dependencies/tools/uber-apk-signer.jar.

.PARAMETER JavaHome
    JDK home containing bin/java.exe. Falls back to $env:JAVA_HOME.

.PARAMETER SkipVerify
    Do not run the signer's own verification pass after signing.

.OUTPUTS
    Machine-readable "key=value" lines on stdout. Exit codes: 0 signed and
    verified, 1 usage or policy refusal, 2 signer failure.

.EXAMPLE
    $env:MIMIKKO_KEYSTORE = '<keystore-path-outside-repo>'
    $env:MIMIKKO_KEYSTORE_ALIAS = 'androiddebugkey'
    $env:MIMIKKO_KEYSTORE_PASS = '...'
    pwsh -File tools/build/sign-apk.ps1 -Apk tools/build/.cache/out/v19-unsigned.apk

.EXAMPLE
    pwsh -File tools/build/sign-apk.ps1 -Apk <unsigned.apk> -Keystore <keystore-path> -Alias <alias> -StorePass *** -KeyPass ***
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Apk,

    [string]$OutDir,
    [string]$OutFile,
    [string]$Keystore,
    [string]$Alias,
    [string]$StorePass,
    [string]$KeyPass,
    [string]$SignerJar,
    [string]$JavaHome,
    [switch]$SkipVerify
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Write-Result {
    param([string]$Key, [string]$Value)
    Write-Output ('{0}={1}' -f $Key, $Value)
}

function Fail {
    param([string]$Problem, [int]$Code = 1)
    Write-Result 'result' 'FAIL'
    Write-Result 'problem' $Problem
    Write-Host ''
    Write-Host "ERROR: $Problem" -ForegroundColor Red
    exit $Code
}

function Resolve-RepoRoot {
    $here = $PSScriptRoot
    if ([string]::IsNullOrWhiteSpace($here)) { throw 'Cannot resolve $PSScriptRoot; run this script from a file.' }
    return [System.IO.Path]::GetFullPath((Join-Path $here '..\..'))
}

function Test-PathInside {
    param([string]$Child, [string]$Parent)
    $childFull = [System.IO.Path]::GetFullPath($Child).TrimEnd('\', '/')
    $parentFull = [System.IO.Path]::GetFullPath($Parent).TrimEnd('\', '/')
    if ($childFull.Equals($parentFull, [System.StringComparison]::OrdinalIgnoreCase)) { return $true }
    return $childFull.StartsWith($parentFull + [System.IO.Path]::DirectorySeparatorChar, [System.StringComparison]::OrdinalIgnoreCase)
}

function Invoke-Native {
    # See rebuild.ps1: Windows PowerShell turns native stderr into a terminating
    # NativeCommandError under $ErrorActionPreference = 'Stop'. Capture to a log
    # file, keep the exit code, replay the log without credentials.
    param(
        [Parameter(Mandatory)][string]$Executable,
        [Parameter(Mandatory)][string[]]$Arguments,
        [Parameter(Mandatory)][string]$LogPath
    )
    $previous = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        & $Executable @Arguments *> $LogPath
        $code = $LASTEXITCODE
    } finally {
        $ErrorActionPreference = $previous
    }
    return $code
}

$repoRoot = Resolve-RepoRoot
$cacheRoot = Join-Path $repoRoot 'tools/build/.cache'
Write-Result 'repo_root' $repoRoot

# --- inputs -----------------------------------------------------------------
if (-not (Test-Path -LiteralPath $Apk)) { Fail "APK not found: '$Apk'. Run rebuild.ps1 first." }
$Apk = [System.IO.Path]::GetFullPath($Apk)
Write-Result 'apk' $Apk

if ([string]::IsNullOrWhiteSpace($JavaHome)) {
    if ($env:JAVA_HOME) { $JavaHome = $env:JAVA_HOME }
}
if ([string]::IsNullOrWhiteSpace($JavaHome)) {
    Fail 'No JDK supplied. Pass -JavaHome <path> or set JAVA_HOME (JDK 17 verified).'
}
$javaExe = Join-Path $JavaHome 'bin/java.exe'
if (-not (Test-Path -LiteralPath $javaExe)) { Fail "java.exe not found under -JavaHome '$JavaHome'." }
Write-Result 'java_executable' $javaExe

if ([string]::IsNullOrWhiteSpace($SignerJar)) {
    $localArchive = if ($env:MIMIKKO_LOCAL_ARCHIVE) {
        $env:MIMIKKO_LOCAL_ARCHIVE
    } else {
        Join-Path (Split-Path -Parent $repoRoot) 'Mimikko-local'
    }
    foreach ($candidate in @(
        (Join-Path $cacheRoot 'toolchain/uber-apk-signer-1.3.0.jar'),
        (Join-Path $cacheRoot 'toolchain/uber-apk-signer.jar'),
        (Join-Path $localArchive 'dependencies/tools/uber-apk-signer.jar')
    )) {
        if (Test-Path -LiteralPath $candidate) { $SignerJar = $candidate; break }
    }
}
if ([string]::IsNullOrWhiteSpace($SignerJar) -or -not (Test-Path -LiteralPath $SignerJar)) {
    Fail 'uber-apk-signer.jar not found. Run tools/build/provision-toolchain.ps1 first, or pass -SignerJar <path>.'
}
$SignerJar = [System.IO.Path]::GetFullPath($SignerJar)
Write-Result 'signer_jar' $SignerJar

# --- keystore resolution (parameter, then environment, nothing else) --------
if ([string]::IsNullOrWhiteSpace($Keystore)) { $Keystore = $env:MIMIKKO_KEYSTORE }
if ([string]::IsNullOrWhiteSpace($Keystore)) {
    Fail ('No keystore supplied. Pass -Keystore <path> or set MIMIKKO_KEYSTORE. ' +
          'This script deliberately does not search the repository, "tools/", the user profile or the working ' +
          'directory for signing material: a keystore inside the repository is a leaked key, not a convenience.')
}
$Keystore = [System.IO.Path]::GetFullPath($Keystore)
if (Test-PathInside -Child $Keystore -Parent $repoRoot) {
    Fail ("Refusing to sign: keystore '$Keystore' resolves inside the repository '$repoRoot'. " +
          'Signing keys must never be committed or stored in the working tree. Move the keystore outside the ' +
          'repository and pass its path with -Keystore or MIMIKKO_KEYSTORE.')
}
if (-not (Test-Path -LiteralPath $Keystore)) { Fail "Keystore not found at '$Keystore'." }
Write-Result 'keystore' $Keystore

if ([string]::IsNullOrWhiteSpace($Alias)) { $Alias = $env:MIMIKKO_KEYSTORE_ALIAS }
if ([string]::IsNullOrWhiteSpace($Alias)) {
    Fail 'No key alias supplied. Pass -Alias <name> or set MIMIKKO_KEYSTORE_ALIAS.'
}
Write-Result 'keystore_alias' $Alias

if ([string]::IsNullOrWhiteSpace($StorePass)) { $StorePass = $env:MIMIKKO_KEYSTORE_PASS }
if ([string]::IsNullOrWhiteSpace($StorePass)) {
    Fail 'No keystore password. Pass -StorePass or set MIMIKKO_KEYSTORE_PASS.'
}
if ([string]::IsNullOrWhiteSpace($KeyPass)) {
    if ($env:MIMIKKO_KEYSTORE_KEYPASS) { $KeyPass = $env:MIMIKKO_KEYSTORE_KEYPASS } else { $KeyPass = $StorePass }
}
Write-Result 'credentials_source' 'parameter-or-environment'

# --- output -----------------------------------------------------------------
if ([string]::IsNullOrWhiteSpace($OutDir)) { $OutDir = Join-Path $cacheRoot 'out/signed' }
$OutDir = [System.IO.Path]::GetFullPath($OutDir)
if (-not (Test-Path -LiteralPath $OutDir)) { New-Item -ItemType Directory -Force -Path $OutDir | Out-Null }
Write-Result 'out_dir' $OutDir

# --- sign -------------------------------------------------------------------
# -o and --overwrite are mutually exclusive in uber-apk-signer 1.3.0; the
# script signs into a fresh output folder and never mutates the input APK.
$signArgs = @(
    '-jar', $SignerJar,
    '-a', $Apk,
    '--ks', $Keystore,
    '--ksAlias', $Alias,
    '--ksPass', $StorePass,
    '--ksKeyPass', $KeyPass,
    '--allowResign',
    '-o', $OutDir
)

$redactedArgs = @(
    '-jar', $SignerJar,
    '-a', $Apk,
    '--ks', $Keystore,
    '--ksAlias', $Alias,
    '--ksPass', '<redacted>',
    '--ksKeyPass', '<redacted>',
    '--allowResign',
    '-o', $OutDir
)
Write-Result 'command' ('"{0}" {1}' -f $javaExe, ($redactedArgs -join ' '))
Write-Host ('Running: "{0}" {1}' -f $javaExe, ($redactedArgs -join ' '))

$startedAt = Get-Date
$logDir = Join-Path $cacheRoot 'logs'
if (-not (Test-Path -LiteralPath $logDir)) { New-Item -ItemType Directory -Force -Path $logDir | Out-Null }
$signLogPath = Join-Path $logDir ('sign-' + $startedAt.ToString('yyyyMMdd-HHmmss') + '.log')
$signExit = Invoke-Native -Executable $javaExe -Arguments $signArgs -LogPath $signLogPath
if (Test-Path -LiteralPath $signLogPath) {
    foreach ($line in (Get-Content -LiteralPath $signLogPath)) {
        $safe = ([string]$line) -replace [regex]::Escape($StorePass), '<redacted>'
        if ($KeyPass -ne $StorePass) { $safe = $safe -replace [regex]::Escape($KeyPass), '<redacted>' }
        Write-Host $safe
    }
}
$elapsed = (Get-Date) - $startedAt
Write-Result 'sign_log' $signLogPath
Write-Result 'started_at' $startedAt.ToString('o')
Write-Result 'elapsed_seconds' ([string][math]::Round($elapsed.TotalSeconds, 1))
Write-Result 'signer_exit_code' ([string]$signExit)

if ($signExit -ne 0) {
    Write-Result 'result' 'FAIL'
    Write-Result 'problem' "uber-apk-signer exited with code $signExit."
    exit 2
}

$apkBase = [System.IO.Path]::GetFileNameWithoutExtension($Apk)
$produced = Join-Path $OutDir ($apkBase + '-aligned-signed.apk')
if (-not (Test-Path -LiteralPath $produced)) {
    $any = Get-ChildItem -LiteralPath $OutDir -Filter '*-signed.apk' -File | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($null -eq $any) {
        Write-Result 'result' 'FAIL'
        Write-Result 'problem' "Signer reported success but no signed APK was found in '$OutDir'."
        exit 2
    }
    $produced = $any.FullName
}

if (-not [string]::IsNullOrWhiteSpace($OutFile)) {
    $OutFile = [System.IO.Path]::GetFullPath($OutFile)
    $outParent = Split-Path -Parent $OutFile
    if (-not (Test-Path -LiteralPath $outParent)) { New-Item -ItemType Directory -Force -Path $outParent | Out-Null }
    Move-Item -LiteralPath $produced -Destination $OutFile -Force
    $produced = $OutFile
}
Write-Result 'signed_apk' $produced
Write-Result 'signed_size' ([string](Get-Item -LiteralPath $produced).Length)
Write-Result 'signed_sha256' ((Get-FileHash -LiteralPath $produced -Algorithm SHA256).Hash.ToLowerInvariant())

# --- signer self-verification ----------------------------------------------
if (-not $SkipVerify) {
    $verifyLogPath = Join-Path $logDir ('sign-verify-' + $startedAt.ToString('yyyyMMdd-HHmmss') + '.log')
    $verifyExit = Invoke-Native -Executable $javaExe -Arguments @('-jar', $SignerJar, '-y', '-a', $produced) -LogPath $verifyLogPath
    if (Test-Path -LiteralPath $verifyLogPath) {
        foreach ($line in (Get-Content -LiteralPath $verifyLogPath)) { Write-Host ([string]$line) }
    }
    Write-Result 'signer_verify_exit_code' ([string]$verifyExit)
    if ($verifyExit -ne 0) {
        Write-Result 'result' 'FAIL'
        Write-Result 'problem' 'The signer verified its own output as invalid.'
        exit 2
    }
}

Write-Result 'result' 'OK'
exit 0
