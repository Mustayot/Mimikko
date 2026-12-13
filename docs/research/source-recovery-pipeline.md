# Source-recovery pipeline: what actually compiles

The [Gradle experiment](../../experiments/gradle-recovery/README.md) tested three separate mechanisms: packaging a probe, compiling a sample of recovered files and merging new code into an archived DEX. None assembled a maintained launcher. See [recovery status](recovery-status.md) for product coverage.

Results from the recorded runs [reported]:

1. **Gradle probe.** Gradle 9.5.0, AGP 9.1.0, `compileSdk 34`, `minSdk 19`/`targetSdk 28`, 844,857-byte debug APK, 42–66 s, offline with a populated cache. The later resource study could not repeat this build with its cache (§8).
2. **Sample diagnostics.** In one invocation, 252 of 355 sampled files had no diagnostic attributed to that file with `android.jar` and `-sourcepath`, versus 80 with the platform alone. The closure still had errors (§3.4).
3. **The resource identifiers can be pinned — for the whole table.** `aapt2 --stable-ids`,
   fed a file generated from the frozen `public.xml`, reproduces all 7,903 shipped entries
   exactly (0 added, 0 missing, 0 under a different id), which means the "never regenerate
   `resources.arsc`" conclusion can be narrowed rather than kept absolute. What does not work
   is `R` generation: 16 shipped resource names are Java keywords and aapt2 refuses to name
   them (§3.5.1).
4. **Hybrid packaging.** The DEX merge was separate from the AGP build (§4.1).

Pass date: 2026-12-12. Evidence tags per `../../AGENTS.md` §6.

## 1. Toolchain inventory

| Tool | Present | Version | How it was measured |
|---|---|---|---|
| JDK | yes `[verified]` | Eclipse Temurin `21.0.12.1+1` LTS | `java -version` |
| `JAVA_HOME` | **broken** `[verified]` | points at a directory that does not exist | every script here sets `JAVA_HOME` explicitly; the value from the environment fails with `JAVA_HOME is set to an invalid directory` |
| Gradle | yes, not on `PATH` `[verified]` | **9.5.0** for the AGP build; 9.3.1 and 9.5.0 both present as wrapper distributions of other projects on this host | `gradle.bat --version` |
| Android SDK | **yes** `[verified]` | two installations, `platforms/`: android-34, android-35, android-36; `build-tools/`: 35.0.0, 36.0.0; `android.jar` 26,361,808 B for API 34 | `Test-Path` on the two reported roots, then listing `platforms/` and `build-tools/` |
| `ANDROID_HOME` | **stale** `[verified]` | names a directory that does not exist | the SDK was found by path, not by environment variable; `local.properties` supplies `sdk.dir` |
| `android.jar` (API 28) | **absent** `[verified]` | — | there is no `platforms/android-28`, so `compileSdk` is 34 while `minSdk 19`/`targetSdk 28` stay as the archived build declares them |
| Android Gradle plugin | yes `[verified]` | **9.1.0**, from the cache of an unrelated project on this host | `plugins { id 'com.android.application' version '9.1.0' }` resolved and configured |
| `aapt2` | yes `[verified]` | `2.20-14792394` (earlier, from a cached AGP artifact) and the SDK's own `build-tools/35.0.0/aapt2.exe` | `aapt2 version`; compile and link both exit 0 |
| `d8` | yes `[verified]` | `D8 8.5.35` from `r8-8.5.35.jar`, plus `d8.bat` in the SDK build-tools | `java -cp <r8.jar> com.android.tools.r8.D8 --version` |
| `apktool` | yes `[verified]` | 2.9.3, 23,254,968 B | used to disassemble both the hybrid APK and the AGP-built APK |
| Python | yes `[verified]` | 3.13.13 | `python --version` |

### 1.1 How the toolchain was actually reached

This host resists the obvious paths, and the resistance is worth recording because it
determines how a rerun has to be staged.

* **The SDK is not where the environment says it is.** `ANDROID_HOME` and `ANDROID_SDK_ROOT`
  both name a directory that does not exist. The two usable SDKs are inside other projects on
  the machine. A build therefore cannot rely on the environment; `local.properties` with
  `sdk.dir` (git-ignored) is the only reliable input.
* **No `android-28` platform exists**, so `compileSdk 28` is not reachable. `compileSdk 34`
  is used; `minSdk 19` and `targetSdk 28` are the archived values and are what the built APK
  declares `[verified]` by `aapt2 dump badging`.
* **Maven Central is unreachable from the JVM.** `repo.maven.apache.org` and
  `repo1.maven.org` both answer PowerShell's HTTP client but terminate the JVM's TLS
  handshake (`Remote host terminated the handshake`). Google Maven works: the AGP plugin
  marker resolved over it. So the AGP build can only run `--offline` against a cache that
  already holds the dependency graph.
* **`--offline` reuse is per repository identity, and per Gradle metadata version.** Two
  caches on this host were tried and rejected before one worked: the CHD project's cache had
  had its `com.android.tools.build` group pruned, and Gradle 9.3.1 could not read a cache
  written by Gradle 9.5.0 (`metadata-2.107`). The build that succeeds uses **Gradle 9.5.0**
  with the cache of the project that wrote it.
* **Some modules are in that cache and still not served.** `scripts/maven-local-mirror.ps1`
  lifts the 24 `org.jetbrains.kotlin` 2.2.10 modules into a plain maven-layout directory that
  the build declares first; it copies files already on disk and downloads nothing. Two
  details were needed: the group directory in a Gradle cache is one dotted name while a maven
  repository splits it, and Kotlin publishes variant jars (`…-gradle813.jar`) that have to be
  aliased to the unqualified name a buildscript classpath consumer asks for.
* **One artefact had to be fetched.** `kotlin-gradle-plugin-annotations:2.2.10` was cached as
  a POM only; its 4,689-byte jar was fetched over the same sanctioned HTTP path the proxy
  allows. Every other byte of the AGP graph came from the local cache.
* **Larger downloads are still refused.** Earlier in this pass, `platform-28_r06.zip`
  (75,565,084 B) failed with a closed connection and `build-tools_r34-windows.zip`
  (58,253,258 B) with an unexpected EOF, both after a `200` response to `HEAD`. That is why
  `r8-8.5.35.jar` and a single `aapt2.exe` were staged by hand in the first place. They are
  kept outside the repository, in
  `<local-archive>/dependencies/toolchain/android-sdk/` and
  `<local-archive>/dependencies/maven-local/` respectively; `.gitignore` and
  `repo-hygiene.py` both refuse a `.jar` under the repository.

## 2. The Android Gradle plugin builds an APK

`experiments/gradle-recovery/app/build.gradle` is a real `com.android.application` module:
`namespace com.mimikko.recovery`, `applicationId com.mimikko.recovery`, `compileSdk 34`,
`buildToolsVersion 35.0.0`, `minSdk 19`, `targetSdk 28`, Java 8 source and target.

```
$ gradle -PwithAgp -PagpVersion=9.1.0 :app:assembleDebug --offline
BUILD SUCCESSFUL in 1m 4s
34 actionable tasks: 34 executed
```

| Measurement | Value |
|---|---|
| Gradle | 9.5.0 `[verified]` |
| AGP | 9.1.0 `[verified]` |
| `compileSdk` / build-tools | 34 / 35.0.0 `[verified]` |
| APK | `app/build/outputs/apk/debug/app-debug.apk`, **844,857 B** `[verified]` |
| Clean build time | 42 s (after the probe classpath was fixed) and 66 s (from a deleted `build/`) `[verified]` |
| `aapt2 dump badging` | `package: name='com.mimikko.recovery' versionCode='1' versionName='0.1-experiment' … compileSdkVersion='34'`, `minSdkVersion:'19'`, `targetSdkVersion:'28'` `[verified]` |
| dex contents | one `classes.dex`; apktool disassembles `com/mimikko/recovery/RecoveryProbe.smali` out of it, carrying `sget-object v0, Ldef/ath;->bIW:Ljava/lang/String;` and `sget-boolean v0, Ldef/ath;->bIT:Z` `[verified]` |

Four things had to be got right, and each is a fact about the toolchain rather than a
preference:

1. **AGP 9 rejects `<uses-sdk>` in the manifest.** The SDK levels live only in the DSL; a
   manifest that still declares them fails the merge with an explicit message.
2. **AGP rejects an arbitrary extra source set.** The first attempt used a `recovered` source
   set for the classes that do not compile; AGP refuses a source set it does not know, so the
   non-compiling classes are compiled by their own task instead and are not part of the module.
3. **`compileOnly` as a directory did not reach javac; as a jar it did.** With
   `compileOnly files(<dir>)` the directory was on `debugCompileClasspath` (verified by
   dumping the configuration) and javac still reported `package def does not exist`; packing
   the same classes into `stub-classes.jar` fixed it. The stub jar is now built by the
   `stubClassesJar` task.
4. **The APK is not runnable as it stands, and that is expected.** It contains
   `RecoveryProbe`, which references `def/ath`; that class lives in the *archived* dex and is
   not packaged here. Section 4 shows the merge that supplies it. Nothing in this document
   claims the APK runs.

`gradle --offline toolchainReport` remains the cheap probe of host readiness and prints
`gradle_version`, `java_home`, `javac_present`, `android_sdk_present`, `aapt2`, `android_jar`,
`r8_jar`, `apktool_jar` and the resolved tree and index paths.

## 3. Route A — how much of the decompiled Java is Java

Three layers, kept apart on purpose because they fail for different reasons.

### 3.1 Syntax layer: the whole tree parses

```bash
python tools/analysis/java-recovery.py census <local-archive>/decompiled \
    --phase parse --out experiments/gradle-recovery/reports/syntax-census.json \
    --markdown experiments/gradle-recovery/reports/syntax-census.md
```

| Metric | Value |
|---|---|
| files scanned | 7,639 |
| files with at least one syntax diagnostic | 52 |
| syntax diagnostics | 265 |
| files that parse cleanly | 7,587 (99.32 %) |

All 265 are `syntax` and only three javac codes appear: `illegal.start.of.expr` 174,
`expected` 90, `initializer.not.allowed` 1. The dominant cause is jadx's type placeholder:
**63 `?? name = …` declarations outside comments, in 37 files**. The raw token count is 94
because `??` also occurs inside string literals such as `"????"` in `def/afn.java:175`.

**This still corrects a claim in the existing record.** `modernization-feasibility.md` §3.2
says the tree contains "470 `goto` statements … each is a compile error in Java". The token
count reproduces (472 occurrences in 102 files `[verified]`), but **zero are statements**: all
sit inside `/* JADX WARN: Code restructure failed … */` comment blocks, and the parse census
reports no such error. The conclusion of that section survives; the classification does not.

| marker | measured | document's figure |
|---|---|---|
| `JADX WARN` | 3,587 | 3,584 |
| `UnsupportedOperationException` | 455 | 455 |
| `throw null;` | 23 | 29 |
| `??` declarations outside comments | 63 (in 37 files) | not recorded |

### 3.2 Semantic layer: the four representative classes, with the platform present

`scripts/route-a-census.ps1` now measures three configurations per fixture. The middle column
is the one that isolates what the SDK alone fixes.

| Fixture | no classpath | + `android.jar` | + `android.jar` + `-sourcepath` (closure total) | in the fixture itself |
|---|---|---|---|---|
| `com/mimikko/servant/activity/SDCardPermissionActivity.java` | 66 | **57** | 18,381 | **1** |
| `def/blo.java` (Retrofit service) | 435 | 435 | 18,106 | **0** |
| `com/mimikko/servant/beans/RewardInfo.java` (bean) | 13 | 13 | 0 | **0** |
| `com/mimikko/common/utils/PullXmlUtils.java` (utility) | 16 | **1** | 1 | **1** |

The 57 for the Activity is the same number a bare `javac` invocation with only
`-classpath android.jar` produces, so the classifier is counting compiler errors, not
something of its own.

Reading the table:

* **`android.jar` removes the framework cascade and nothing else.** 66 → 57 for the Activity
  and 16 → 1 for the utility; the Retrofit interface is unchanged at 435 because every one of
  its 435 symbols is a project bean, RxJava, OkHttp or Retrofit type. No `android.*` error
  survives in any fixture.
* **With the dependency sources resolvable, three of the four fixtures have at most one
  self-caused diagnostic.** The Activity's single one is `cannot find symbol: class Object`
  inside jadx's re-materialised lambda shim (`…-$$Lambda$SDCardPermissionActivity$…`).
* **A correction to the previous pass of this document.** It reported three genuine decompiler
  type defects in `PullXmlUtils` (`Object cannot be converted to T` at line 115 and
  `void cannot be converted to Method` at 156 and 218). With `android.jar` on the classpath,
  **two of the three disappear**: they were cascades of absent `android.util`/`org.xmlpull.v1`
  symbols, not defects. One real defect remains:
  `incompatible types: java.lang.Object cannot be converted to T` at line 115 — a generic
  assignment jadx lost. Decompiler defects exist in first-party code; they are rare, and this
  pass's earlier count of them was too high.
* **The closure does not converge.** The Activity's closure is 18,381 diagnostics in 2,028
  files. Section 3.3 breaks that down.

### 3.3 What one Activity drags in — the closure, quantified

From the same run, grouped by the first path segment of each diagnostic's file:

| top-level package | diagnostics | share of 18,381 |
|---|---|---|
| `com` (app + bundled SDKs: tencent, umeng, alipay, airbnb, google) | 5,779 | 31.4 % |
| `io` (RxJava 2, requery, gRPC) | 4,635 | 25.2 % |
| `def` (first-party obfuscated core) | 4,078 | 22.2 % |
| `android` (support library, v4/v7/design/constraint) | 1,638 | **8.9 %** |
| `kotlin` (stdlib, coroutines) | 1,446 | 7.9 % |
| `okhttp3` | 491 | 2.7 % |
| `retrofit2` | 291 | 1.6 % |
| `skin`, `org` | 23 | 0.1 % |

Three conclusions that change the shape of the argument:

* **The support library is not the expensive part of the closure** — 8.9 %. The earlier
  hypothesis that `android.support.*` would dominate is not supported by the measurement.
  What dominates is the bundled third-party `com.*` estate plus RxJava plus the obfuscated
  first-party core.
* **"Just compile the tree" is a 2,028-file job for one Activity**, and the cost is not in
  the Activity. This is exactly why the project's change surface matters more than the code
  base size: the fixture itself is one diagnostic out of 18,381.
* **A limit of this instrument, stated plainly:** 2,028 is the number of files that *carry
  diagnostics*, not the number javac opened. Files that attributed cleanly leave no trace in
  the report, so the true closure is larger `[unverified]` in size.

### 3.4 Compilable rate: 355 first-party classes

The question "how much of the source is recoverable" needs a rate, not an anecdote. The
sample is selected mechanically, so it is reproducible and not chosen to flatter the result:

```bash
python experiments/gradle-recovery/scripts/select-sample.py \
    --db <local-archive>/index/mimikko-index.sqlite \
    --decompiled <local-archive>/decompiled \
    --out experiments/gradle-recovery/build/sample-classes.txt --per-stratum 60
```

* **Universe:** `first_party.blocks` from `data/contracts/dependencies.json` — 2,122 classes
  across `com/mimikko/*` and `def`.
* **Excluded:** inner/anonymous classes (a `$` in the descriptor, cannot compile alone),
  resource tables (a class carrying ≥10 `0x7f…` literal fields is an obfuscated `R`, measured
  separately), and `package-info`.
* **Strata** by role, taken from the supertype and the path: activity, fragment, adapter,
  service, bean, utility, interface, other. Up to 60 each, sorted by path, first 60 kept.

| stratum | available | sampled |
|---|---|---|
| activity | 113 | 60 |
| fragment | 5 | 5 |
| adapter | 68 | 60 |
| service | 5 | 5 |
| bean | 113 | 60 |
| utility | 45 | 45 |
| interface | 487 | 60 |
| other | 2,419 | 60 |
| **total** | | **355** |

A class counts as compilable when the compile report contains no diagnostic attributed to
its own file. Compilation is one javac invocation over all 355 with
`-classpath android.jar` and `-sourcepath <decompiled tree>`, heap 6 GB, 39–46 s.

| stratum | compilable | sample | rate |
|---|---|---|---|
| interface | 60 | 60 | 100.0 % |
| bean | 50 | 60 | 83.3 % |
| other | 48 | 60 | 80.0 % |
| adapter | 41 | 60 | 68.3 % |
| service | 3 | 5 | 60.0 % |
| utility | 24 | 45 | 53.3 % |
| activity | 24 | 60 | 40.0 % |
| fragment | 2 | 5 | 40.0 % |
| **all** | **252** | **355** | **70.99 %** |

The same sample with `android.jar` alone, no `-sourcepath` — classes that need no project
dependency at all — gives **80 of 355 (22.54 %)**. The gap between 22.5 % and 71.0 % is
exactly the value of resolvable dependency sources; the remaining 29 % is the sample's true
residue: unresolved third-party versions, the `??` placeholders, hard-coded resource ids, and
the handful of real decompiler defects.

Supporting evidence in `experiments/gradle-recovery/reports/`:
`sample-androidjar.json`, `sample-androidjar-sourcepath.json`, `compile-rate.md`,
`route-a-*.json`, `syntax-census.json`. The closure around the 355 files carries 21,435
diagnostics in 2,341 files.

### 3.5 The decisive problem is still identifiers — but it is now pinnable

A rebuild regenerates `resources.arsc` and reassigns every identifier, while the decompiled
code reads integer literals out of the obfuscated `R` classes:

```bash
python tools/analysis/java-recovery.py resources --top 5
```

| Metric | Value |
|---|---|
| `int` fields holding a resource-id literal (`0x7f000000`–`0x7fffffff`) | 101,767 |
| distinct literal values | 7,890 |
| owner classes (the obfuscated `R` classes) | 898 |
| `sget`/`sput` sites reading those fields | 5,396 |
| smali files containing those sites | 831 |

`scripts/resource-id-drift.ps1` then measures what aapt2 actually does with identifiers, on
the experiment's resource subset (three strings copied verbatim from the archived
`strings.xml`, plus one authored string and one id):

| test | result |
|---|---|
| two identical compile+link runs | **identical ids** — `deterministic_across_identical_links=true` |
| insert one extra `<string name="aa">` and re-link | **every later id moves**: `b` 0x7f020001→0x7f020002, `c` →0x7f020003, `recovery_app_label` →0x7f020004 |
| link with `--stable-ids` pinned to the shipped ids | **the shipped ids are reproduced**: `string/a=0x7f0b0000`, `b=0x7f0b0001`, `c=0x7f0b0002`, and `aapt2 dump resources` on the linked APK confirms type id `0b` in the arsc |

So the "never regenerate the resource table" constraint recorded against the chosen route in
`docs/decisions/0008-reconstruction-route.md` can be **narrowed**: regeneration is safe *if*
the ids are pinned with `--stable-ids`
generated from the shipped `resources.arsc`, and it breaks silently otherwise. The remaining
precondition is that the resource *set* stays identical — an added or removed resource moves
the unpinned ids around it, which the insertion test demonstrates. A rebuild that both
regenerates and changes the resource set has to reconcile the stable-ids file first.

This is a correction to the earlier pass of this document, which said the resource half was
the decisive blocker with no workaround. The blocker is real; the workaround exists and is now
measured.

### 3.5.1 The whole table, not a sample

The measurement above used five resources. It has since been repeated on the entire resource
set: `scripts/stable-ids.py` generates a stable-ids file for all 7,895 `<public>` entries from
the frozen `public.xml`, `scripts/resource-table-link.ps1` compiles all 2,353 resource units
into one archive and links it five times, and `scripts/resource-table-reconcile.py` compares
every entry of each result with the shipped table `[verified]`.

| Variant | `public.xml` in input | `--stable-ids` | Link | vs shipped `resources.arsc` (matched / extra / missing / id-differs) |
|---|---|---|---|---|
| `natural-nopublic` | no | no | exit 0 | 90 / 0 / 0 / **7,813** |
| `natural-public` | yes | no | exit 0 | **7,903 / 0 / 0 / 0** |
| `pinned-nopublic` | no | yes | exit 0 | **7,903 / 0 / 0 / 0** |
| `pinned-public` | yes | yes | exit 0 | **7,903 / 0 / 0 / 0** |
| `pinned-java` | no | yes | exit 1 | — (`R` generation, see below) |

Three things follow, and each one is a correction to what this document said before:

1. **The complete stable-ids file reproduces the factory table exactly.** 7,903 entries against
   7,903, none added, none missing, none under a different id. The file exists, it is generated
   by a retained script, and the gap that this section used to record is closed.
2. **The shipped table has 7,903 entries, not 7,895.** `public.xml` names the public subset
   (7,895 entries, all flagged `PUBLIC` in the shipped `resources.arsc`); eight private
   `drawable/cover_0..7` are in the table and in no `<public>` element. A comparison against
   `public.xml` alone therefore always shows 8 "extra" entries that are not extra, and any
   future gate has to reconcile against the binary table.
3. **`<public id="…">` pins ids on its own.** `natural-public` needs no `--stable-ids` and lands
   on the factory ids anyway, because aapt2 honours the ids declared in the values file. The
   `--stable-ids` route is still the one to use, because it does not depend on a file that the
   decoded tree only carries by accident.

The whole tree links in one pass — all 20 types, layouts included, against
`platforms/android-34/android.jar`. No support-library attribute was missing, because the
archived table carries the merged library attrs inside the app's own package (958 `attr`
entries). The per-type batching fallback this section used to anticipate was not needed, and no
type was left undone `[verified]`.

What does **not** work is symbol generation. Sixteen shipped names are Java keywords — `do` and
`if` in each of `attr`, `color`, `dimen`, `drawable`, `id`, `layout`, `string`, `style` — and
aapt2 refuses them whether or not `public.xml` and `--stable-ids` are in play:

```text
error: invalid symbol name 'com.mimikko.mimikkoui:attr/do'.
```

`--java` and `--output-text-symbols` both abort on it and leave a 0-byte `R.java`. The ids
themselves are unaffected; the decompiled code carries them as integer literals and needs no
`R`. An `R` class for the shipped table has to be generated from the reconciled name/id list by
our own tooling.

**This experiment did not demonstrate a matching table through AGP.** Three constraints were identified: the
module is a different application identity (`com.mimikko.recovery`, measured: 5 entries against
7,903 with 3 ids differing), `R` generation fails on the keyword names, and AGP 9 exposes no
supported way to pass `--stable-ids`. AGP's link task does carry a `useStableIds` input and AGP
emits a stable-ids-formatted `stableIds.txt`, but what that input is wired to is `[unverified]`
— the AGP 9.1.0 artifacts are not in this host's Gradle cache, so `:app:assembleDebug` cannot be
run here. The delivered substitute is the aapt2 chain as a Gradle task plus a
`reconcileResourceTable` gate that any APK can be pointed at, including AGP's output. Details and
every number: `../../experiments/gradle-recovery/reports/resource-table-reconciliation.md`.


## 4. Route B — new Java next to the archived dex

`scripts/route-b-hybrid.ps1` (Gradle task `routeB`) runs the whole chain: D8 merge, hybrid APK,
smali read-back, entry-by-entry comparison.

```
baseline_dex_count=4
merged_dex_bytes=7779144
archived_dex_bytes=7928392
entries=2393
hybrid_apk_bytes=77837545
probe_smali=build/route-b/smali-hybrid/smali/com/mimikko/recovery/RecoveryProbe.smali
archived_field_references=2
reference=sget-object v0, Ldef/ath;->bIW:Ljava/lang/String;
reference=sget-boolean v0, Ldef/ath;->bIT:Z
reference_entries=2393
candidate_entries=2393
only_in_reference=0
only_in_candidate=0
content_mismatch=1
detail=content_mismatch classes.dex
signer_certificate_identical=True
result=EXPECTED-SINGLE-ENTRY-DIFFERENCE
```

What this establishes `[verified]`:

1. **D8 accepts an archived dex as a program input and merges it with new classes** — the
   archived first dex (7,928,392 B) plus one new class became one 7,779,144 B dex.
2. **The new class survives as a real dex class with its cross-dex reference intact**:
   `sget-object v0, Ldef/ath;->bIW:Ljava/lang/String;` where `def/ath` is `Keys.java` in a
   *different* dex of the same APK.
3. **The payload difference is exactly one entry**, and it is the one that was replaced:
   2,393 = 2,393 entries, 0 unique either side, 1 content mismatch on `classes.dex`, identical
   signer certificate because `META-INF/` was carried over untouched.
4. **Visibility is enforced at compile time with the archived access flags.** `compileNegative`
   compiles a probe that reads a package-private field of an archived class from another
   package and fails the build if javac *accepts* it. javac rejects it, because the stub
   generator copies access flags verbatim instead of widening to `public`.

### 4.1 What route B does not establish

* Nothing about run time. No device, no emulator, no ART. A cross-dex `sget` says the
  reference is representable, not that the class initialiser or the 32-bit native libraries
  behave.
* Nothing about resource identifiers: the probe reads two constants, not a resource id.
* The AGP-built APK (§2) and the hybrid APK (§4) are two different experiments: one is built
  by the plugin from new source, the other is the archived payload with a merged dex. Neither
  is an installable rebuild of the archived app, and no attempt was made to combine them.

## 5. The tool

`tools/analysis/java-recovery.py` produced every number above. Read-only by default; it never
writes into the frozen tree.

| Subcommand | Job |
|---|---|
| `census` | parse or attribute a whole Java tree with the real javac, classify every diagnostic by javac code, write JSON + Markdown |
| `compile` | the same for a named subset, with `--sourcepath`/`--classpath`/`--heap`, plus per-file attribution and an own-file diagnostics count |
| `resources` | count hard-coded resource-id literals and their `sget`/`sput` sites |
| `stub` | compile-only Java stubs for archived classes from the smali index, access flags preserved, closure over referenced types |
| `smali-method` | print a method body from the smali through the index |
| `repair` | apply only rewrites that are provably behaviour-preserving, and report what changed |

`repair` is deliberately small. Measured on the whole tree:

```
files_scanned=7638
files_changed=7635
rule[goto-fallthrough]=0
rule[banner-comment]=19641
files_written=7638
```

The first rule finds 0 candidates, because live `goto`s do not exist (§3.1); the second removes
19,641 comments with **no effect on any diagnostic** — re-running the parse census over the
repaired tree reports the same 265 diagnostics in the same 52 files. The dominant defect, the
63 `??` declarations, is out of reach: the type it stands for is only in the bytecode
(`?? r0 = 0;` is an `int` in one method and a reference in another), which is what
`smali-method` is for. Guessing it would be exactly the unprovable edit this repository
forbids.

`repair` skips the Win32-reserved `def/aux.java`, so a repaired tree holds 7,638 of 7,639
files; the census path copies that file to a safe name instead.

Experiment-local scripts (documented in `experiments/gradle-recovery/README.md`, not tool
inventory entries): `select-sample.py`, `compile-rate.py`, `route-a-census.ps1`,
`route-b-hybrid.ps1`, `resource-id-drift.ps1`, `shipped-ids.py`, `maven-local-mirror.ps1`,
`apk-helpers.py`.

### Executable guide recovery

Run `python -B tools/analysis/java-recovery.py guide-probe` with JDK 17+ on PATH in a trusted full checkout. [The host harness](../../tests/analysis/GuideProbe.java.in) is intentionally not an app input. The tool follows [source-index.tsv](../../reference/source-index.tsv) and [candidate aliases](../../data/mappings/symbols/launcher.json), checks the actual Smali owner and signature, and pins both declaration-to-end bodies with LF-normalized SHA-256. Inspect both bodies before changing a pin. Only those declarations acquire aliases, never other overloads, references outside the harness, stored names or resource IDs. Probe output is aggregate only. Temporary sources and classes are discarded.

[verified, targeted host, L3] On [341f109](https://github.com/Mustayot/Mimikko/commit/341f1099ac526bfaa8769dded7ca5f1d2d48eefd) inputs, the three reviewed methods with host doubles and OpenJDK 21 (Java 8 source and target) gave these results:

- Raw method control: three diagnostics. `Ldef/awq;->adm()V` lost its drawable receiver. `Ldef/aws;->a(Ldef/yw;)V` makes two impossible String casts on an enum and its class. This is a method batch, not a whole-class compilation rate.
- Repaired: retain the started receiver, do the signed int multiplication before posting, and call the enum overload. Five frame/duration pairs, including overflow, and the STUDENT default matched [GuidePresenter](../../app/src/main/java/org/mimikko/launcher/GuidePresenter.java). The callback double records the delay and invokes immediately, not on an Android looper.
- Control with no body repair: [GuideActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.java) `a(Landroid/view/View;F)V` compared with the presenter's visibility, alpha and lift across 2,049 offsets from −1 to +1. Including +0.5 in the presenter's visible range failed the comparison as expected. The harness checks translation cancellation separately.

This protects the [guide port](first-run-recovery.md) against drift; it does not run Android, authenticate L1 behavior, license integration or generalize to arbitrary decompiler errors. Add further methods only with a reviewed exact descriptor, aliases, Smali decision and executable branch cases.

### Full guide class replay

Run `python -B tools/analysis/java-recovery.py guide-probe --classes` in the same trusted full checkout. This extends the original method check. It reads the indexed [presenter](../../reference/source/def/GuidePresenter.java) and [preference master](../../reference/source/def/LauncherInitMaster.java), then compiles their complete Java class bodies as nested classes inside a [host harness](../../tests/analysis/WholeGuide.java.in). It does not build their Android dependency closure.

[verified, targeted OpenJDK 21 host] Three isolated Java 8 compile stages: two constructor errors with the indexed names, two enum-cast errors after recovering type names from Smali `.source`, then no errors after the reviewed enum repair. A lexical token pass on those digest-pinned bodies preserves quoted strings and comments. It is not a general Java type resolver. Each compiled non-synthetic constructor and method must map back to its exact DEX identity, including parameter and return descriptors. The two owners supply 36 such members. The 37th Smali method is a synthetic media callback with no corresponding source declaration. Signature agreement does not mean all 36 methods were exercised.

[verified, L3 host model] [awr.ads, adv, onDestroy and x](../../archived/decoded/smali_classes3/def/awr.smali#L184) plus [aws](../../archived/decoded/smali_classes3/def/aws.smali#L81) compared with the real [candidate presenter](../../app/src/main/java/org/mimikko/launcher/GuidePresenter.java) and [GuideProfile](../../app/src/main/java/org/mimikko/launcher/GuideProfile.java). For 108 combinations (three names, three careers, three dates, two role choices, finish or cancel), the observed setter sequence matched the candidate's ordered editor changes. A completed candidate applied once; cancellation applied nothing. Reopening the resulting in-memory profile after changing locale and time zone selected guide or preparation as expected without editing the data. A scratch mutation writing false instead of true compiled but failed the replay. The [API double](../../tests/analysis/SharedPreferences.java.in) records ordered values only; no Android disk, scheduling, sound or role UI runs. The synthetic name and the 5,000 ms clock double are not an independent resource or latency measurement.

**M143.3, .6 and .7 retest (#40/#33).** [verified, host] L3 [confirmation](../../archived/decoded/smali_classes3/def/awl.smali#L56) and save both call adv. The pinned [formatter](../../archived/decoded/smali_classes3/def/bgs.smali#L338) uses a Date instant, current locale and default time zone. Switching from UTC to Los Angeles after choosing 2024-02-29 00:30 UTC yielded February 28 in the host replay; switching to Arabic digits changed the numeric representation. Candidate storage retained February 29 with ASCII digits. [FirstRun](../../app/src/main/java/org/mimikko/launcher/FirstRun.java) renders the selected calendar fields through a separate localized format. Preserve the civil date and existing profiles pending paired Android checks. Change locale or zone before confirmation, between confirmation and save, and after reopening; inspect the label and the stored value separately. No L1 behavior, migration requirement or approved deviation follows from a host discrepancy. Android NOT_RUN.

### M188 profile replay

Run `python -B tools/analysis/java-recovery.py profile-probe` with a JDK 17+ on PATH in a trusted full checkout. [ProfileProbe](../../tests/analysis/ProfileProbe.java.in) compiles against the real [launcher info](../../app/src/main/java/org/mimikko/launcher/LauncherInfo.java) and M143 writer, not an APK or a live service. No account, serialized profile, media or SDK is loaded. Exit 1 for a mismatched source, descriptor, compiler stage or replay; exit 2 for unavailable inputs or toolchain. Only aggregate counts are printed. As in the guide replay, input hashes pin both the reviewed Java and matching Smali. Treat hash changes as a request to re-review, not permission to repin automatically.

[verified, L3 host] Four complete types: [Career](../../archived/decoded/smali/com/mimikko/common/config/enums/Career.smali), [blw](../../archived/decoded/smali_classes3/def/blw.smali), [blz](../../archived/decoded/smali_classes3/def/blz.smali) and [UserInformation](../../archived/decoded/smali_classes2/com/mimikko/user/beans/UserInformation.smali). Nine additional method bodies: UserUtils `hn/ho/g(UserInformation)`, UserInfoPresenter `a/b` (six strings), `g(Date)`, `lj(String)`, DateUtils `a(Date,String)` and `ac(String,String)`. See the [profile evidence](launcher-user-info.md#evidence-and-limits). The presenter stops at submission. User storage, cache decoding, framework calls, resources, transport and logging are synthetic. In particular the harness counts a store request without assuming the database committed it. Member identity is not execution coverage.

- One invalid constructor declaration before repair, two incompatible enum casts after resolving the types, zero after applying the reviewed Career binding repair. Map `m203clone` to the actual covariant `clone()Lcom/mimikko/user/beans/UserInformation;`, not the synthetic Object bridge. The [shared verifier](../../tests/analysis/ProbeMembers.java.in) checks 84 distinct non-synthetic constructor/method descriptors, excluding class initialization.
- 216 combinations: three names × three roles × three dates × all eight edit masks. Compare guest hydration, equality and the dirty/finish-or-submit decision, changed date labels, and the local writer's round trip. Separate controls exercise cached precedence and consumption, clone-on-missing-birthday without changing the cached record, identity vs enum order, the forced-dirty flag and incompatible date representations. These do not exercise a network callback, SQL, device media or Android UI. No service response should be synthesized from local settings.

## 6. What this changes about the recommendation

`modernization-feasibility.md` §6 recommends against a full decompile-and-fix and gives three
reasons. This pass now has measurements for all three.

* **Resource identifiers.** The whole-table study (§3.5.1) completed the pinning test. Symbol generation for Java remains unresolved.
* **Source recovery.** File-level diagnostics cannot predict how many classes must be rewritten. The sample is stratified and dependencies can fail outside the selected files.
* **Integration.** The hybrid experiment supports a transition mechanism, not a runtime claim. [ADR 0008](../decisions/0008-reconstruction-route.md) selects upstream reuse, hybrid integration and selective source recovery.

## 7. Reproducing all of it

```bash
# 0. Environment. Both are needed: JAVA_HOME because the host's value is stale, and the SDK
#    because ANDROID_HOME points nowhere. local.properties (git-ignored) carries sdk.dir.
export JAVA_HOME=<jdk-17-or-newer>
export MIMIKKO_LOCAL_ARCHIVE=<local-archive>
export MIMIKKO_ANDROID_JAR=<sdk>/platforms/android-34/android.jar
export MIMIKKO_AAPT2=<sdk>/build-tools/35.0.0/aapt2.exe
export MIMIKKO_R8_JAR=<local-archive>/dependencies/toolchain/android-sdk/_dl/r8-8.5.35.jar
export MIMIKKO_APKTOOL_JAR=<local-archive>/dependencies/toolchain/apktool-2.9.3.jar
export GRADLE_USER_HOME=<the gradle cache that holds AGP 9.1.0>

cd experiments/gradle-recovery

# 1. Host record, and route A on the whole tree.
gradle --offline toolchainReport
python ../../tools/analysis/java-recovery.py census $MIMIKKO_LOCAL_ARCHIVE/decompiled \
    --phase parse --out reports/syntax-census.json --markdown reports/syntax-census.md

# 2. The four fixtures, in three classpath configurations.
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/route-a-census.ps1

# 3. The compilable rate over the stratified sample.
python scripts/select-sample.py --db $MIMIKKO_LOCAL_ARCHIVE/index/mimikko-index.sqlite \
    --decompiled $MIMIKKO_LOCAL_ARCHIVE/decompiled --out build/sample-classes.txt --per-stratum 60
#    ... then the two compile runs and compile-rate.py, as in section 3.4.

# 4. The Android Gradle plugin, offline.
gradle -PwithAgp -PagpVersion=9.1.0 :app:assembleDebug --offline

# 5. Route B and the visibility probe.
gradle --offline -Pr8Jar=$MIMIKKO_R8_JAR -PapktoolJar=$MIMIKKO_APKTOOL_JAR routeB

# 6. Resource-id drift and the stable-ids pin, on the five-resource subset.
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/resource-id-drift.ps1

# 6b. The whole table: 7,895 pinned ids, 2,353 compiled units, five links, entry-by-entry
#     reconciliation against both public.xml and the shipped resources.arsc.
gradle --offline pinResourceTable -Paapt2Exe=$MIMIKKO_AAPT2 -PandroidJar=$MIMIKKO_ANDROID_JAR

# 6c. The gate, on any APK. This is the acceptance check for the resource half.
gradle --offline reconcileResourceTable -Paapt2Exe=$MIMIKKO_AAPT2 \
    -Papk=build/resource-table/pinned-public.apk

# 7. Policy check before staging anything.
python ../../tools/verification/repo-hygiene.py
```

## 8. Results and open questions

| Question | Status |
|---|---|
| Does any of this behave correctly at run time? | `[unverified]` — no device, no emulator, no ART in this pass |
| Would the AGP-built APK run once the archived dex is merged into it? | `[unverified]` — the merge was demonstrated separately (§4); the two builds were not combined |
| Does a full stable-ids file for the 7,895 public resources pin every id? | **proven** — §3.5.1: 7,903 of 7,903 entries match the shipped `resources.arsc`, none added, missing or renumbered `[verified]` |
| Does the archived resource tree itself link under aapt2? | **yes** — §3.5.1: 2,353 compiled units, all 20 types, one link, exit 0 `[verified]` |
| Can aapt2 generate an `R` class for the shipped table? | `[verified]` no — 16 keyword-named resources make every symbol output abort (`attr/do`) |
| Can `:app:assembleDebug` produce a shipped-equal `resources.arsc`? | `[unverified]` — not runnable in this pass: the AGP 9.1.0 artifacts are absent from the Gradle cache. Independent blockers are measured (different resource package, `R` generation, no supported `--stable-ids` input); the `useStableIds` task input was not exercised |
| Is the true closure of one Activity larger than the 2,028 files that carry diagnostics? | `[unverified]` — the instrument records only files with diagnostics |
| Would the merged dex install and load on API 19 hardware? | `[unverified]` — nothing was installed |

## Sources

- `experiments/gradle-recovery/` — the project, its sixteen tasks, its eleven scripts and the
  generated `reports/` (`syntax-census.*`, `route-a-*`, `sample-*`, `compile-rate.md`,
  `recovered-compile.*`, `resource-table-reconciliation.*`).
- `experiments/gradle-recovery/app/build.gradle`, `settings.gradle` — the AGP module, the
  opt-in switch, the Kotlin mirror repository and the compile-only stub jar.
- `tools/analysis/java-recovery.py` — `census`, `compile`, `resources`, `stub`,
  `smali-method`, `repair`.
- `tools/build/verify-build.ps1` lines 1–66 — the entry-comparison rules and summary keys
  quoted in §4.
- `data/contracts/dependencies.json` — `first_party.blocks` and `generated_code`, the universe
  and the exclusion basis for the sample in §3.4.
- `archived/decoded/apktool.yml` lines 1–12 — `minSdkVersion: 19`, `targetSdkVersion: 28`,
  `versionName: 4.0.1`.
- `archived/decoded/AndroidManifest.xml` line 1 — `compileSdkVersion="28"`,
  `package="com.mimikko.mimmikkoui"`.
- `archived/decoded/res/values/strings.xml` entries `a`, `b`, `c` — the three names copied
  into the experiment's resource subset and used in the id-drift test.
- `<local-archive>/decompiled/` — 7,639 files; `def/afn.java:175` (the `"????"` literal),
  `com/mimikko/common/utils/PullXmlUtils.java:115` (the one surviving type defect),
  `com/mimikko/servant/activity/SDCardPermissionActivity.java:64` (the lambda shim).
- `<local-archive>/index/mimikko-index.sqlite` — class/field/method/reference tables behind
  `resources`, `stub`, `select-sample.py` and `shipped-ids.py`.
- `<local-archive>/baseline/archived.apk` — 4 dex files, 2,393 entries.
- `docs/research/modernization-feasibility.md` §3.1, §3.2, §6 — the claims about resource ids,
  `goto`s and the recommendation measured against here.
- `docs/decisions/0003-generated-decompiled-trees-stay-out-of-git.md` — why the fixtures are
  copied into a git-ignored directory instead of being committed.
- `docs/decisions/0008-reconstruction-route.md` — the chosen rebuild route, whose resource-id constraint §3.5
  narrows.
- `docs/development/tool-conventions.md` §2, §3, §5 — the CLI, path and exit-code contract
  `java-recovery.py` follows.
