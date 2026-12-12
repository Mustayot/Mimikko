# Modernization feasibility: source-ification

**Historical alternatives, not current instructions.** [ADR 0008](../decisions/0008-reconstruction-route.md) selected an upstream Launcher3 base and new first-party source after the [compile, resource and integration experiments](source-recovery-pipeline.md). The letters in this study differ from the ADR: here C means patching smali; there C means upstream reuse. The [legacy baseline](../development/legacy-implementation-policy.md) stays frozen.

Whether the decompiled Java can become a buildable Android project, what information
is lost for good, what the realistic options cost, and a recommendation. Also covers
the two platform constraints that bound any modernization: the 32-bit-only native
libraries and `minSdk 19` / `targetSdk 28`.

Pass date: 2026-12-12. Evidence tags per SPEC §5.

## 1. The question, stated precisely

"Source-ify" means: take the decompiled Java trees, plus `res/`, `assets/` and the
manifest, and end up with a Gradle project that produces a functionally equivalent APK
that a person or an agent can edit as ordinary Java. The alternative — and the status
quo — is editing smali and rebuilding with apktool.

The two are not on one continuum. They differ in *what kind of knowledge is required to
make a safe change*: smali keeps the program's true structure and loses only names;
decompiled Java keeps some names and loses some structure. Neither is complete.

## 2. What the workspace actually contains

| Asset | Quantity | Grade |
|---|---|---|
| jadx Java tree | 7,639 `.java` files under `<local>/decompiled/` | `[verified]` |
| shadow tree with class names rewritten | 7,639 `.java` files under `<local>/deobfuscated/` | `[verified]` |
| obfuscated-class Java files | 2,377 under `def/` | `[verified]` |
| class-name mapping rows | 4,219 (plus a 4,220-key `map` dict, one key being the empty string) | `[verified]` |
| smali | 16,160 files in 4 dex roots: 6,650 / 6,078 / 3,431 / 1 | `[verified]` |
| obfuscated classes | 4,219, of which 3,642 have a recoverable source name | `[reported]`, arithmetically consistent (3,642 + 577 = 4,219). A second, independent recomputation records 3,645 recovered / 574 unrecovered (`docs/research/deobfuscation.md`); the difference of three classes is unresolved `[unverified]` |
| prebuilt native libraries | 10 `.so` in 2 ABIs | `[verified]` |
| Android resource tree | 2,353 files under `archived/decoded/res/` | `[reported]` |
| Gradle project, `build.gradle`, SDK installation | **none** | `[verified]` |

## 3. Why the decompiled tree cannot be compiled

Not because of one dramatic defect — because of an accumulation. Measured over the
whole tree `[verified]`:

| Decompiler artefact | Measurement |
|---|---|
| `JADX WARN` markers | 3,584 occurrences spread across 744 files |
| `goto` statements | 470 occurrences across 101 files |
| `throw null` placeholders | 29 occurrences across 9 files |
| `UnsupportedOperationException` placeholders | 455 occurrences |
| the token `synthetic` | 3,305 occurrences |
| largest single file | `kotlin/collections/o.java`, 17,271 lines |

Six specific problems, in descending order of how much they cost:

### 3.1 Resource identifiers are hard-coded integers

This is the decisive one. The decompiled code does not reference `R.id.foo`; it
references integer constants emitted as `public static final int` fields inside the
obfuscated classes that used to be `R`. For example
`<local>/decompiled/com/mimikko/user/b.java:13` declares
`public static final int abc_fade_in = 2130771968;` — a value taken verbatim from the
shipped `resources.arsc`. `[verified]`

A Gradle build regenerates `resources.arsc` and reassigns every identifier. Every one
of those literals would then point at an arbitrary resource. The consequence is not a
compile error; it is silent misbehaviour — the exact failure class this project already
struggles with. Preserving the mapping would require either keeping the shipped
`resources.arsc` byte-for-byte (which a resource build will not do) or mechanically
rewriting thousands of call sites to symbolic references. `[inferred]` from the
verified literals plus standard aapt behaviour.

### 3.2 Control flow the decompiler could not structure

470 `goto`s and 101 affected files means the decompiler gave up on structuring those
methods. Each `goto` is a compile error in Java; each one has to be manually
re-structured into loops and labelled breaks. `[verified]`

### 3.3 Placeholder bodies

29 `throw null;` statements and 455 `UnsupportedOperationException` occurrences mark
code the decompiler could not recover at all. Some are legitimate (abstract stubs);
some hide real logic. Distinguishing them requires reading the smali. `[verified]` for
the counts, `[inferred]` for the consequences.

### 3.4 Synthetic and lambda class shapes

3,305 `synthetic` markers plus 83 files whose names contain `$` and 14 named
`$$Lambda$…`. Lambda bodies were compiled into hidden classes; jadx re-materialises
them as either inline lambdas or generated classes with names that are not valid Java
identifiers in a few cases. `[verified]`

### 3.5 Third-party surface has to be re-declared, not recompiled

The APK bundles at least: Kotlin stdlib and coroutines, OkHttp 3, Retrofit 2 with
RxJava2 adapters, Gson, RxJava2 + RxAndroid, requery (with `io.requery` code
generation), GreenDAO and its generator, AspectJ runtime, Glide, Lottie, an
`mp4parser` fork, `skin.support` (a third-party skinning library), LeakCanary-era
helpers, `com.alipay`, `com.tencent` (Bugly, WeChat/QQ SDK, TBS/X5 WebView),
`com.umeng`, Ping++, Sina Weibo SDK, AMap location, and `jp.live2d` 2.x. All of it is
in the decompiled tree as ordinary-looking Java that will not compile without matching
dependency versions. `[verified]` for the package presence, `[inferred]` for the
version-matching effort.

Re-declaring dependencies means resolving versions that existed in 2018–2020, several
of which are no longer published on public repositories in those exact versions.

### 3.6 No build metadata

There is no `build.gradle`, no `settings.gradle`, no `gradle.properties`, no merged
manifest, and no record of the original compiler, Kotlin version, or annotation
processor configuration. `assertj`, `javax.annotation`, and similar compile-time-only
dependencies are referenced from the code but absent from the APK, so they cannot even
be identified from the artefact. `[verified]`

### 3.7 A concrete demonstration of the trap

While scanning the tree this pass, a recursive read failed on
`<local>/decompiled/def/aux.java` with "path does not exist" although the file is
present — `aux` is a DOS reserved device name and Win32 path APIs cannot open it. Two
such files exist (one per tree). `[verified]`. Any build script that walks these trees
on Windows hits this immediately and, worse, may silently skip the file. The only safe
workaround is to rename the file *and* every reference to it, which changes program
semantics that SPEC §4.6 forbids changing.

## 4. What identifier information is irrecoverably lost

| Information | Status |
|---|---|
| Method names | **100% lost.** ProGuard renamed every method to short names in `def/`. The original names are not in the DEX, not in `LineNumberTable`, not in any string constant. Only a few survive where they are part of a public API contract (framework overrides, annotations, `SerializedName` values). `[reported]` — and structurally certain, because the obfuscation removed them before the DEX was written. |
| Field names | **100% lost**, same reasoning. `[reported]` |
| Local variable names | lost (no `LocalVariableTable` in a release build) `[reported]` |
| Class names | **86.3% recovered** — 3,642 of 4,219 have a usable `.source` value (a second pass reports 3,645/4,219 `[unverified]` discrepancy of 3); 577 do not, broken down as 237 `lambda`, 92 Kotlin-file classes, 63 empty, 51 Kotlin multi-file facades, 10 `package-info.java`, 124 anonymous/`R`/`BuildConfig`. `[reported]` from `<local>/historical/research/deobfuscation/反混淆交付自检报告.md`, which re-read all 4,219 `.source` attributes and reports 3,642/3,642 matches. |
| Original package structure | partially lost — `def/` was one flat obfuscated package; the shadow tree deliberately keeps the `def.` prefix rather than inventing a hierarchy `[reported]` |
| Comments, generics at call sites, `@Nullable`-style intent | lost, except where annotations survived into the DEX `[inferred]` |
| Resource *names* (`@string/foo`) | lost — the shipped `resources.arsc` retains only obfuscated short names plus string values `[verified]` (decoded resource files are named `res/…/a.xml`, `b.xml`, …) |

The consequence that matters for this project: **a change cannot be described by name.**
"Fix the nickname refresh" is only expressible as "change the body of the private method
at `myservant/b.smali:3933`". That is exactly the property source-ification is supposed
to restore, and it is the property that cannot be restored by any amount of work.

## 5. Options

### Option A — strangler reconstruction, module by module

Keep the APK. For one functional area at a time, extract the bytecode of that area into
readable Java, understand it, rewrite it as real Java in a small library, then splice
the rebuilt class back into the dex (or call into it from smali). Everything else stays
a black box.

- Scope control: the project's real change surface is *small*. Twelve smali files carry
  every modification the project has ever made (`docs/research/patch-history-and-defects.md` §4).
  A source-ified version of those twelve plus the data-layer bean package would cover
  the entire practical change surface. `[verified]` for the twelve; `[inferred]` for
  "enough".
- The beans are already readable: `com/mimikko/servant/beans/*.java` survived
  unobfuscated, 22 files, field names and serialisation keys intact `[verified]`.
- Cost: still requires the class-splicing machinery, which has never been exercised
  (zero new `.smali` files ever added — `[verified]`).

### Option B — full decompile-and-fix

Fix all 7,639 files until they compile against re-declared dependencies, then rebuild
with Gradle.

- Cost drivers: 3,584 decompiler warnings, 470 `goto`s, 455 unsupported operations,
  thousands of hard-coded resource IDs, ~25 third-party libraries to pin at
  2018–2020 versions, and a complete absence of build metadata.
- Benefit: after that work you own a real project. Every subsequent change is ordinary
  Java — which is precisely what the project says it needs for agent-driven
  development with review-by-result.
- Risk: the work is unbounded. "Almost compiles" is not a milestone; the last 100
  errors are typically the ones with no reference answer, because the original source
  no longer exists anywhere.

### Option C — stay in smali (status quo, plus discipline)

- Cost: already paid. The build chain reproduces the frozen baseline byte-for-byte
  except the signature `[verified]` (`docs/research/version-lineage.md` §4.4).
- Weakness: every edit is hand-written bytecode; verification is behavioural only; the
  toolchain has a demonstrated silent-failure mode (the stale-`classes3.dex` incident
  that produced four broken releases, `docs/research/patch-history-and-defects.md` §D4).

### 5.1 Comparison

| | A strangler | B full source | C smali |
|---|---|---|---|
| Time to first useful change | short | long | zero |
| Coverage of the change surface | high (12 files) | complete | complete |
| Readability for review | high for touched modules | high | very low |
| Risk of silent semantic drift | medium | high | medium |
| Reversible | yes, per module | no, one-way | yes |
| Needs new tooling that has never run | yes (class splicing) | yes (whole Gradle build) | no |
| Restores name knowledge | partial | no — names are gone either way | no |

Note the last row. **Source-ification does not restore the lost identifier information.**
It restores *structure* and *editability*. A reviewer looking at
`private static void a(...)` in decompiled Java still cannot tell what it does without
reading the body. This is the single most important point in the cost/benefit argument,
and it is the reason a full decompile-and-fix does not deliver what the project
actually wants.

## 6. Historical recommendation (superseded)

The original recommendation was to reject B, keep C for immediate patch work and use A selectively. It assumed the patch set defined the scope. The [product vision](../product/vision.md) instead covers the whole launcher and companion, so neither the old patch surface nor an asset viewer bounds the work.

Original reasoning:

1. The project's real change surface is twelve smali files. Source-ifying 7,639 files
   to make twelve files comfortable is a 600:1 effort ratio. `[verified]` for the
   twelve, `[inferred]` for the ratio's significance.
2. Option B's central deliverable — readable, name-bearing code — is not achievable.
   Method and field names are gone at the byte level; no decompiler, and no amount of
   manual repair, can recover them. What Option B buys is *compile-ability*, not
   *legibility*. `[verified]` structurally.
3. The resource-ID problem (§3.1) means even a compiling rebuild would not be
   behaviourally equivalent without a systematic identifier strategy. That strategy is
   the actual project, and it is bigger than the decompilation.
4. If the project ever wants a genuinely maintainable future, the honest path is not
   source-ifying this APK — it is writing a new, small application that consumes the
   same assets. The assets are the durable value: 9 cubism-2 model outfits, 290 voice
   clips, 404 scripted lines, Lottie animations, the whole resource tree. `[verified]`
   for the asset inventory; the rest is the lead's call.

## 7. Platform constraints as modernization blockers

### 7.1 The 32-bit native library constraint

`<local>/dependencies/lib/` contains exactly two ABI directories and ten `.so` files
`[verified]`:

```
lib/armeabi-v7a/  libBugly.so  libpingpp.so  librsjni.so  libRSSupport.so  libweibosdkcore.so
lib/x86/          libBugly.so  libpingpp.so  librsjni.so  libRSSupport.so  libweibosdkcore.so
```

There is no `arm64-v8a` and no `x86_64` directory. `[verified]`

**There is no Live2D native library in this APK** — the Live2D engine is the pure-Java
Cubism 2.x SDK (`jp.live2d.*` classes in the decompiled tree: `Live2D`, `ALive2DModel`,
`EyeBlinkMotion`, `PhysicsHair`, and a `motion` subpackage) `[verified]`. So the
relationship between the 32-bit-only libraries and the Live2D engine is: **none.** The
ten `.so` files belong to crash reporting (Bugly), payment (Ping++), the RenderScript
JNI bridge (`librsjni`, `libRSSupport`) and the Weibo SDK. Library attribution was
re-verified by ASCII scan of all ten files for the strings `Bugly`, `pingpp`,
`RenderScript`, `rsjni` and `weibo`; none contains `sqlite`, `requery` or `Live2D`
`[verified]`. This settles an open
question from prior material — the constraint does not touch rendering at all; it only
touches analytics, payments and an unused RenderScript bridge. `[verified]`

Practical consequences `[inferred]`:

- A device with only 64-bit ABI support cannot install the APK at all. On such devices
  the install fails at the ABI filter, before any code runs.
- On devices with a 32-bit compatibility layer the APK installs and runs; prior work
  recorded one successful install on a modern device `[reported]`.
- Supplying `arm64-v8a` builds of those four third-party libraries is not possible from
  this artefact — there is no native source, and the libraries are third-party.
- Dropping the libraries is not a maintenance-free option either: the payment and
  crash-reporting SDK Java layers reference them, so removal means removing or stubbing
  those SDKs, which is a code change with non-obvious reach.
- For the smali-rebuild strategy, this constraint is *inherited and unchanged*. It
  becomes a modernization blocker only if the plan is "run on new hardware".

### 7.2 `minSdk 19` / `targetSdk 28`

Both values are `[verified]` in `archived/decoded/apktool.yml`; the shipped manifest
was compiled with `compileSdkVersion=28` `[verified]`.

Consequences of keeping `targetSdk 28` `[inferred]` from documented platform policy:

- No scoped storage enforcement (Android 10+), so the app's heavy
  `WRITE_EXTERNAL_STORAGE` usage keeps working.
- No mandatory foreground-service types (Android 14+), so its long-running
  `BootstrapService` / `ServantControllerService` keep working unchanged.
- No `POST_NOTIFICATIONS` runtime permission requirement (Android 13+), so its
  notification-listener-based features keep working.
- Background activity-launch restrictions (Android 10+) and background start
  restrictions on some OEM builds still apply and are the main practical friction.
- Package-visibility filtering (Android 11+) does not apply at `targetSdk 28`, which is
  precisely why the launcher can enumerate installed apps without
  `<queries>` declarations.

Raising `targetSdk` is therefore not an isolated edit: scoped storage alone would break
the wallpaper, skin, album and model-extraction paths, all of which write to external
storage by absolute path. It would be a rewrite of the file layer, on top of the
storage of decompiled-but-unnameable code described in §4. `[inferred]`

`minSdk 19` is not a blocker in itself — it only means the code avoids newer APIs and
that some dependencies are pinned to old versions. `[inferred]`

### 7.3 Net effect on the modernization decision

The two platform constraints do not make source-ification harder in a way that changes
the recommendation; they make *any* forward-looking modernization harder. A source-ified
project would inherit both constraints verbatim — there is nothing in the decompiled
tree that would let a rebuild target a 64-bit-only device or a modern `targetSdk`. The
constraints live in the artefact, not in the development format. `[inferred]`

## 8. What would change this recommendation

- If someone produced native sources for the four third-party libraries, the ABI
  blocker would move from "impossible" to "expensive", and a rebuild path becomes
  interesting.
- If the goal changed from "keep this desktop app alive" to "build a live-2D desktop
  pet", the correct starting point is a new application using the extracted assets, and
  this entire document becomes moot. `[inferred]`
- If a change surface grew past roughly a hundred methods, per-module strangler work
  would stop being the cheap option and the calculus would need redoing. `[inferred]`

## Sources

- `<repo>/<local>/decompiled/` (7,639 `.java`; `def/` 2,377; `com/mimikko/servant/beans/` 22 files)
- `<repo>/<local>/decompiled/com/mimikko/servant/beans/RewardInfo.java`
- `<repo>/<local>/decompiled/com/mimikko/user/b.java` (`:13` onward)
- `<repo>/<local>/decompiled/def/zt.java`
- `<repo>/<local>/deobfuscated/` (7,639 `.java`)
- `<repo>/archived/decoded/apktool.yml`, `<local>/dependencies/lib/**`, `archived/decoded/AndroidManifest.xml`
- `<repo>/<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip`
- `<repo>/<local>/historical/research/deobfuscation/反混淆交付自检报告.md` (`deobfuscation delivery self-check`, §2.1–§2.3)
- `<repo>/<local>/historical/research/deobfuscation/name_map.json` (`map` 4,220 keys, `rows` 4,219, `bad` 233)
- `<repo>/<local>/historical/research/deobfuscation/01_类名索引_全量.md` (`full class-name index`)
- `<repo>/<local>/historical/research/architecture/00_总纲与阅读指南.md` (`reading guide`, dex counts)
- `<repo>/<local>/historical/docs-planning/README_v19_改造可行性.md` (`v19 modification feasibility`, §2, §6 Q4)
- `<repo>/<local>/historical/docs-planning/工程现状报告_给高级模型.md` (`engineering status report`, §2, §7)
- `<repo>/<local>/historical/docs-development/交接文档_给下一个AI.md` (`handover document`, appendix C)
- `_inventory/report-mimikko.txt` (file counts, reserved basenames)
- Scratch: `<local>/_scratch/B2/` (jadx artefact counters, name_map probe)
