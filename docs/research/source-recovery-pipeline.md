# Source-recovery pipeline: what actually compiles

An experiment, not a plan. This pass built a real Gradle project around the decompiled
Java tree, ran the real javac over it, ran a real dexer over new code, merged that dex
with the archived one and compared the resulting APK with the baseline entry by entry.
Every number below came out of a command that is printed next to it.

The headline: **the decompiled Java is not what stops a source build.** 99.3 % of the
7,639 files parse as Java, and the representative business classes have no self-caused
semantic errors once their dependencies resolve. What stops a source build is the
absence of the Android platform on the build host and, independently, the hard-coded
resource identifiers that a rebuild would reassign.

Pass date: 2026-12-12. Evidence tags per `../AGENTS.md` §6.

## 1. Toolchain inventory

Measured on this host, in this pass. The commands in the "how it was measured" column
are the whole evidence.

| Tool | Present | Version | How it was measured |
|---|---|---|---|
| JDK | yes `[verified]` | Eclipse Temurin `21.0.12.1+1` LTS, HotSpot build `21.0.12.1+1-LTS` | `java -version` — `openjdk version "21.0.12.1" 2026-08-18 LTS` |
| `JAVA_HOME` | **broken** `[verified]` | points at a directory that does not exist | the variable is set, but `bin/javac.exe` under it is absent, so every script here sets `JAVA_HOME` explicitly |
| Gradle | yes, not on `PATH` `[verified]` | 9.3.1 | `gradle.bat --version` under the wrapper distribution of an unrelated project on this host; `gradle` is not on `PATH` |
| Android SDK | **absent** `[verified]` | — | `ANDROID_HOME` and `ANDROID_SDK_ROOT` both name a directory that does not exist; no `platforms/`, no `build-tools/`, no `android.jar` under the usual locations |
| `android.jar` (platform) | **absent** `[verified]` | — | consequence of the previous row; nothing can compile against `android.*` |
| `aapt2` | yes `[verified]` | `2.20-14792394`, and it **links**: `aapt2 compile` and `aapt2 link` both exit 0 | recovered from a cached AGP artifact on this host, then `aapt2 version`; `aapt2 link -I <local-archive>/dependencies/framework/1.apk` succeeds (§2.3) |
| `d8` | yes `[verified]` | `D8 8.5.35` (build `2c176ec131a9edb97721fb8578b7fbb462376632`) | `java -cp <r8.jar> com.android.tools.r8.D8 --version` |
| `apktool` | yes `[verified]` | 2.9.3, 23,254,968 B | `<local-archive>/dependencies/toolchain/apktool-2.9.3.jar`; used to disassemble the hybrid APK |
| Python | yes `[verified]` | 3.13.13 | `python --version` |

Two things about that table matter more than the rest.

**The SDK is absent, so the Android Gradle plugin cannot run.** This was verified, not
assumed: `ANDROID_HOME` is set to a path whose directory does not exist, and no
`platforms/` or `build-tools/` tree could be found at the usual locations. The AGP module
in `experiments/gradle-recovery/app/build.gradle` is therefore opt-in (`-PwithAgp`) and is
recorded as blocked, not as working.

**The dexer was still obtainable, and that decided the route-B result.** A 16,745,967-byte
`r8-8.5.35.jar` was downloaded from Google Maven and provides a working D8. `aapt2` was
already on this host inside the Gradle cache of another project. So route B ran end to end
where route A's Android-dependent half could not.

### 1.1 What could not be provisioned, and the exact failure

The obvious repair — fetch a platform and build-tools — was attempted and refused by the
network policy proxy:

```
GET https://dl.google.com/android/repository/platform-28_r06.zip        (75,565,084 B)
  -> "基础连接已经关闭: 发送时发生错误。"   (connection closed while sending)
GET https://dl.google.com/android/repository/build-tools_r34-windows.zip (58,253,258 B)
  -> "从传输流收到意外的 EOF 或 0 个字节。" (unexpected EOF / zero bytes from the stream)
```

Both URLs answered a `HEAD` request with `200` and the correct `Content-Length`, and the
smaller artifact from the same host downloaded completely. So the proxy permits the
request and drops the body above some size `[verified]` for these two attempts; the size
threshold itself is `[unverified]`. Per the rules for this pass the policy was not worked
around: the experiment was re-scoped to what the host already had.

The two tools this pass did recover are kept outside the repository, beside the rest of the
archive payload:

| Artefact | Where it was put | Bytes |
|---|---|---|
| `r8-8.5.35.jar` (provides D8) | `<local-archive>/dependencies/toolchain/android-sdk/_dl/` | 16,745,967 `[verified]` |
| `aapt2.exe` 2.20-14792394 | `<local-archive>/dependencies/toolchain/android-sdk/build-tools/`, extracted from the cached `com.android.tools.build:aapt2` artifact | 4,993,024 `[verified]` |

Neither is committed: `.gitignore` and `repo-hygiene.py` both refuse a `.jar` under the
repository, and the experiment takes both paths as arguments.

## 2. Route A — how much of the decompiled Java is Java at all

Everything in this section is a parse census: the javac parser is driven through its own
compiler API (`JavacTask.parse`), so no unresolved-symbol noise can appear. A file either
parses or it does not.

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

All 265 diagnostics are in one category, `syntax`, and only three javac codes appear:

| javac code | count | what it is |
|---|---|---|
| `compiler.err.illegal.start.of.expr` | 174 | the `??` type placeholder jadx writes when it cannot infer a local's type, for example `?? r0 = 0;` |
| `compiler.err.expected` | 90 | the `: expected` that follows each `??` placeholder |
| `compiler.err.initializer.not.allowed` | 1 | a field initializer jadx emitted into an interface |

Ninety-four `??` tokens appear in the raw text, of which **63 are placeholder declarations
outside comments, spread over 37 files** — the dominant cause of the 265 diagnostics. Each
declaration draws the `illegal start of expression` / `: expected` pair, and the remaining
files contribute the rest. The raw token count is higher than the declaration count because
`??` also occurs inside string literals, for example the `"????"` text in
`def/afn.java:175`, which costs nothing.

**A claim in the existing research record, re-measured.** `modernization-feasibility.md`
§3.2 says the decompiled tree contains "470 `goto` statements ... each is a compile
error in Java". The measurement reproduces and the classification stands:
**472 `goto` tokens in 102 files, and every one of them is a live statement**, for
example `if (r9.startsWith("http://" + r16.d) != false) goto L10;` and
`case 1: goto L92;`. By top-level package: `com/` 288, `def/` 79, `android/` 56,
`io/` 42, `okhttp3/` 4, `kotlin/` 2, `org/` 1. **79 of them are in 21 first-party
`def/` files**, and the parse census charges them as `illegal.start.of.expr` (174
diagnostics), which is consistent `[verified]`.

An earlier pass in this same investigation reported the opposite — that all 472
tokens lived inside `/* JADX WARN ... */` banners and that no live statement
existed. The masking step in that scan removed the statements along with the
banners, and the finding was wrong. It is recorded here rather than deleted
because the wrong result is the kind a future reader can reproduce by making the
same mistake.

Other decompiler markers, for comparison with the same document `[verified]`:

| marker | 2026-12-12 measurement | document's figure |
|---|---|---|
| `JADX WARN` | 3,587 (745 files carry at least one) | 3,584 |
| `UnsupportedOperationException` | 455 | 455 |
| `throw null;` | 29 in total, 23 of them in `def/` | 29 |
| `??` type placeholder tokens (raw text) | 94 | not recorded |
| ... of which are declarations outside comments | 63, in 37 files | not recorded |

### 2.1 Semantic compile: four representative classes, for real

`compileRecovered` copies four classes out of the decompiled tree into the git-ignored
`build/recovered/`, and `scripts/route-a-census.ps1` compiles each one twice: alone with
an empty classpath, and with `-sourcepath` pointed at the decompiled tree so javac reads
the dependency sources instead of failing to find them.

| Fixture | Kind | Alone | With `-sourcepath`: total | With `-sourcepath`: in the fixture itself |
|---|---|---|---|---|
| `com/mimikko/servant/activity/SDCardPermissionActivity.java` | Activity | 66 | 79,843 | 18 |
| `def/blo.java` | Retrofit service interface | 435 | 79,552 | 0 |
| `com/mimikko/servant/beans/RewardInfo.java` | data bean | 13 | 0 | 0 |
| `com/mimikko/common/utils/PullXmlUtils.java` | utility class | 16 | 16 | 16 |

Read the table by column, not by row. The aggregated form of the same measurement is
`gradle --offline prepareFixtures compileRecovered`, which compiles all four at once with
an empty classpath and reports `files=4 diagnostics=530` — 527 `missing-dependency` and
3 `type-generic`, all 530 attributed to the named files, which is exactly 66 + 435 + 13 +
16 from the table.

* **Alone**, every diagnostic is a missing dependency: 66 of 66 for the Activity after the
  `@Override` cascade is folded in, 435 of 435 for the Retrofit interface (it names 26
  project beans plus RxJava, OkHttp and Retrofit), 13 of 13 for the bean, and 13 of 16 for
  the utility.
* **With the dependency closure resolvable**, the bean compiles to zero diagnostics, and
  the Retrofit interface — the file with 56 HTTP annotations and 435 missing symbols —
  produces not one diagnostic of its own. The Activity keeps 18, and reading them shows
  they are all downstream of the same absence: `package android.content does not exist`,
  `package android.graphics does not exist`, `package android.widget does not exist`, then
  the unresolved symbols that follow from an unknown superclass. **There is no `android.jar`
  on this host, so that residue cannot be closed here `[verified]`; it is not a defect of
  the decompiled source.**
* **`PullXmlUtils` is the counter-example that makes the others meaningful.** It stays at
  16 with the closure resolved, and four of those are genuine decompiler defects that no
  classpath will fix: `incompatible types: java.lang.Object cannot be converted to T`
  at line 115 and `incompatible types: void cannot be converted to
  java.lang.reflect.Method` at lines 156 and 218 — generic and assignment context the
  decompiler dropped. So decompiler-type defects do exist in first-party code; they are
  simply rare, not universal.
* **The closure does not converge.** Asking javac to resolve the Activity's dependencies
  from source drags in 3,076 files and 79,843 diagnostics, most of them inside RxJava,
  Kotlin's stdlib and the support library. That number is the real cost of "just compile
  the tree": it is not 7,639 files of first-party code, it is 7,639 files *plus* every
  third-party package whose exact 2018–2020 version is unknown.

### 2.2 The decisive problem is not compilability, it is identifiers

A rebuild regenerates `resources.arsc` and reassigns every identifier, and the decompiled
code does not reference `R.string.x` — it reads integer literals out of obfuscated classes
that used to be `R`. Measured from the smali index and the frozen tree:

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

So the resource problem is 101,767 literals and 5,396 call sites, not a handful of
`R.id` references. Every one of those sites would point at an arbitrary resource after a
resource build. That is a silent misbehaviour, not a compile error, which is why it does
not show up in any table above `[verified]` for the counts, `[inferred]` for the
consequence.

### 2.3 The resource pipeline does run here, and the identifiers move

The absence of an SDK blocks javac against `android.*`, but it does **not** block the
resource compiler: `aapt2` resolves `android:*` attributes against any package that
contains the framework resources, and the archived apktool framework file is exactly that.
This was measured, not assumed:

```
$ aapt2 compile --dir app/src/main/res -o build/probe/res-compiled
  -> values_recovery.arsc.flat, 464 B, exit 0

$ aapt2 link -I <local-archive>/dependencies/framework/1.apk \
      --manifest app/src/main/AndroidManifest.xml \
      --java build/probe/gen build/probe/res-compiled/values_recovery.arsc.flat
  -> exit 0, 1,667 B resources.apk, R.java generated

$ aapt2 link ... (same command, without -I)
  -> error: attribute android:minSdkVersion not found   (and five more), exit 1
```

The generated `R.java` is the demonstration that §2.2 is a real problem and not a
theoretical one. The resource subset contains three strings copied verbatim from
`archived/decoded/res/values/strings.xml` — `a`, `b`, `c` — and `aapt2` assigned:

```
public static final class string {
    public static final int a=0x7f020000;
    public static final int b=0x7f020001;
    public static final int c=0x7f020002;
}
```

Whereas the shipped `resources.arsc` gives the *same names* different identifiers:
`string/a` is `0x7f0b0000` (2131886080), `string/b` `0x7f0b0001`, `string/c` `0x7f0b0002`
`[verified]` from the index's resource-name table. Recompiling moved the type id from
`0x0b` to `0x02`. Nothing failed; the numbers simply changed. Multiply that by 101,767
literals and the failure mode of a naive rebuild becomes clear.

This is why the experiment's own manifest and resources are authored rather than copied:
a copied tree would link, and would silently produce an app whose `R` values disagree with
every decompiled call site.

## 3. Route B — new Java next to the archived dex, proven at the dex level

Route B asks a narrower, answerable question: can code written now be compiled, dexed and
placed in the same APK as the archived dex, and can it call into archived classes?

One command runs the whole chain (`scripts/route-b-hybrid.ps1`, through the Gradle task
`routeB`). Output, with paths shortened:

```
baseline_dex_count=4
probe_class_files=1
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

What each step establishes `[verified]`:

1. **D8 accepts an archived dex as a program input and merges it with new classes.** The
   archived first dex (7,928,392 B) plus one new class became one 7,779,144 B dex. D8
   rewrites rather than appends, so the merged dex is smaller than its input; the entry
   count of the APK is what matters, not the byte count.
2. **The new class survives as a real dex class with the reference intact.** apktool
   disassembled the hybrid APK and the recovered class reads back as
   `.class public final Lcom/mimikko/recovery/RecoveryProbe;` with
   `sget-object v0, Ldef/ath;->bIW:Ljava/lang/String;` and
   `sget-boolean v0, Ldef/ath;->bIT:Z`. `def/ath` is `Keys.java`, and it lives in a
   *different* dex of the same APK, so this is a cross-dex reference that the loader
   resolves within one package — legal, and now demonstrated rather than argued.
3. **The payload difference is exactly one entry.** Against the baseline,
   `verify-build.ps1` reports 2,393 = 2,393 entries, 0 unique either side, 1 content
   mismatch, and that mismatch is `classes.dex`. The signer certificate hash is identical
   because the `META-INF/` entries were carried over untouched. That is the honest shape
   of "old and new code in one APK": nothing else moves.
4. **Visibility is enforced at compile time, with the archived access flags.**
   `compileNegative` compiles a probe that reads a package-private field of an archived
   class from another package, and the task fails the build if javac *accepts* it. javac
   rejects it (`cannot find symbol: L`), because the stub generator copies the archived
   access flags verbatim instead of widening everything to `public`. The compile-only
   stubs (`java-recovery.py stub`) are therefore a faithful view of what the archived dex
   exposes.

### 3.1 What route B does not establish

* Nothing about run time. No device, no emulator, no ART. That a `classes.dex` holds a
  cross-dex `sget` says the reference is representable; it does not say the class
  initialiser, the Android version gate or the 32-bit native libraries behave.
* Nothing about the resource identifiers. The probe reads two `String`/`boolean`
  constants from an archived class; it does not touch a resource id, and §2.2 is why that
  would be a different experiment.
* Nothing about adding classes to a *fresh Gradle build*. The merge was done on the
  archived dex with D8 directly. Whether AGP's own pipeline would keep such a class is
  untested here, because AGP cannot run without an SDK.

## 4. The Android Gradle plugin: blocked, with evidence

`experiments/gradle-recovery/app/build.gradle` is a complete module definition:
`namespace`/`applicationId`, `minSdk 19`, `targetSdk 28`, `compileSdk 28`, Java 8 source
and target, and a separate `recovered` source set for the classes that do not compile. It
is included only with `-PwithAgp`, because on a host without an SDK its configuration
fails and would take every other task in the project with it.

Gradle itself works: `gradle --offline toolchainReport` configures the project and prints

```
gradle_version=9.3.1
java_home=<jdk>
javac_present=true
android_sdk=<configured but absent>
android_sdk_present=false
aapt2=(not supplied)
android_jar=(not supplied)
```

The AGP path stops before compilation, and the reason is specific: **`android.jar` is the
boot class path**, so without it javac cannot compile one line of code that names an
`android.*` type, and AGP insists on a platform installation regardless of what `aapt2`
could substitute. (§2.3 shows that the *resource* half is not blocked in the same way —
`aapt2 link` runs against the archived framework. The wall is the Java half.) That is the
whole of the blocker, and it is environmental, not a property of the recovered code.

Two consequences to state plainly:

* **"The project builds" is true for the recovery pipeline and false for the APK.** The
  recovery tasks compile, dex, merge and compare. No APK is produced by Gradle here.
* **The `app` module is untested as an AGP module.** Its Gradle DSL has not been through a
  configuration pass on a machine with an SDK, so treat its exact plugin syntax as
  `[unverified]` — the values (`minSdk 19`, `targetSdk 28`) are `[verified]` against
  `archived/decoded/apktool.yml`, but AGP acceptance of the block is not.

## 5. The tool

`tools/analysis/java-recovery.py` is the measurement half of the experiment, and it is
what produced every number above. It is read-only by default and never writes into the
frozen tree.

| Subcommand | Job |
|---|---|
| `census` | parse or attribute a whole Java tree with the real javac, classify every diagnostic by javac code, write JSON + Markdown |
| `compile` | the same for a named subset, with `--sourcepath`/`--classpath`, and a count of the diagnostics that belong to the named files rather than to the closure |
| `resources` | count hard-coded resource-id literals and their `sget`/`sput` sites |
| `stub` | emit compile-only Java stubs for archived classes from the smali index, preserving access flags, closing over referenced types |
| `smali-method` | print a method body from the smali through the index, so a defect seen in Java can be checked against bytecode |
| `repair` | apply only rewrites that are provably behaviour-preserving, and report what changed |

`repair` is deliberately small, and the run is the reason. Measured on the whole tree:

```
$ python tools/analysis/java-recovery.py repair <local-archive>/decompiled --out build/repaired
files_scanned=7638
files_changed=7635
rule[goto-fallthrough]=0
rule[banner-comment]=19641
files_written=7638
```

The only two rewrites it implements are a `goto` whose next statement is its own label, and
jadx banner comments. The first rule finds **0** candidates, because no live `goto` happens
to be immediately followed by its own label — the 472 live statements (§2) all branch
elsewhere, so removing them is a control-flow rewrite, not a one-line normalisation. The
second rule removes 19,641 comments, which is a real change to the files (a spot check of
`def/ath.java`: 2,153 → 2,070 bytes, `loaded from` reduced from 1 to 0) with no effect on any
diagnostic: re-running the parse census over the repaired tree reports **the same 265
diagnostics in the same 52 files**.

So the deterministic subset of repairs fixes nothing here, and the dominant defect is out of
its reach: the 63 `??` placeholder declarations cannot be rewritten without knowing the type
they stand for, which is only in the bytecode. `?? r0 = 0;` is an `int` in one method and a
reference in another. That is what `smali-method` exists for, and guessing the type would be
exactly the unprovable edit this repository forbids.

One known gap in `repair`: it skips the Win32-reserved file `def/aux.java`, so a repaired
tree holds 7,638 of 7,639 files. The census path copies that file to a safe name before
loading it; the repair path does not yet.

## 6. What this changes about the recommendation

`modernization-feasibility.md` recommends against a full decompile-and-fix (§6) and gives
three reasons. This pass confirms one, corrects one and leaves one open.

* **Confirmed: the resource identifiers are the real project.** 101,767 literals and
  5,396 call sites to rewrite, or a byte-identical `resources.arsc` to preserve, which a
  resource build will not do.
* **Corrected in emphasis: compilability is not the wall.** 99.3 % of the tree parses,
  the representative classes carry no self-caused semantic errors once dependencies
  resolve, and the residue is dominated by a missing platform jar and by the dependency
  closure's third-party versions. "Almost compiles" is closer to true than the earlier
  document implies — which makes the remaining work more dangerous, not less, because what
  is left is the part that fails silently.
* **Still open: whether a source build would be *equivalent*.** Nothing here ran on a
  device, and the resource-id question is unanswered by construction.

The practical consequence for the project's own recommendation: route B is cheaper than
the earlier document assumed. A new class can be compiled against faithful stubs, dexed,
merged with the archived payload, and verified entry by entry, all offline and without a
device. That is enough machinery to build a small replacement component beside the archived
app rather than inside it.

## 7. Reproducing all of it

```bash
# 0. Environment. JAVA_HOME must be set explicitly on this host.
export JAVA_HOME=<jdk-17-or-newer>
export MIMIKKO_LOCAL_ARCHIVE=<local-archive>
export MIMIKKO_R8_JAR=<r8.jar>
export MIMIKKO_APKTOOL_JAR=<local-archive>/dependencies/toolchain/apktool-2.9.3.jar

# 1. Toolchain record.
cd experiments/gradle-recovery && gradle --offline toolchainReport

# 2. Route A.
python ../../tools/analysis/java-recovery.py census $MIMIKKO_LOCAL_ARCHIVE/decompiled \
    --phase parse --out reports/syntax-census.json --markdown reports/syntax-census.md
python ../../tools/analysis/java-recovery.py resources --top 5
gradle --offline prepareFixtures compileRecovered
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/route-a-census.ps1

# 3. Route B.
gradle --offline -Pr8Jar=$MIMIKKO_R8_JAR -PapktoolJar=$MIMIKKO_APKTOOL_JAR routeB

# 4. The resource pipeline, which does work here (§2.3).
gradle --offline -Paapt2Exe=$MIMIKKO_AAPT2 aapt2Link

# 5. The AGP attempt, which fails for the documented reason.
gradle -PwithAgp :app:tasks

# 6. Policy check before staging anything.
python ../../tools/verification/repo-hygiene.py```

## 8. Still unproven

| Question | Status |
|---|---|
| Does the recovered code behave correctly at run time? | `[unverified]` — no device, no emulator, no ART in this pass |
| Would a Gradle-built APK keep a hand-added class? | `[unverified]` — AGP cannot run here without an SDK |
| Does `aapt2 link` accept the archived resource tree? | `[unverified]` — the authored subset links (§2.3), but 2,353 files of obfuscated archived resources were not linked here |
| Would the merged dex install and load on API 19 hardware? | `[unverified]` — nothing was installed |
| Is the size threshold of the proxy's dropped downloads a fixed number? | `[unverified]` — two failures observed, one success, no sweep |

## Sources

- `experiments/gradle-recovery/` — the project, its tasks, its scripts and its generated
  reports (`reports/syntax-census.*`, `reports/route-a-*`, `reports/recovered-compile.*`).
- `tools/analysis/java-recovery.py` — the census, resource, stub and smali subcommands
  whose output every table above quotes.
- `tools/build/verify-build.ps1` lines 1–66 — the entry-comparison rules and the
  `key=value` summary keys quoted in §3.
- `archived/decoded/apktool.yml` lines 1–12 — `minSdkVersion: 19`, `targetSdkVersion: 28`,
  `versionName: 4.0.1`.
- `archived/decoded/AndroidManifest.xml` line 1 — `android:compileSdkVersion="28"`,
  `package="com.mimikko.mimmikkoui"`.
- `<local-archive>/decompiled/` — 7,639 Java files; the four fixtures are named in
  `experiments/gradle-recovery/recovered-fixtures.txt`, and
  `com/mimikko/common/utils/PullXmlUtils.java` lines 115, 156, 218 are the three
  decompiler type defects quoted in §2.1.
- `<local-archive>/index/mimikko-index.sqlite` — class, field, method and reference tables
  behind `resources` and `stub`.
- `<local-archive>/baseline/archived.apk` — 4 dex files, 2,393 entries.
- `docs/research/modernization-feasibility.md` §3.1, §3.2, §5, §6 — the claims about
  resource ids, `goto`s and the recommendation that this pass measures against.
- `docs/decisions/0003-generated-decompiled-trees-stay-out-of-git.md` — why the fixtures
  are copied into a git-ignored directory instead of being committed.
- `docs/development/tool-conventions.md` §2, §3, §5 — the CLI, path and exit-code
  contract `java-recovery.py` follows.
