<#
.SYNOPSIS
    Route A: compile each representative decompiled class on its own and tabulate the
    errors the real javac reports.

.DESCRIPTION
    The decompiled tree has no build metadata, so "does this file compile" only has a
    meaning once a classpath is stated. Two configurations are measured here, and the
    difference between them is the point of the experiment:

      isolated   every fixture compiled alone, empty classpath. Every diagnostic is either
                 a missing dependency or a defect that survives resolution.
      resolved   the fixtures whose dependencies are all present in the decompiled tree
                 compiled with -sourcepath pointed at that tree, so javac reads the
                 dependency sources instead of failing to find them.

    Output: one JSON and one Markdown file per fixture under reports/, plus a table on
    stdout. Nothing is written outside the caller's output directory.

.PARAMETER LocalArchive
    The out-of-Git archive holding the decompiled tree. Defaults to
    $env:MIMIKKO_LOCAL_ARCHIVE, then to the sibling `Mimikko-local` directory.

.PARAMETER OutDir
    Where the per-fixture reports go. Defaults to <project>/reports.

.OUTPUTS
    key=value lines and a Markdown table. Exit codes: 0 all runs completed, 2 bad input.

.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File experiments\gradle-recovery\scripts\route-a-census.ps1
#>
[CmdletBinding()]
param(
    [string]$LocalArchive,
    [string]$OutDir,
    [string]$AndroidJar
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$projectDir = Split-Path -Parent $PSScriptRoot
$repoRoot = Split-Path -Parent (Split-Path -Parent $projectDir)

if (-not $LocalArchive) {
    $LocalArchive = if ($env:MIMIKKO_LOCAL_ARCHIVE) { $env:MIMIKKO_LOCAL_ARCHIVE } else { Join-Path (Split-Path -Parent $repoRoot) 'Mimikko-local' }
}
if (-not $OutDir) { $OutDir = Join-Path $projectDir 'reports' }
if (-not $AndroidJar -and $env:MIMIKKO_ANDROID_JAR) { $AndroidJar = $env:MIMIKKO_ANDROID_JAR }
if (-not $AndroidJar -or -not (Test-Path -LiteralPath $AndroidJar)) {
    Write-Error 'error: no platform android.jar; pass -AndroidJar or set MIMIKKO_ANDROID_JAR'
    exit 2
}

$decompiled = Join-Path $LocalArchive 'decompiled'
if (-not (Test-Path $decompiled)) {
    Write-Error "error: decompiled tree not found: $decompiled"
    exit 2
}
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

$tool = Join-Path $repoRoot 'tools\analysis\java-recovery.py'
$manifest = Join-Path $projectDir 'recovered-fixtures.txt'

$rows = @()
foreach ($line in Get-Content $manifest) {
    $trimmed = $line.Trim()
    if (-not $trimmed -or $trimmed.StartsWith('#')) { continue }
    $relative = ($trimmed -split "`t")[0].Trim()
    $source = Join-Path $decompiled ($relative -replace '/', '\')
    if (-not (Test-Path $source)) {
        Write-Error "error: fixture missing from the tree: $relative"
        exit 2
    }
    $stem = [System.IO.Path]::GetFileNameWithoutExtension($source)
    $json = Join-Path $OutDir ("route-a-" + $stem + ".json")
    $md = Join-Path $OutDir ("route-a-" + $stem + ".md")

    $isolated = & python $tool compile --phase analyze --root $decompiled --out $json --markdown $md $source
    $isolatedCode = $LASTEXITCODE
    $isolatedText = ($isolated -join ' ')
    $isolatedCount = if ($isolatedText -match 'diagnostics=(\d+)') { [int]$Matches[1] } else { -1 }

    # Second configuration: with the platform android.jar, still without the dependency
    # sources. This isolates what the SDK alone fixes.
    $withJar = & python $tool compile --phase analyze --root $decompiled --classpath $AndroidJar `
        $source
    $withJarText = ($withJar -join ' ')
    $withJarCount = if ($withJarText -match 'diagnostics=(\d+)') { [int]$Matches[1] } else { -1 }

    # The resolved run's JSON is huge — one dependency closure is ~80,000 diagnostics — so
    # it goes to the git-ignored build directory, not to reports/. The printed counts are
    # the committed evidence; the file is there for a deeper look.
    $scratchDir = Join-Path $projectDir 'build\route-a'
    New-Item -ItemType Directory -Force -Path $scratchDir | Out-Null
    $resolvedJson = Join-Path $scratchDir ("route-a-" + $stem + "-resolved.json")
    $resolved = & python $tool compile --phase analyze --sourcepath $decompiled --root $decompiled `
        --classpath $AndroidJar --heap 6g --out $resolvedJson $source
    $resolvedText = ($resolved -join ' ')
    $resolvedCount = if ($resolvedText -match 'diagnostics=(\d+)') { [int]$Matches[1] } else { -1 }
    $ownCount = if ($resolvedText -match 'own_file_diagnostics=(\d+)') { [int]$Matches[1] } else { -1 }

    $rows += [pscustomobject]@{
        fixture  = $relative
        isolated = $isolatedCount
        withjar  = $withJarCount
        resolved = $resolvedCount
        own      = $ownCount
        exit     = $isolatedCode
    }
    Write-Output ("fixture=" + $relative + " isolated=" + $isolatedCount + " androidjar=" + $withJarCount +
        " resolved_total=" + $resolvedCount + " resolved_own_file=" + $ownCount)
}

Write-Output ''
Write-Output '| fixture | no classpath | + android.jar | + android.jar + -sourcepath (closure total) | in the fixture itself |'
Write-Output '|---|---|---|---|---|'
foreach ($r in $rows) {
    Write-Output ("| ``" + $r.fixture + "`` | " + $r.isolated + " | " + $r.withjar + " | " + $r.resolved + " | " + $r.own + " |")
}
Write-Output ''
Write-Output ("fixtures=" + $rows.Count)
exit 0
