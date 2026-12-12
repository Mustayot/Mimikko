<#
.SYNOPSIS
    Structural invariant checks for archived/decoded, the frozen v19 apktool
    project.

.DESCRIPTION
    These checks are cheap, offline and deterministic. They exist to detect
    accidental damage to the archived implementation: a deleted resource, a
    truncated smali tree, a rewritten manifest, an ABI directory that crept in,
    or build residue left inside the project root.

    Every number asserted here was measured on the archived tree and is
    recorded in archived/README.md. If a check fails, it means the frozen tree
    changed, not that the numbers are wrong: investigate before editing them.

    Checks that depend on material excluded from version control are skipped
    explicitly rather than failed, and report SKIP with the reason.

.PARAMETER RepoRoot
    Repository root. Defaults to two levels above this script (tests/build).

.PARAMETER Quiet
    Print only failures and the summary.

.OUTPUTS
    One "check=... result=PASS|FAIL|SKIP" line per assertion, then a summary.
    Exit codes: 0 all checks passed or skipped, 1 at least one failure.

.EXAMPLE
    pwsh -File tests/build/Test-ArchivedDecoded.ps1

.EXAMPLE
    pwsh -File tests/build/Test-ArchivedDecoded.ps1 -Quiet
#>
[CmdletBinding()]
param(
    [string]$RepoRoot,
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

function Test-EqualInt {
    param([string]$Name, [int]$Actual, [int]$Expected)
    Write-Check -Name $Name -Ok ($Actual -eq $Expected) -Detail ("actual={0} expected={1}" -f $Actual, $Expected)
}

function Get-ChildFileCount {
    param([string]$Path)
    return @(Get-ChildItem -LiteralPath $Path -Recurse -File -Force -ErrorAction SilentlyContinue).Count
}

function Get-YamlScalar {
    # apktool.yml is a flat, machine-written file; a line-oriented read is
    # sufficient and avoids a YAML dependency.
    param([string[]]$Lines, [string]$Key)
    foreach ($line in $Lines) {
        if ($line -match ('^\s*' + [regex]::Escape($Key) + '\s*:\s*(.+?)\s*$')) {
            return $Matches[1]
        }
    }
    return $null
}

# --- locate the tree --------------------------------------------------------
$here = $PSScriptRoot
if ([string]::IsNullOrWhiteSpace($here)) { throw 'Cannot resolve $PSScriptRoot; run this script from a file.' }
if ([string]::IsNullOrWhiteSpace($RepoRoot)) {
    $RepoRoot = [System.IO.Path]::GetFullPath((Join-Path $here '..\..'))
} else {
    $RepoRoot = [System.IO.Path]::GetFullPath($RepoRoot)
}
$decoded = Join-Path $RepoRoot 'archived/decoded'
if (-not (Test-Path -LiteralPath $decoded)) {
    Write-Output "check=archived_decoded_present result=FAIL detail=missing=$decoded"
    Write-Output 'result=FAIL failures=1'
    exit 1
}

Write-Output "repo_root=$RepoRoot"
Write-Output "decoded_dir=$decoded"

# --- required layout --------------------------------------------------------
foreach ($name in @('AndroidManifest.xml', 'apktool.yml')) {
    $path = Join-Path $decoded $name
    Write-Check -Name ("required_file_" + ($name -replace '\.', '_')) -Ok (Test-Path -LiteralPath $path) -Detail $path
}
foreach ($name in @('smali', 'smali_classes2', 'smali_classes3', 'smali_classes4', 'res', 'assets', 'META-INF', 'original', 'unknown', 'kotlin')) {
    $path = Join-Path $decoded $name
    Write-Check -Name ("required_dir_" + $name) -Ok (Test-Path -LiteralPath $path -PathType Container) -Detail $path
}

# --- smali scale ------------------------------------------------------------
$expectedSmali = [ordered]@{ smali = 6650; smali_classes2 = 6078; smali_classes3 = 3431; smali_classes4 = 1 }
$smaliTotal = 0
foreach ($dexDir in $expectedSmali.Keys) {
    $path = Join-Path $decoded $dexDir
    if (-not (Test-Path -LiteralPath $path)) { continue }
    $count = Get-ChildFileCount -Path $path
    $smaliTotal += $count
    Test-EqualInt -Name ("smali_count_" + $dexDir) -Actual $count -Expected $expectedSmali[$dexDir]
}
Test-EqualInt -Name 'smali_count_total' -Actual $smaliTotal -Expected 16160

# --- resources --------------------------------------------------------------
$resPath = Join-Path $decoded 'res'
if (Test-Path -LiteralPath $resPath) {
    Test-EqualInt -Name 'res_file_count' -Actual (Get-ChildFileCount -Path $resPath) -Expected 2353
    Test-EqualInt -Name 'res_dir_count' -Actual @(Get-ChildItem -LiteralPath $resPath -Directory -Force).Count -Expected 74
    Write-Output "info=resources_arsc_present $(Test-Path -LiteralPath (Join-Path $resPath 'resources.arsc'))"
}

# --- assets (one file is excluded from version control) ---------------------
$assetsPath = Join-Path $decoded 'assets'
$bundleName = 'acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip'
$bundlePath = Join-Path $assetsPath "servants/$bundleName"
$bundlePresent = Test-Path -LiteralPath $bundlePath
if (Test-Path -LiteralPath $assetsPath) {
    $assetCount = Get-ChildFileCount -Path $assetsPath
    if ($bundlePresent) {
        Test-EqualInt -Name 'assets_file_count' -Actual $assetCount -Expected 49
        $bundleSize = (Get-Item -LiteralPath $bundlePath).Length
        Test-EqualInt -Name 'character_bundle_size' -Actual ([int]$bundleSize) -Expected 49705224
    } else {
        Test-EqualInt -Name 'assets_file_count' -Actual $assetCount -Expected 48
        Write-Skip -Name 'character_bundle_size' -Reason 'first-party character bundle is excluded from version control; build refuses without it (see tools/build/rebuild.ps1)'
    }
    foreach ($required in @('pinyin_dict.txt', 'china_cities.db', 'note_edit/app.js', 'note_todo_edit/app.js', 'servants/servant_model.physics.json', 'servants/servant_model.hitarea.json')) {
        $path = Join-Path $assetsPath $required
        Write-Check -Name ("asset_" + ($required -replace '[\/\.]', '_')) -Ok (Test-Path -LiteralPath $path) -Detail $path
    }
    $lottieCount = @(Get-ChildItem -LiteralPath (Join-Path $assetsPath 'lottie') -Recurse -File -Filter *.json -ErrorAction SilentlyContinue).Count
    Test-EqualInt -Name 'lottie_json_count' -Actual $lottieCount -Expected 23
}

# --- native libraries and ABI gap ------------------------------------------
$libPath = Join-Path $decoded 'lib'
if (Test-Path -LiteralPath $libPath) {
    $abiDirs = @(Get-ChildItem -LiteralPath $libPath -Directory -Force | ForEach-Object { $_.Name } | Sort-Object)
    Write-Check -Name 'abi_directory_set' -Ok (($abiDirs -join ',') -eq 'armeabi-v7a,x86') -Detail ("actual=" + ($abiDirs -join ','))
    Write-Check -Name 'abi_no_arm64' -Ok (-not ($abiDirs -contains 'arm64-v8a')) -Detail 'no 64-bit ABI directory present; this is the documented constraint, not a defect'
    $soFiles = @(Get-ChildItem -LiteralPath $libPath -Recurse -File -Filter *.so -Force)
    Test-EqualInt -Name 'so_file_count' -Actual $soFiles.Count -Expected 10
    $expectedNames = @('libBugly.so', 'libRSSupport.so', 'libpingpp.so', 'librsjni.so', 'libweibosdkcore.so')
    $actualNames = @($soFiles | ForEach-Object { $_.Name } | Sort-Object -Unique)
    $setMatches = ((($actualNames | Sort-Object) -join ',') -eq ((($expectedNames | Sort-Object)) -join ','))
    Write-Check -Name 'so_name_set' -Ok $setMatches -Detail ("actual=" + ($actualNames -join ',') + " expected=" + (($expectedNames | Sort-Object) -join ','))
    foreach ($so in $soFiles) {
        $bytes = [System.IO.File]::ReadAllBytes($so.FullName)
        $isElf = ($bytes[0] -eq 0x7F) -and ($bytes[1] -eq 0x45) -and ($bytes[2] -eq 0x4C) -and ($bytes[3] -eq 0x46)
        $is32Bit = $bytes[4] -eq 1
        $machine = [BitConverter]::ToUInt16($bytes, 18)
        $expectedMachine = if ($so.Directory.Name -eq 'x86') { 3 } else { 40 }
        $relative = $so.FullName.Substring($libPath.Length).TrimStart('\')
        Write-Check -Name ("so_elf32_" + ($relative -replace '[\/\.]', '_')) -Ok ($isElf -and $is32Bit -and ($machine -eq $expectedMachine)) -Detail ("elf={0} elf32={1} machine={2} expected_machine={3}" -f $isElf, $is32Bit, $machine, $expectedMachine)
    }
}

# --- META-INF / original / unknown / kotlin --------------------------------
$metaInfServices = Join-Path $decoded 'META-INF/services'
if (Test-Path -LiteralPath $metaInfServices) {
    Test-EqualInt -Name 'meta_inf_services_count' -Actual (Get-ChildFileCount -Path $metaInfServices) -Expected 15
}
$originalPath = Join-Path $decoded 'original'
if (Test-Path -LiteralPath $originalPath) {
    foreach ($required in @('AndroidManifest.xml', 'META-INF/CERT.RSA', 'META-INF/CERT.SF', 'META-INF/MANIFEST.MF')) {
        $path = Join-Path $originalPath $required
        Write-Check -Name ("original_" + ($required -replace '[\/\.]', '_')) -Ok (Test-Path -LiteralPath $path) -Detail $path
    }
}
$unknownPath = Join-Path $decoded 'unknown'
if (Test-Path -LiteralPath $unknownPath) {
    Test-EqualInt -Name 'unknown_file_count' -Actual (Get-ChildFileCount -Path $unknownPath) -Expected 2
}
$kotlinPath = Join-Path $decoded 'kotlin'
if (Test-Path -LiteralPath $kotlinPath) {
    Test-EqualInt -Name 'kotlin_builtins_count' -Actual (Get-ChildFileCount -Path $kotlinPath) -Expected 6
}

# --- apktool.yml ------------------------------------------------------------
$apktoolYml = Join-Path $decoded 'apktool.yml'
if (Test-Path -LiteralPath $apktoolYml) {
    $yml = Get-Content -LiteralPath $apktoolYml
    $expectations = [ordered]@{
        'version'            = '2.9.3'
        'apkFileName'        = 'app.apk'
        'isFrameworkApk'     = 'false'
        'minSdkVersion'      = '19'
        'targetSdkVersion'   = '28'
        'forcedPackageId'    = '127'
        'versionCode'        = '114514'
        'versionName'        = '4.0.1'
        'resourcesAreCompressed' = 'false'
        'sparseResources'    = 'false'
    }
    foreach ($key in $expectations.Keys) {
        $actual = Get-YamlScalar -Lines $yml -Key $key
        Write-Check -Name ("apktool_yml_" + $key) -Ok ($actual -eq $expectations[$key]) -Detail ("actual={0} expected={1}" -f $actual, $expectations[$key])
    }
}

# --- AndroidManifest.xml ----------------------------------------------------
$manifestPath = Join-Path $decoded 'AndroidManifest.xml'
if (Test-Path -LiteralPath $manifestPath) {
    $manifest = Get-Content -LiteralPath $manifestPath -Raw
    Write-Check -Name 'manifest_package' -Ok ($manifest -match 'package="com\.mimikko\.mimikkoui"') -Detail 'package=com.mimikko.mikkoui'
    Write-Check -Name 'manifest_compile_sdk_28' -Ok ($manifest -match 'android:compileSdkVersion="28"') -Detail 'compileSdkVersion=28'
    Write-Check -Name 'manifest_platform_build_version' -Ok (($manifest -match 'platformBuildVersionCode="8894"') -and ($manifest -match 'platformBuildVersionName="2\.7\.6"')) -Detail 'platformBuildVersion 8894 / 2.7.6 (inherited from the upstream 2.7.6 build)'
    $usesPermissionCount = ([regex]::Matches($manifest, '<uses-permission\b')).Count
    Test-EqualInt -Name 'manifest_uses_permission_count' -Actual $usesPermissionCount -Expected 36
    $declaredPermissionCount = ([regex]::Matches($manifest, '<permission\b')).Count
    Test-EqualInt -Name 'manifest_permission_declaration_count' -Actual $declaredPermissionCount -Expected 6
    $internet = $manifest -match '<uses-permission android:name="android\.permission\.INTERNET"'
    Write-Check -Name 'manifest_internet_permission' -Ok $internet -Detail 'android.permission.INTERNET is granted in the v19 baseline'
    Write-Check -Name 'manifest_uses_sdk_relocated' -Ok (-not ($manifest -match '<uses-sdk')) -Detail 'apktool.yml carries sdkInfo; AndroidManifest.xml has no <uses-sdk>'
}

# --- hygiene ----------------------------------------------------------------
$allFiles = @(Get-ChildItem -LiteralPath $decoded -Recurse -File -Force)
$zeroByte = @($allFiles | Where-Object { $_.Length -eq 0 })
Test-EqualInt -Name 'hygiene_zero_byte_files' -Actual $zeroByte.Count -Expected 0
$junkPattern = '\.(orig|bak|rej|tmp|swp|pyc)$|~$|^\.DS_Store$|^Thumbs\.db$|^desktop\.ini$'
$junk = @($allFiles | Where-Object { $_.Name -match $junkPattern })
Test-EqualInt -Name 'hygiene_editor_and_os_junk' -Actual $junk.Count -Expected 0
$buildResidue = @($allFiles | Where-Object { $_.FullName -match '[\\/]build[\\/]' })
Test-EqualInt -Name 'hygiene_apktool_build_residue' -Actual $buildResidue.Count -Expected 0
$archives = @($allFiles | Where-Object { $_.Extension -in @('.apk', '.jar', '.dex', '.idsig') })
Test-EqualInt -Name 'hygiene_build_artifacts' -Actual $archives.Count -Expected 0
$vcsDirs = @(Get-ChildItem -LiteralPath $decoded -Recurse -Directory -Force | Where-Object { $_.Name -in @('.git', '.gradle', 'node_modules', '__pycache__') })
Test-EqualInt -Name 'hygiene_vcs_and_tool_dirs' -Actual $vcsDirs.Count -Expected 0

# lib/ (10 .so) and the character bundle (1 .zip) are excluded from version
# control and staged in on demand, so the expected total depends on what is
# currently present. 18,663 is the complete tree; 18,652 is the tracked tree
# with neither optional input staged in.
$libPresent = Test-Path -LiteralPath (Join-Path $decoded 'lib')
$expectedTotal = 18652
if ($libPresent) { $expectedTotal += 10 }
if ($bundlePresent) { $expectedTotal += 1 }
Test-EqualInt -Name 'total_file_count' -Actual $allFiles.Count -Expected $expectedTotal

# --- summary ----------------------------------------------------------------
Write-Output ("passed={0} skipped={1} failed={2}" -f $script:PassCount, $script:SkipCount, $script:Failures.Count)
if ($script:Failures.Count -gt 0) {
    Write-Output 'result=FAIL'
    foreach ($failure in $script:Failures) { Write-Output "failure=$failure" }
    exit 1
}
Write-Output 'result=PASS'
exit 0
