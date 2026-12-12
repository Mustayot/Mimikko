<#
.SYNOPSIS
    Builds a maven-layout mirror of specific modules out of a Gradle cache, so an offline
    build can resolve modules whose metadata the cache will not serve to this build.

.DESCRIPTION
    Gradle's `--offline` mode only reuses a cached module when the module was cached for a
    repository this build declares with the same identity. A module can therefore be present
    in `modules-2/files-2.1` and still be reported as "no cached version ... available for
    offline mode".

    This script copies the files of named modules out of such a cache into a plain
    maven-layout directory that a build can declare as `maven { url = uri(<dir>) }`. No
    network access, no metadata surgery: it copies files that are already on disk.

    The coordinate list is a parameter so a caller can extend it when resolution reports a
    further missing module.

.PARAMETER CacheRoot
    The Gradle cache `modules-2/files-2.1` directory to read from.

.PARAMETER OutDir
    The maven-layout directory to write. Created if absent.

.PARAMETER Coordinates
    Comma-separated `group:artifact:version` triples. One string rather than an array
    because `powershell -File` joins array arguments into a single string.

.OUTPUTS
    key=value lines: `modules=` and one `copied[<coordinate>]=<n>` per input.
    Exit codes: 0 all modules copied, 2 bad input, 1 a module was not found in the cache.

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File scripts\maven-local-mirror.ps1 `
        -CacheRoot <gradle-home>\caches\modules-2\files-2.1 `
        -OutDir <out-dir> `
        -Coordinates 'org.jetbrains.kotlin:kotlin-gradle-plugin:2.2.10,org.jetbrains.kotlin:kotlin-reflect:2.2.10'
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$CacheRoot,
    [Parameter(Mandatory = $true)][string]$OutDir,
    [Parameter(Mandatory = $true)][string]$Coordinates
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not (Test-Path $CacheRoot)) {
    Write-Error "error: cache root not found: $CacheRoot"
    exit 2
}
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$Coordinate = @($Coordinates.Split(',') | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' })

$missing = 0
foreach ($coord in $Coordinate) {
    $parts = $coord.Split(':')
    if ($parts.Count -ne 3) {
        Write-Error "error: coordinate must be group:artifact:version, got '$coord'"
        exit 2
    }
    $group, $artifact, $version = $parts
    # A Gradle cache keeps the group as a single dotted directory name; a maven-layout
    # repository splits it into directories. The two are not the same shape.
    $source = Join-Path $CacheRoot ($group + "\" + $artifact + "\" + $version)
    if (-not (Test-Path $source)) {
        Write-Output "copied[$coord]=0"
        $missing++
        continue
    }
    $target = Join-Path $OutDir ((($group -replace '\.', '\')) + "\" + $artifact + "\" + $version)
    New-Item -ItemType Directory -Force -Path $target | Out-Null
    $files = @(Get-ChildItem $source -Recurse -File | Where-Object { $_.Name -like "$artifact-$version*" })
    foreach ($f in $files) {
        Copy-Item $f.FullName (Join-Path $target $f.Name) -Force
    }
    # Some Kotlin modules only publish a Gradle-version-qualified jar (…-gradle813.jar). A
    # buildscript classpath consumer without the plugin-api-version attribute asks for the
    # unqualified name, so the qualified jar is aliased to it. Same bytes, one extra name.
    $plain = Join-Path $target "$artifact-$version.jar"
    if (-not (Test-Path $plain)) {
        $variant = $files | Where-Object { $_.Name -match "^$([regex]::Escape($artifact))-$([regex]::Escape($version))-gradle\d+\.jar$" } | Select-Object -First 1
        if ($variant) {
            Copy-Item $variant.FullName $plain -Force
            $files += Get-Item $plain
        }
    }
    Write-Output "copied[$coord]=$($files.Count)"
}

Write-Output "modules=$($Coordinate.Count)"
Write-Output "out=$OutDir"
if ($missing -gt 0) {
    Write-Error "error: $missing of $($Coordinate.Count) modules were absent from the cache; name them explicitly or drop them"
    exit 1
}
exit 0
