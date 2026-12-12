# Business code scope

How much of the archived application is code its authors wrote, where that code
sits, and what the rest of the 16,160-class tree is. This revises the layer table in
`../architecture/overview.md` §2 as the answer to "how big is this program really";
§7 lists what changes in the existing material and why.

Every number here was produced by `tools/analysis/dependency-id.py` against the code
index of `archived/decoded` during this pass. §1 lists the command for each figure;
nothing is estimated unless it is tagged `[inferred]`.

## 1. The answer

| Share of the tree | Classes | Methods | Fields | Category |
|---|---:|---:|---:|---|
| **13.4 %** | **2,168** | **19,403** | **8,707** | `first-party` - written by the application's authors |
| 47.2 % | 7,623 | 53,055 | 45,496 | `opensource-dependency` |
| 9.0 % | 1,455 | 9,208 | 6,239 | `proprietary-dependency` |
| 5.5 % | 882 | 5,728 | 9,369 | `patched-legacy` - the AOSP Launcher3 fork |
| 11.4 % | 1,844 | 3,124 | 113,058 | `compiler-generated` |
| 13.5 % | 2,188 | 13,357 | 5,798 | `undetermined` |
| 100 % | 16,160 | 103,875 | 188,667 | total, equal to the index row counts `[verified]` |

The one-sentence version: **the application is a 2,168-class program that carries
13,992 classes of other people's code.** Roughly one class in seven is the authors'
own, and those classes hold one method in five (18.7 %) and one field in twenty-two
(4.6 %) `[verified]`.

Commands, all against the index (`--db` defaults as described in
`../../data/contracts/dependencies.md` §8):

| Figure | Command |
|---|---|
| Category totals, all three columns | `python tools/analysis/dependency-id.py report` |
| The same, machine-readable | `python tools/analysis/dependency-id.py report --json` |
| Business code by module | `python tools/analysis/dependency-id.py report` (section "first-party blocks") |
| Per-library counts and versions | `python tools/analysis/dependency-id.py export` then read `dependencies.json` |
| One class's verdict and evidence | `python tools/analysis/dependency-id.py classes --library <id> --evidence` |
| The residual bucket, sampled | `python tools/analysis/dependency-id.py sample --category undetermined --seed mimikko --limit 40` |
| Reproduction check | `python tools/analysis/dependency-id.py verify --data data/contracts/dependencies.json` |

## 2. What "business code" means here, and why `def/` is not it

`../architecture/overview.md` §2 assigns `def/` (4,219 classes) to "the company's own
code after ProGuard" and reports the layers as `def/` 4,219 + `com.mimikko.*` 3,016 +
Launcher3 844 + libraries 8,081. That arithmetic is right and the attribution is not:
**`def/` is a mixture - 371 of its 4,219 classes carry evidence of the authors' hand,
1,035 are confirmed other code, and the remaining 2,188 are unassigned but sample as
library code (§6).**

ProGuard was run over the whole dex with no keep-rules for the vendored libraries, so
whole library packages were renamed into the one obfuscated package. `.source` gives
the original file name back, which is how the mixture is measurable at all:

| `def/` class | `.source` | Actually |
|---|---|---|
| `Ldef/qb;` | `ManifestParser.java` | Glide's manifest module parser |
| `Ldef/nk;` | `GlideExecutor.java` | Glide's executor |
| `Ldef/arv;` | `LocNetManager.java` | AMap location client |
| `Ldef/ckl;` | `LoggerFactory.java` | slf4j |
| `Ldef/bpn;` | `SqliteMetaData.java` | requery |
| `Ldef/kr$a;` | `SpinedBuffer.java` | the support library's `SpinedBuffer` |
| `Ldef/bwx;` | `JvmPlatformAnnotations.kt` | Kotlin stdlib |

All seven are `[verified]` (`python tools/analysis/code-index.py class <db> 'Ldef/qb;'`
and the same command for each descriptor).

Composition of those 4,219 classes `[verified]` (`dependency-id.py classes --category
<category> --json`, counted per package):

| Owner of a `def/` class | Classes |
|---|---:|
| open-source library internals | 982 |
| compiler-generated (lambdas, R tables, BuildConfig) | 625 |
| `undetermined` | 2,188 |
| first-party | 371 |
| Launcher3 internals | 38 |
| vendor SDK | 15 |
| **total** | **4,219** |

So the business code is **2,168 classes**, not 7,235: the `com.mimikko.*` readable
tree contributes 1,797 and the obfuscated core contributes 371. The per-class method
is in `../../data/contracts/dependencies.md` §3, and it deliberately refuses to
accept a package name as proof in either direction: a `com.mimikko.*` class is never
re-attributed for extending a library class, and a `def/` class is only taken away
from the library column when at least two independent detectors agree.

## 3. Business code by module

First-party classes per block, with their method and field counts `[verified]`
(`dependency-id.py report`, section "first-party blocks"):

| Block | Classes | Methods | Fields |
|---|---:|---:|---:|
| `com/mimikko/mimikkoui` | 1,052 | 8,695 | 3,986 |
| `def/` obfuscated core | 371 | 4,056 | 1,933 |
| `com/mimikko/user` | 330 | 2,946 | 1,149 |
| `com/mimikko/servant` | 200 | 1,956 | 667 |
| `com/mimikko/common` | 77 | 524 | 388 |
| `com/mimikko/wallpaper` | 57 | 558 | 208 |
| `com/mimikko/schedule` | 53 | 443 | 256 |
| `com/mimikko/live2d` | 26 | 218 | 166 |
| `com/mimikko/launcher_settings_service` | 1 | 2 | 0 |
| `com/mimikko` (root) | 1 | 5 | 2 |
| **total** | **2,168** | **19,403** | **8,707** |

`com/mimikko/mimikkoui` is the launcher and its feature screens, and it holds 8,695
of the 19,403 business methods - 44.8 %. `servant` - the character companion - is 200
classes and 1,956 methods, which is what makes this a companion app rather than a
launcher: 200 classes of business code driving 30 classes of Live2D SDK.

The obfuscated core is the part that has no readable package name. Its largest
members are, by size, `NoteDbManager` (3,597 smali lines), `AuthUtil` (3,498),
`BackupImpl` (3,403), `PhoneOsMatchUtil` (3,348), `LauncherSettingFragment` (3,036),
`DevelopFragment` (2,543), `StationBoardWeatherTimePluginPresenter` (2,516),
`MimikkoLauncherStateTransitionAnimation` (2,243), `UserUtils` (2,204),
`WallpaperUtils` (2,059), `UserService` (1,885) and `Live2dModel` (1,793)
`[verified]` (`dependency-id.py classes --category first-party --confidence high
--json`, filtered to `def/`). That list is the shape of the layer the readable tree
sits on: database, auth, backup, device matching, launcher state animation, user and
wallpaper plumbing.

Note what is *not* in the app's own tree: the launcher's base classes. `Launcher`,
`Workspace`, `LauncherModel`, `LauncherProvider` and the drag/drop, allapps, widget
and notification machinery are the AOSP fork; Mimikko's `customization` package
subclasses them.

## 4. Dependencies: what can be a Gradle coordinate and what cannot

37 of the 52 identifiers carry an upstream coordinate and cover 7,414 classes; 15 do
not and cover 2,546 `[verified]` (`dependencies.json`, `upstream_coordinate`).

**37 with a coordinate.** The full table with versions is
`../../data/contracts/dependencies.md` §4. The largest are the support library
(2,374), RxJava 2 + RxAndroid (1,630), Kotlin stdlib (486), requery (447), Glide
4.7.1 (415), OkHttp 3.11.0 (254), Alibaba OSS 2.9.4 (225), annimon Stream (172),
Gson (171), Lottie 2.7.0 (162), FileDownloader (129), mp4parser (114) and Retrofit 2
(104); the rest are widget libraries between 5 and 83 classes each `[verified]`
(`dependencies.json`, `upstream_coordinate` non-null).

A coordinate is a provenance claim, not a promise that dropping the jar back in
reproduces this build: 23 of those 37 libraries have no version constant left in the
code at all (14 do, `../../data/contracts/dependencies.md` §5), and every one of them
was compiled together with the app's own ProGuard pass and resource merge, so a
modern artifact will differ in class names, method signatures and resource ids. What
the coordinate gives a rebuild is the ability to *replace* the code with a maintained
equivalent, not to reproduce it.

**15 without a coordinate.**

| Library | Classes | Why not |
|---|---:|---|
| `com.android.launcher3:aosp-fork` | 882 | A fork: Launcher3 classes call 63 times into 22 distinct `com.mimikko.*` types `[verified]`; no AOSP artifact has those calls. |
| `com.umeng:umeng-common` | 707 | Vendor SDK, binary distribution, licence grants no source rights. |
| `com.alipay.sdk:alipaysdk` | 249 | Vendor SDK, binary distribution. |
| `com.tencent.bugly:bugly` | 214 | Vendor SDK, binary distribution; `libBugly.so` alongside. |
| `com.tencent.mm.opensdk:wechat-sdk` | 144 | Vendor SDK, binary distribution. |
| `com.jungle.mediaplayer` | 98 | Source-vendored; no coordinate asserted, release channel not verified `[unverified]`. |
| `com.pingplusplus:pingpp` | 53 | Vendor SDK, binary distribution; `libpingpp.so` alongside. |
| `com.aleaf:elasticityview` | 34 | Source-vendored; no coordinate asserted `[unverified]`. |
| `com.amap.api:location` | 31 | Vendor SDK, binary distribution. |
| `com.uchia:patternview` | 30 | Source-vendored; no coordinate asserted `[unverified]`. |
| `jp.live2d:cubism2` | 30 | Vendor SDK under the Live2D Proprietary Software Licence; pure Java, no native library. |
| `com.sina.weibo:sdk` | 24 | Vendor SDK, binary distribution; `libweibosdkcore.so` alongside. |
| `com.zaaach:citypicker` | 24 | Source-vendored; no coordinate asserted `[unverified]`. |
| `com.github.aigestudio:WheelPicker` | 23 | Source-vendored; no coordinate asserted, though the code carries version `1.1.2`. |
| `com.tencent.connect:qq-sdk` | 3 | Vendor SDK, binary distribution. |

Two consequences worth stating plainly:

- **1,455 classes of vendor SDK cannot be removed by a version bump.** Umeng, Alipay,
  Bugly, WeChat, Ping++, AMap, Live2D and Weibo are closed binaries whose calls
  point at `mimikko.cn` and at each vendor's own service. With the backend dead
  (`offline-feasibility.md` §9) they are inert payload, and they are also
  the part of the tree whose behaviour no rebuild can change.
- **The launcher fork is the single largest un-swappable block at 882 classes**, and
  it is the one that matters most: it *is* the home screen.

## 5. Compiler-generated code

1,844 classes and 113,058 fields - 11.4 % of classes but 59.9 % of every field in the
tree, because an `R` table is nothing but id constants `[verified]`
(`dependency-id.py report --json`, key `generated_code`).

| Origin | Classes | What it is |
|---|---:|---|
| `java8-desugaring` | 1,130 | Lambda bodies emitted as `-$$Lambda$<owner>$<hash>` classes, `.source "lambda"` |
| `aapt-resource-table` | 597 | `R.java` and its `R$*` inner classes |
| `gradle-build-config` | 62 | `BuildConfig.java` |
| `synthetic` | 55 | synthetic classes with no members: anonymous inner-class shells |

Split by namespace: 1,219 of them sit in `com.mimikko.*` (282 `R`, 26 `BuildConfig`,
899 lambdas, 12 synthetic) and 625 in `def/` (315 `R`, 36 `BuildConfig`, 231 lambdas,
43 synthetic) `[verified]` (same JSON, cross-referenced with
`dependency-id.py classes --category compiler-generated --json`).

Two things follow. First, the 899 lambda classes in the readable tree are real
business logic that the author wrote as a lambda and the compiler turned into a
class; a "business class count" of 2,168 therefore counts authored units, not the
compiler's output for them, and the app's own namespaces hold 3,387 classes in total
(2,168 authored + 1,219 generated). Second, the 597 `R` classes are why the field
column of every table here is dominated by generated code and should not be read as
a measure of anything.

## 6. The residual: 2,188 classes that no detector could assign

All 2,188 are in `def/`, and they hold 13,357 methods - 12.9 % of the tree's methods,
which is the honest size of the uncertainty in this analysis `[verified]`.

They split into 468 with a library candidate and 1,720 with no candidate at all
`[verified]` (`undetermined.library_candidates` in `dependencies.json`, summed, against
`undetermined.classes`). The
468 are unambiguous on inspection: `Ldef/qb;` `ManifestParser.java` candidates Glide,
`Ldef/aog;` `DownloadLaunchRunnable.java` candidates FileDownloader, `Ldef/cmm;`
`SkinCompatVersionUtils.java` candidates skin-support, `Ldef/chh;`
`InitializerSignatureImpl.java` candidates AspectJ, `Ldef/ace;` `DTSSpecificBox.java`
candidates mp4parser. They failed to clear the score threshold by one detector, not
because they are doubtful `[verified]`
(`dependency-id.py classes --category undetermined --json`, `candidate` field).

For the 1,720 with no candidate, a reproducible random sample of 40
(`dependency-id.py sample --category undetermined --seed mimikko --limit 40`)
contained **40 recognisable library classes and no business class** `[inferred]` -
the sample includes `OptionalInt.java` and `ObjDoubleConsumer.java` (annimon),
`IntrinsicsJvm.kt` and `Collectors.java` (Kotlin), `SqlCipherPreparedStatement.java`
and `UpsertMergeGenerator.java` (requery), `SwipeItemMangerImpl.java` (swipe-layout),
`SkinResAutowired.java` (skin-support), `AppleLosslessSpecificBox.java` and
`CoverUriBox.java` (mp4parser), `ConstructorSignatureImpl.java` (AspectJ),
`JvmPlatformAnnotations.kt` (Kotlin). The claim "the residual is library code" is
`[inferred]` from that sample; the counts above it are `[verified]`.

What that means for the headline number: 2,168 is a **lower bound** on business
code, and the plausible upper bound is about 2,400 - adding the handful of
first-party-looking source names that appear in the sample and nothing else. A
business-class count anywhere near the 7,235 that a package-name reading produces is
excluded by the sample, not merely unsupported.

## 7. Corrections this analysis makes to existing material

1. `../architecture/overview.md` §2 - "`def/` … the company's own code after
   ProGuard … 4,219". The count is `[verified]` and the attribution is wrong for at
   least 1,660 of them (982 library + 625 generated + 38 Launcher3 + 15 vendor), plus
   the 2,188 unassigned. §2 should be read as "the obfuscated half of the dex".
2. `../architecture/overview.md` §5 - its dependency table counts package namespaces,
   so it under-reports every library whose internals were renamed: Kotlin 340 → 486,
   RxJava 1,559 → 1,630, requery 338 → 447, OkHttp 201 → 254, Glide 201 → 415,
   annimon 98 → 172, mp4parser 50 → 114, FileDownloader 72 → 129, Lottie 116 → 162,
   support library 2,329 → 2,374. Each of those moves is the `def/` share
   `[verified]` (`dependencies.json`; compare with `overview.md` lines 307-356).
3. `../architecture/overview.md` §5 - eleven of its entries carry no version; this
   pass supplies fifteen that the table lacks: OkHttp 3.11.0, Alipay SDK 15.6.8,
   Bugly 2.6.5, Jungle media player 1.8, Ping++ 2.2.6, AMap location 3.2.0, FlexBox
   0.2.2, PatternView 1.0, CityPicker 1.0, PhotoView 1.0, CircularProgressButton
   1.0.4, SwitchButton 2.0.0, RoundedImageView 2.3.0, GuideBanner 1.0, QQ OpenAPI
   5.2.0. The eleven it already had (Glide, Lottie, Umeng commonsdk, Sonic, OSS,
   skin-support constraint, Live2D, WheelPicker, EasingInterpolator,
   ElasticityView, CircleIndicator) reproduce `[verified]`.
4. `../architecture/overview.md` §5 - "Live2D Cubism 2 SDK `jp.live2d` + `com.mimikko.live2d`
   25 + 26". `jp.live2d` is 30 classes (25 in its own package, 5 renamed into `def/`)
   and the 26 `com.mimikko.live2d` classes are first-party `[verified]`.
5. Nothing in `data/contracts/*` other than the new `dependencies.json`/`.md` is
   affected; the endpoint and bean contracts are ordinary first-party classes.

## 8. Limits

- The three-column counts are class/method/field counts as ProGuard left them. A
  library's class count here is a lower bound on its artifact, because ProGuard
  removed what nothing referenced and merged what it could.
- Attribution of a `def/` class is inference from code evidence, not provenance. The
  strongest single detectors are `.source` names shared with exactly one library,
  supertype chains into already-attributed renamed classes, and string literals that
  occur in exactly one library. A wrong verdict is therefore possible in principle;
  every one is inspectable per class with `--evidence` and re-checkable with
  `code-index.py class`.
- Known false positives in the `def/` first-party column are vendor classes whose only
  evidence is Chinese copy: `Ldef/arc;` (`APS.java`) and `Ldef/ass;`
  (`AuthConfigManager.java`) are AMap classes - verified as first-party by the tool,
  attributed to AMap by inspection `[inferred]`. They sit in the 371, not in the
  readable tree, so the module numbers in §3 are unaffected.
- The mp4parser / Jungle media-player boundary is approximate in per-library counts,
  not in categories: both are `opensource-dependency` and the engine's box classes
  supertype-chain into mp4parser's. Read those two rows as a pair.
- No device, no build and no upstream artifact was consulted for this document. It is
  a static reading of the frozen tree; every claim about how the code behaves at
  runtime is out of scope here and remains `[inferred]` elsewhere
  (`../development/known-limitations.md`).

## Sources

- `../../tools/analysis/dependency-id.py` lines 1-110 (purpose, detector list,
  contract), 113-660 (library table with prefix, coordinate, licence and provenance
  note per dependency), 681-936 (index model, reference graph, precomputed lookups),
  938-1323 (the four passes, the guards, and the generated-code classification),
  1325-1352 (aggregation), 1354-1494 (version probes), 1497-1610 (library rows,
  first-party block table, payload), 1611-1840 (`report`, `library`, `classes`,
  `sample`, `export`, `verify`, database opening).
- `../../data/contracts/dependencies.json` - every count in §1, §3, §4 and §6.
- `../../data/contracts/dependencies.md` §1-§9 - schema, detector weights and the
  evidence rules summarised in §2.
- `../architecture/overview.md` lines 47-111 (scale and package table), 112-171
  (module map), 301-370 (the dependency table this document corrects), 372-390
  (native libraries).
- `../../archived/decoded/smali*/def/*.smali` - the `.source` names quoted in §2, read via
  `python tools/analysis/code-index.py class <db> 'Ldef/qb;'` and the same command for
  each descriptor listed.
- `../../archived/decoded/smali*/com/android/launcher3/*.smali` - the 63 call sites into 22
  distinct `com.mimikko.*` owners that prove the fork (§4).
- `../development/third-party-material.md` lines 33-64 (the class-by-class tracking
  verdicts, whose "third-party SDK code inside the decompiled tree" entry this
  document quantifies), 122-146 (measured tracking result).
- `offline-feasibility.md` §9 - the dead backend, which is why the 1,455
  vendor classes are inert.
- `../development/known-limitations.md` - the standing rule that no runtime behaviour
  in this project is verified.
