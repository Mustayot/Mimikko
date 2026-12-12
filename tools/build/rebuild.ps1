<#
.SYNOPSIS
    Rebuilds the frozen v19 APK from archived/decoded using apktool, with a
    portable repository-relative toolchain.

.DESCRIPTION
    Runs "apktool b" against archived/decoded and writes an unsigned,
    unaligned APK. Signing is a separate step (sign-apk.ps1) so that the
    rebuild never needs credentials and the rebuilt payload can be compared
    with the baseline before any signature is applied.

    The script is defensive on purpose. Every input that a rebuild needs is
    either in this repository or supplied from the local archive or the
    toolchain cache:

        apktool.jar          -> provision-toolchain.ps1 cache
        framework/1.apk      -> dependencies/framework/1.apk (tracked), else
                                <LocalArchive>/dependencies/framework/1.apk
        assets/servants/<bundle>.zip
                             -> archived/decoded/assets/servants/ (tracked), else
                                <LocalArchive>/assets/servants/<bundle>.zip
        lib/ (10 .so files)  -> archived/decoded/lib/ (tracked), else
                                <LocalArchive>/dependencies/lib/

    The character bundle is a first-party asset and the native libraries are
    third-party binary blobs. Both are tracked since the repository became the
    primary working copy (docs/decisions/0009), and both can still be staged from
    the local archive for an older checkout. Building without them produces an
    APK that is NOT byte-equivalent to the baseline (the bundle is 47.4 MB of one
    payload entry, the libraries are ten payload entries), so the script refuses
    to build unless both are present in the decoded tree. -StageAssets copies
    them in from the local archive when they are absent.

.PARAMETER ApktoolJar
    Path to apktool.jar. Defaults to the provisioned cache copy, falling back
    to <LocalArchive>/dependencies/tools/apktool.jar.

.PARAMETER JavaHome
    JDK home directory containing bin/java.exe. Resolution order: this
    parameter, then $env:JAVA_HOME, then an error.

.PARAMETER OutFile
    Output APK path. Defaults to <repo>/tools/build/.cache/out/v19-unsigned.apk.
    The parent directory is created if needed.

.PARAMETER FrameworkDir
    apktool framework directory containing 1.apk. Defaults to
    <repo>/tools/build/.cache/framework, which is staged automatically from the
    local archive.

.PARAMETER DecodedDir
    apktool project root. Defaults to <repo>/archived/decoded.

.PARAMETER LocalArchive
    Local, non-versioned archive root that supplies excluded inputs. Resolution
    order: this parameter, then $env:MIMIKKO_LOCAL_ARCHIVE, then a sibling
    directory of the repository named Mimikko-local.

.PARAMETER StageAssets
    Copy the excluded character bundle from the local archive into
    archived/decoded/assets/servants/ before building. Without this switch a
    missing bundle is a hard error.

.PARAMETER NoForceAll
    Do not pass --force-all to apktool. Only useful for timing experiments;
    without --force-all apktool reuses stale dex outputs and can silently
    produce an APK that does not reflect the smali tree.

.PARAMETER KeepIntermediates
    Keep the build/ directory that apktool 2.9.x writes inside the project root.
    By default it is removed again after the build, because the project root is
    a frozen artefact: a clean run must not leave 2,340 cache files inside it.
    Only a build/ directory created by this run is ever removed; a pre-existing
    one is left untouched.

.OUTPUTS
    Machine-readable "key=value" lines on stdout. Exit codes: 0 build success,
    1 missing input or usage error, 2 apktool failure.

.EXAMPLE
    pwsh -File tools/build/rebuild.ps1 -StageAssets

.EXAMPLE
    pwsh -File tools/build/rebuild.ps1 -JavaHome '<jdk-home>' -OutFile '<out-dir>/v19-unsigned.apk'
#>
[CmdletBinding()]
param(
    [string]$ApktoolJar,
    [string]$JavaHome,
    [string]$OutFile,
    [string]$FrameworkDir,
    [string]$DecodedDir,
    [string]$LocalArchive,
    [switch]$StageAssets,
    [switch]$NoForceAll,
    [switch]$KeepIntermediates
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Character bundle excluded from version control. Name is part of the frozen
# v19 payload and must not be renamed.
$CharacterBundleName = 'acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip'
$CharacterBundleSize = 49705224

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

function Remove-IntermediateDir {
    if ($KeepIntermediates) {
        Write-Result 'intermediate_dir' 'KEPT-BY-REQUEST'
        return
    }
    if ($null -eq $script:intermediateDir) { return }
    if ($script:intermediatePreexisting) {
        Write-Result 'intermediate_dir' 'KEPT-PREEXISTING'
        return
    }
    if (Test-Path -LiteralPath $script:intermediateDir) {
        Remove-Item -LiteralPath $script:intermediateDir -Recurse -Force
        Write-Result 'intermediate_dir' 'REMOVED-AFTER-BUILD'
    } else {
        Write-Result 'intermediate_dir' 'NONE-CREATED'
    }
}

function Resolve-RepoRoot {
    $here = $PSScriptRoot
    if ([string]::IsNullOrWhiteSpace($here)) { throw 'Cannot resolve $PSScriptRoot; run this script from a file.' }
    return [System.IO.Path]::GetFullPath((Join-Path $here '..\..'))
}

function Invoke-Native {
    # Windows PowerShell treats any stderr line from a native tool as a
    # terminating NativeCommandError once $ErrorActionPreference is Stop, which
    # would abort the script on apktool's ordinary progress output. Redirect
    # every stream to a log file, capture the exit code, then replay the log.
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

# --- local archive resolution ----------------------------------------------
if ([string]::IsNullOrWhiteSpace($LocalArchive)) {
    if ($env:MIMIKKO_LOCAL_ARCHIVE) {
        $LocalArchive = $env:MIMIKKO_LOCAL_ARCHIVE
    } else {
        $LocalArchive = Join-Path (Split-Path -Parent $repoRoot) 'Mimikko-local'
    }
}
$LocalArchive = [System.IO.Path]::GetFullPath($LocalArchive)

Write-Result 'repo_root' $repoRoot
Write-Result 'local_archive' $LocalArchive

# --- java -------------------------------------------------------------------
if ([string]::IsNullOrWhiteSpace($JavaHome)) {
    if ($env:JAVA_HOME) { $JavaHome = $env:JAVA_HOME }
}
if ([string]::IsNullOrWhiteSpace($JavaHome)) {
    Fail 'No JDK supplied. Pass -JavaHome <path> or set JAVA_HOME. The build needs JDK 17 (Temurin 17 verified); set the environment variable so the path is not baked into the repository.'
}
$javaExe = Join-Path $JavaHome 'bin/java.exe'
if (-not (Test-Path -LiteralPath $javaExe)) {
    Fail "java.exe not found under -JavaHome '$JavaHome' (expected '$javaExe')."
}
$logDir = Join-Path $cacheRoot 'logs'
if (-not (Test-Path -LiteralPath $logDir)) { New-Item -ItemType Directory -Force -Path $logDir | Out-Null }
$javaVersionLog = Join-Path $logDir 'java-version.txt'
Invoke-Native -Executable $javaExe -Arguments @('-version') -LogPath $javaVersionLog | Out-Null
$javaVersion = (Get-Content -LiteralPath $javaVersionLog -ErrorAction SilentlyContinue |
    Where-Object { $_ -match 'java version|openjdk version' } |
    Select-Object -First 1)
if ([string]::IsNullOrWhiteSpace($javaVersion)) {
    $javaVersion = (Get-Content -LiteralPath $javaVersionLog -ErrorAction SilentlyContinue | Select-Object -First 1)
}
# Windows PowerShell prefixes native stderr with the executable name.
$javaVersion = ([string]$javaVersion) -replace '^[^:]*java\.exe\s*:\s*', ''
Write-Result 'java_executable' $javaExe
Write-Result 'java_version' $javaVersion.Trim()

# --- apktool ----------------------------------------------------------------
if ([string]::IsNullOrWhiteSpace($ApktoolJar)) {
    $candidates = @(
        (Join-Path $cacheRoot 'toolchain/apktool-2.9.3.jar'),
        (Join-Path $cacheRoot 'toolchain/apktool.jar'),
        (Join-Path $LocalArchive 'dependencies/tools/apktool.jar')
    )
    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate) { $ApktoolJar = $candidate; break }
    }
}
if ([string]::IsNullOrWhiteSpace($ApktoolJar) -or -not (Test-Path -LiteralPath $ApktoolJar)) {
    Fail "apktool.jar not found. Run tools/build/provision-toolchain.ps1 first, or pass -ApktoolJar <path>."
}
$ApktoolJar = [System.IO.Path]::GetFullPath($ApktoolJar)
Write-Result 'apktool_jar' $ApktoolJar

# --- decoded tree -----------------------------------------------------------
if ([string]::IsNullOrWhiteSpace($DecodedDir)) { $DecodedDir = Join-Path $repoRoot 'archived/decoded' }
if (-not (Test-Path -LiteralPath $DecodedDir)) {
    Fail "apktool project root not found at '$DecodedDir'."
}
$DecodedDir = [System.IO.Path]::GetFullPath($DecodedDir)
foreach ($required in @('AndroidManifest.xml', 'apktool.yml', 'smali', 'res')) {
    $requiredPath = Join-Path $DecodedDir $required
    if (-not (Test-Path -LiteralPath $requiredPath)) {
        Fail "'$DecodedDir' is not a usable apktool project: missing '$required'."
    }
}
Write-Result 'decoded_dir' $DecodedDir

# --- native libraries (third-party binaries, excluded from version control) --
$libDirInTree = Join-Path $DecodedDir 'lib'
$libDirInArchive = Join-Path $LocalArchive 'dependencies/lib'

if (-not (Test-Path -LiteralPath $libDirInTree)) {
    if ($StageAssets -and (Test-Path -LiteralPath $libDirInArchive)) {
        Copy-Item -LiteralPath $libDirInArchive -Destination $libDirInTree -Recurse -Force
        Write-Result 'native_libs' 'STAGED-FROM-LOCAL-ARCHIVE'
    } else {
        Fail ("Native library directory is missing: '$libDirInTree'. The ten third-party .so files are tracked in " +
              "this repository and can also be supplied from '$libDirInArchive'. Re-run with -StageAssets. " +
              "Building without them yields an APK that is missing ten payload entries and is not equivalent " +
              "to the reference baseline, so the build is refused.")
    }
} else {
    Write-Result 'native_libs' 'PRESENT-IN-TREE'
}
$libCount = @(Get-ChildItem -LiteralPath $libDirInTree -Recurse -File -Filter '*.so').Count
if ($libCount -ne 10) {
    Fail "Expected 10 native libraries under '$libDirInTree', found $libCount. The payload would differ from the baseline; refusing to build."
}
Write-Result 'native_lib_count' ([string]$libCount)

# --- excluded character bundle ---------------------------------------------
$bundleInTree = Join-Path $DecodedDir "assets/servants/$CharacterBundleName"
$bundleInArchive = Join-Path $LocalArchive "assets/servants/$CharacterBundleName"

if (-not (Test-Path -LiteralPath $bundleInTree)) {
    if ($StageAssets -and (Test-Path -LiteralPath $bundleInArchive)) {
        $parent = Split-Path -Parent $bundleInTree
        if (-not (Test-Path -LiteralPath $parent)) { New-Item -ItemType Directory -Force -Path $parent | Out-Null }
        Copy-Item -LiteralPath $bundleInArchive -Destination $bundleInTree -Force
        Write-Result 'character_bundle' 'STAGED-FROM-LOCAL-ARCHIVE'
    } else {
        Fail ("Required first-party asset is missing: '$bundleInTree'. It is tracked in this repository and can " +
              "also be supplied from the local archive at '$bundleInArchive'. " +
              "Re-run with -StageAssets, or copy it into place manually. Building without it yields an APK that is not " +
              "equivalent to the reference baseline, so the build is refused.")
    }
} else {
    Write-Result 'character_bundle' 'PRESENT-IN-TREE'
}
$bundleSize = (Get-Item -LiteralPath $bundleInTree).Length
if ($bundleSize -ne $CharacterBundleSize) {
    Fail "Character bundle '$bundleInTree' is $bundleSize bytes, expected $CharacterBundleSize. The payload would differ from the baseline; refusing to build."
}
Write-Result 'character_bundle_size' ([string]$bundleSize)

# --- framework --------------------------------------------------------------
if ([string]::IsNullOrWhiteSpace($FrameworkDir)) { $FrameworkDir = Join-Path $cacheRoot 'framework' }
$FrameworkDir = [System.IO.Path]::GetFullPath($FrameworkDir)
$frameworkApk = Join-Path $FrameworkDir '1.apk'
if (-not (Test-Path -LiteralPath $frameworkApk)) {
    $seedCandidates = @(
        (Join-Path $repoRoot 'dependencies/framework/1.apk'),
        (Join-Path $LocalArchive 'dependencies/framework/1.apk')
    )
    $seed = $null
    foreach ($candidate in $seedCandidates) {
        if (Test-Path -LiteralPath $candidate) { $seed = $candidate; break }
    }
    if ($null -eq $seed) {
        Fail ("apktool framework 1.apk not found. Expected it at '$frameworkApk' or seeded from " +
              "'$repoRoot/dependencies/framework/1.apk' or '$LocalArchive/dependencies/framework/1.apk'. " +
              "The framework file is a regenerable apktool cache " +
              "extracted from the target ROM; pass -FrameworkDir <dir> if you keep it elsewhere.")
    }
    if (-not (Test-Path -LiteralPath $FrameworkDir)) { New-Item -ItemType Directory -Force -Path $FrameworkDir | Out-Null }
    Copy-Item -LiteralPath $seed -Destination $frameworkApk -Force
    Write-Result 'framework_seeded_from' $seed
}
Write-Result 'framework_dir' $FrameworkDir

# --- output -----------------------------------------------------------------
if ([string]::IsNullOrWhiteSpace($OutFile)) { $OutFile = Join-Path $cacheRoot 'out/v19-unsigned.apk' }
$OutFile = [System.IO.Path]::GetFullPath($OutFile)
$outParent = Split-Path -Parent $OutFile
if (-not (Test-Path -LiteralPath $outParent)) { New-Item -ItemType Directory -Force -Path $outParent | Out-Null }
if (Test-Path -LiteralPath $OutFile) { Remove-Item -LiteralPath $OutFile -Force }
Write-Result 'out_file' $OutFile

# --- build ------------------------------------------------------------------
$apktoolArgs = @('-jar', $ApktoolJar, 'b')
if (-not $NoForceAll) { $apktoolArgs += '--force-all' }
$apktoolArgs += @($DecodedDir, '-p', $FrameworkDir, '-o', $OutFile)

# apktool 2.9.x writes its intermediates into <project>/build. The project tree
# is a frozen artefact, so record whether that directory already existed and
# remove it afterwards when this run created it.
$intermediateDir = Join-Path $DecodedDir 'build'
$intermediatePreexisting = Test-Path -LiteralPath $intermediateDir
Write-Result 'intermediate_dir_preexisting' ([string]$intermediatePreexisting)

Write-Result 'command' ('"{0}" {1}' -f $javaExe, ($apktoolArgs -join ' '))
Write-Host ('Running: "{0}" {1}' -f $javaExe, ($apktoolArgs -join ' '))

$startedAt = Get-Date
$apktoolLog = Join-Path $logDir ('apktool-' + $startedAt.ToString('yyyyMMdd-HHmmss') + '.log')
$exitCode = Invoke-Native -Executable $javaExe -Arguments $apktoolArgs -LogPath $apktoolLog
$elapsed = (Get-Date) - $startedAt
if (Test-Path -LiteralPath $apktoolLog) { Get-Content -LiteralPath $apktoolLog | ForEach-Object { Write-Host $_ } }

Write-Result 'build_log' $apktoolLog
Write-Result 'started_at' $startedAt.ToString('o')
Write-Result 'elapsed_seconds' ([string][math]::Round($elapsed.TotalSeconds, 1))
Write-Result 'apktool_exit_code' ([string]$exitCode)

if ($exitCode -ne 0) {
    Remove-IntermediateDir
    Write-Result 'result' 'FAIL'
    Write-Result 'problem' "apktool exited with code $exitCode."
    exit 2
}
Remove-IntermediateDir
if (-not (Test-Path -LiteralPath $OutFile)) {
    Write-Result 'result' 'FAIL'
    Write-Result 'problem' 'apktool reported success but produced no output APK.'
    exit 2
}

$outSize = (Get-Item -LiteralPath $OutFile).Length
$stream = [System.IO.File]::OpenRead($OutFile)
$hasher = [System.Security.Cryptography.SHA256]::Create()
try {
    $outHash = [BitConverter]::ToString($hasher.ComputeHash($stream)).Replace('-', '').ToLowerInvariant()
} finally {
    $hasher.Dispose()
    $stream.Dispose()
}
Write-Result 'out_size' ([string]$outSize)
Write-Result 'out_sha256' $outHash
Write-Result 'result' 'OK'
Write-Output 'hint=next step is sign-apk.ps1 with a keystore supplied outside the repository'
exit 0
