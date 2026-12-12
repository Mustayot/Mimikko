# gradle-recovery — a real Android build experiment on recovered Java

This directory is the working experiment behind
`../../docs/research/source-recovery-pipeline.md`. It does not argue that the decompiled
tree is compilable; it compiles it and reports what happened.

Three things now run end to end on this host, all offline:

* **An APK, built by the Android Gradle plugin.** `:app:assembleDebug` produces an
  844,857-byte debug APK with AGP 9.1.0, Gradle 9.5.0, `compileSdk 34`,
  `minSdk 19`, `targetSdk 28`. The APK carries new Java that calls into the archived
  application through compile-only stubs.
* **Compile censuses of the decompiled tree**, with the real platform `android.jar`:
  syntax over all 7,639 files, the four representative fixtures in three classpath
  configurations, and a compilable rate over a stratified 355-class sample.
* **The dex-level hybrid**: D8 merges new classes into the archived `classes.dex`, the
  hybrid APK is compared with the baseline entry by entry, and the merged class is read
  back out of the dex as smali.

## Prerequisites

| Need | Why | How it is resolved |
|---|---|---|
| JDK 17 or newer | javac, and AGP 9 | `JAVA_HOME`. The host's value points at a directory that does not exist, so set it explicitly |
| Android SDK | `android.jar`, `aapt2`, the resource pipeline, AGP | `local.properties` with `sdk.dir` (copy `local.properties.example`). `ANDROID_HOME` is stale on this host and is not used |
| A Gradle cache holding AGP 9.1.0 | the plugin graph, resolved offline | `GRADLE_USER_HOME`. Maven Central is unreachable from the JVM through this host's proxy, so the build only works `--offline` against a populated cache |
| Python 3.9+ | the recovery tool and the scripts | `python` on `PATH`, or `-PpythonExe=<path>` |
| The decompiled Java tree | the subject of route A | `-PlocalArchive=<dir>` or `MIMIKKO_LOCAL_ARCHIVE`, defaulting to the sibling `Mimikko-local` directory |
| The smali index database | stubs, resource-id census, sample selection | `<local-archive>/index/mimikko-index.sqlite`; built by `tools/analysis/code-index.py build` (do not rebuild it here) |
| `r8.jar` (route B only) | provides D8 | `-Pr8Jar=<path>` or `MIMIKKO_R8_JAR` |
| apktool 2.9.3 (route B, dex read-back) | disassembles the APKs | `-PapktoolJar=<path>` or `MIMIKKO_APKTOOL_JAR` |
| `aapt2` (resource tasks) | compile and link the resource subset | `-Paapt2Exe=` or `MIMIKKO_AAPT2`; the SDK's `build-tools/35.0.0/aapt2.exe` works |
| `android.jar` (resource tasks) | aapt2's include package | `-PandroidJar=` or `MIMIKKO_ANDROID_JAR`; defaults to the archive's apktool framework, which also links |

`local.properties` is git-ignored and must stay that way: it is machine state.

## Running it

```bash
export JAVA_HOME=<jdk-17-or-newer>
export MIMIKKO_LOCAL_ARCHIVE=<local-archive>
export MIMIKKO_ANDROID_JAR=<sdk>/platforms/android-34/android.jar
export MIMIKKO_AAPT2=<sdk>/build-tools/35.0.0/aapt2.exe
export MIMIKKO_R8_JAR=<r8.jar>
export MIMIKKO_APKTOOL_JAR=<local-archive>/dependencies/toolchain/apktool-2.9.3.jar
export GRADLE_USER_HOME=<the gradle cache that holds AGP 9.1.0>

# What does this host actually have?
gradle --offline toolchainReport

# The APK. This is the real Android build.
gradle -PwithAgp -PagpVersion=9.1.0 :app:assembleDebug --offline
```

In Windows PowerShell the two `-P` arguments must be **quoted**: PowerShell splits
`-PagpVersion=9.1.0` at the dots, Gradle then sees `-PagpVersion=9` and fails with
`Plugin [id: 'com.android.application', version: '9'] was not found`. The working
form is `& $gradle "-PwithAgp" "-PagpVersion=9.1.0" ":app:assembleDebug" "--offline"`,
which produces the 844,857-byte `app-debug.apk` `[verified]`.

`GRADLE_USER_HOME` must be a cache that actually contains
`com.android.tools.build:gradle:9.1.0`. The cache left behind by an unrelated
project's Flutter tooling does **not**: pointing at it fails with
`Could not download gradle-9.1.0.jar ... No cached version available for offline
mode`. The cache that answers on this host is the one that also holds the Gradle
9.5.0 wrapper distribution `[verified]`; Gradle 9.3.1 from the other cache cannot
read its `metadata-2.107` entries either. Which cache that is stays a machine fact,
so it is passed through the variable rather than written here.

# Route A: syntax census, the four fixtures, then the compilable rate.
gradle --offline syntaxCensus
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/route-a-census.ps1
gradle --offline prepareFixtures compileRecovered
python scripts/select-sample.py --db $MIMIKKO_LOCAL_ARCHIVE/index/mimikko-index.sqlite \
    --decompiled $MIMIKKO_LOCAL_ARCHIVE/decompiled --out build/sample-classes.txt --per-stratum 60
#   then compile build/sample-paths.txt twice (with and without -sourcepath) and run
#   scripts/compile-rate.py on each report; see the research document §3.4.

# Route B: stubs, probe compile, D8, D8 merge, hybrid APK, entry comparison.
gradle --offline -Pr8Jar=$MIMIKKO_R8_JAR -PapktoolJar=$MIMIKKO_APKTOOL_JAR routeB

# The pipeline that fails on purpose: the cross-package access probe must be rejected.
gradle --offline -Pr8Jar=$MIMIKKO_R8_JAR compileNegative

# Resource identifiers: determinism, insertion drift, and the --stable-ids pin.
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/resource-id-drift.ps1

# The whole resource table: 7,895 pinned ids, 2,353 compiled units, five links, and an
# entry-by-entry reconciliation against both public.xml and the shipped resources.arsc.
# This is the report that closes the "verified only on a sample" gap.
gradle --offline pinResourceTable -Paapt2Exe=$MIMIKKO_AAPT2 -PandroidJar=$MIMIKKO_ANDROID_JAR

# The gate on any APK. Exit 0 means the table equals the shipped table, entry for entry.
gradle --offline reconcileResourceTable -Paapt2Exe=$MIMIKKO_AAPT2 \
    -Papk=build/resource-table/pinned-public.apk
#   Against AGP's own output, the comparison is not meaningful as-is: the module is a
#   different resource package, so pass the module's package explicitly and read the gap.
gradle --offline reconcileResourceTable -Paapt2Exe=$MIMIKKO_AAPT2 -Ppackage=com.mimikko.recovery
```

## Tasks

| Task | What it does | Writes |
|---|---|---|
| `toolchainReport` | prints JDK, SDK, aapt2, D8, apktool, tree and index presence as `key=value` | stdout |
| `stubSources` | generates compile-only Java stubs for archived classes from the smali index | `build/probe/stubs/` |
| `stubClasses` | javac those stubs | `build/probe/stub-classes/` |
| `stubClassesJar` | packs the stubs into a jar, because AGP's javac does not pick up a bare directory from `compileOnly` | `build/probe/stub-classes.jar` |
| `compileProbe` | javac `app/src/main/java` against the stubs | `build/probe/classes/` |
| `compileNegative` | compiles the cross-package access probe, which must fail | `build/probe/negative-classes/` |
| `dexProbe` | D8 over the probe classes | `build/probe/dex/classes.dex` |
| `routeB` | `scripts/route-b-hybrid.ps1`: D8 merge, hybrid APK, smali read-back, entry comparison | `build/route-b/` |
| `prepareFixtures` | copies the representative decompiled classes | `build/recovered/` |
| `compileRecovered` | compiles them with the real javac and classifies every diagnostic | `reports/recovered-compile.*` |
| `syntaxCensus` | parse census of the whole decompiled tree | `reports/syntax-census.*` |
| `aapt2Compile` | compiles the resource subset to `.flat` files | `build/probe/res-compiled/` |
| `aapt2Link` | links them into `resources.apk` and generates `R.java` | `build/probe/resources.apk`, `build/probe/gen/` |
| `pinResourceTable` | links the whole frozen `res/` with the complete stable-ids file and reconciles it against the shipped table | `build/resource-table/`, `reports/resource-table-reconciliation.json` |
| `reconcileResourceTable` | gate: compares any APK's `resources.arsc` with the shipped table entry by entry, fails on any difference | stdout |
| `checkRecovery` | aggregate gate: toolchain report + parse census | stdout |

The AGP module has its own tasks. `:app:assembleDebug` is the one that matters; it depends on
the root project's `stubClassesJar`, so the stub classpath is always fresh.

## Layout

```
app/build.gradle                    the AGP module: namespace, applicationId, minSdk 19, targetSdk 28, compileSdk 34
app/src/main/java/                  new Java written against the archived app; compiles
app/src/negative/java/              a probe that must NOT compile (visibility rule)
app/src/main/res/                   authored resource subset; the "copied" entries are marked
app/src/main/AndroidManifest.xml    no <uses-sdk>: AGP 9 takes the SDK levels from the DSL only
settings.gradle                     plugin repositories, the opt-in module switch, the Kotlin mirror
build.gradle                        the recovery pipeline tasks (no AGP needed)
local.properties.example            sdk.dir template; the real file is git-ignored
recovered-fixtures.txt              which decompiled classes the experiment uses, and why
scripts/route-a-census.ps1          the four fixtures in three classpath configurations
scripts/route-b-hybrid.ps1          the whole route-B chain, one command
scripts/resource-id-drift.ps1       determinism, insertion drift, --stable-ids pin
scripts/stable-ids.py               the complete stable-ids file, generated from the frozen public.xml
scripts/resource-table-reconcile.py the four reconciliation counters, against public.xml or a binary table
scripts/resource-table-link.ps1     the whole-set link matrix and the JSON report it writes
scripts/select-sample.py            stratified sample selection for the compilable rate
scripts/compile-rate.py             turns a compile report into a per-stratum rate table
scripts/shipped-ids.py              the identifiers the shipped resources.arsc uses
scripts/maven-local-mirror.ps1      lifts specific modules out of a Gradle cache into a maven-layout dir
scripts/apk-helpers.py              zip/dex container operations used by route B
reports/                            generated measurements; small text only, no jars or APKs
```

## What this experiment does not do

* It never writes to `archived/decoded/`. Every copy it makes lives under `build/`.
* It never commits the decompiled Java. Those files are copied out of the archive at run
  time into `build/recovered/`, which is git-ignored, because the generated trees are
  excluded from version control by decision
  (`../../docs/decisions/0003-generated-decompiled-trees-stay-out-of-git.md`).
* It makes no claim about running on a device. There is no device. The AGP-built APK
  references an archived class it does not contain, so it is a build artefact and not a
  runnable app; the merge that would supply that class is demonstrated separately.
* It is not an installable rebuild of the archived application, and the application identity
  is deliberately different (`com.mimikko.recovery`).
* The AGP module does not carry the shipped resource table, and cannot: its resource package is
  its own, AGP 9 exposes no supported `--stable-ids` input, and aapt2 cannot emit an `R` class
  for the shipped table at all because sixteen resource names are Java keywords. The pinned
  table is produced by `pinResourceTable` and checked by `reconcileResourceTable` instead. See
  `reports/resource-table-reconciliation.md`.
