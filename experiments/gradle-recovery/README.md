# gradle-recovery — a real build experiment on recovered Java

This directory is the working experiment behind
`../../docs/research/source-recovery-pipeline.md`. It does not argue that the decompiled
tree is compilable; it compiles it and reports what happened.

Two things are separated on purpose, because they have different answers:

* **What this host can build today.** javac-driven compile censuses of the decompiled
  tree, a D8 dex of new Java, a D8 merge of that dex with the archived one, and an
  entry-by-entry comparison of the resulting APK against the baseline. All of it runs
  here, offline, with a real compiler and a real dexer.
* **What it cannot build here.** `com.android.application`. There is no Android SDK on
  this machine, so there is no `platforms/android-<n>/android.jar`, and `android.jar` is
  javac's boot class path: nothing that names an `android.*` type can be compiled. The
  resource half is not blocked — `aapt2` links against the archived apktool framework file
  and generates `R.java` — but the Java half is. `app/build.gradle` is written and kept
  behind `-PwithAgp` so the failure can be reproduced instead of being asserted.

## Prerequisites

| Need | Why | How it is resolved |
|---|---|---|
| JDK 17 or newer | javac for every census; the JDK's own compiler API for the parse census | `JAVA_HOME`, or `-Pjavac=<path>`; nothing is assumed from `PATH` |
| Python 3.9+ | the recovery tool and the container helpers | `python` on `PATH`, or `-PpythonExe=<path>` |
| The decompiled Java tree | the subject of route A | `-PlocalArchive=<dir>` or `MIMIKKO_LOCAL_ARCHIVE`, defaulting to the sibling `Mimikko-local` directory |
| The smali index database | compile-only stubs, resource-id census, smali lookups | `<local-archive>/index/mimikko-index.sqlite`; build it with `tools/analysis/code-index.py build` (do not rebuild it here) |
| `r8.jar` (route B only) | provides D8 | `-Pr8Jar=<path>` or `MIMIKKO_R8_JAR` |
| apktool 2.9.3 (route B only) | disassembles the hybrid APK | `-PapktoolJar=<path>` or `MIMIKKO_APKTOOL_JAR`, defaulting to the archive copy |
| `aapt2` | the resource tasks (`aapt2Compile`, `aapt2Link`) | `-Paapt2Exe=<path>` or `MIMIKKO_AAPT2`. The include package defaults to the archive's `dependencies/framework/1.apk`, which is enough to resolve `android:*` attributes; `-PandroidJar=` overrides it with a real platform `android.jar` |
| Gradle 7+ | runs the tasks | a Gradle distribution on this host; the project needs no plugin from the network |

`local.properties` is deliberately absent. Copy `local.properties.example` to
`local.properties` only on a host that has an SDK; `.gitignore` keeps it out of the
repository.

## Running it

```bash
# What does this host actually have?
gradle --offline toolchainReport

# Route A: parse every decompiled file, and compile the representative classes for real.
gradle --offline syntaxCensus
gradle --offline prepareFixtures compileRecovered
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/route-a-census.ps1

# Route B: stubs, probe compile, D8, D8 merge, hybrid APK, entry comparison.
gradle --offline -Pr8Jar=<r8.jar> -PapktoolJar=<apktool-2.9.3.jar> routeB

# The resource pipeline. This one works here: aapt2 links against the archived framework.
gradle --offline -Paapt2Exe=<aapt2.exe> aapt2Link

# The cross-package probe must be rejected; the task fails the build if it is not.
gradle --offline -Pr8Jar=<r8.jar> compileNegative

# Rejected today: no SDK. This is the recorded failure, not a bug to fix here.
gradle -PwithAgp :app:tasks
```

## Tasks

| Task | What it does | Writes |
|---|---|---|
| `toolchainReport` | prints JDK, SDK, aapt2, D8, apktool, tree and index presence as `key=value` | stdout |
| `stubSources` | generates compile-only Java stubs for archived classes from the smali index | `build/probe/stubs/` |
| `stubClasses` | javac those stubs; they are a classpath, never packaged | `build/probe/stub-classes/` |
| `compileProbe` | javac `app/src/main/java` against the stubs | `build/probe/classes/` |
| `compileNegative` | compiles the cross-package access probe, which must fail | `build/probe/negative-classes/` |
| `dexProbe` | D8 over the probe classes | `build/probe/dex/classes.dex` |
| `routeB` | `scripts/route-b-hybrid.ps1`: D8 merge, hybrid APK, smali read-back, entry comparison | `build/route-b/` |
| `prepareFixtures` | copies the representative decompiled classes | `build/recovered/` |
| `compileRecovered` | compiles them with the real javac and classifies every diagnostic | `reports/recovered-compile.*` |
| `syntaxCensus` | parse census of the whole decompiled tree | `reports/syntax-census.*` |
| `aapt2Compile` | compiles the resource subset to `.flat` files | `build/probe/res-compiled/` |
| `aapt2Link` | links them into `resources.apk` and generates `R.java`; works with the archived framework as the include package, so it runs on a host with no SDK | `build/probe/resources.apk`, `build/probe/gen/` |
| `checkRecovery` | aggregate gate: toolchain report + parse census | stdout |

## Layout

```
app/src/main/java/                 new Java written against the archived app (compiles)
app/src/negative/java/             a probe that must NOT compile (visibility rule)
app/src/main/res/                  authored resource subset; the "copied" entries are marked
app/src/main/AndroidManifest.xml   minSdk 19 / targetSdk 28, taken from the archived build
app/build.gradle                   the AGP module, opt-in behind -PwithAgp
recovered-fixtures.txt             which decompiled classes the experiment uses, and why
scripts/route-a-census.ps1         per-fixture compile census, both classpath configurations
scripts/route-b-hybrid.ps1         the whole route-B chain, one command
scripts/apk-helpers.py             zip/dex container operations used by route B
reports/                           generated measurements; small text only, no jars or APKs
```

## What this experiment does not do

* It never writes to `archived/decoded/`. Every copy it makes lives under `build/`.
* It never commits the decompiled Java. Those files are copied out of the archive at run
  time into `build/recovered/`, which is git-ignored, because the generated trees are
  excluded from version control by decision
  (`../../docs/decisions/0003-generated-decompiled-trees-stay-out-of-git.md`).
* It makes no claim about running on a device. There is no device, and the dex-level
  results say nothing about behaviour at run time.
* It does not pretend `app/` builds. See `../../docs/research/source-recovery-pipeline.md`
  §4 for the missing-SDK evidence and the exact failure.
