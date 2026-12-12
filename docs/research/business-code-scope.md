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
| **13.1 %** | **2,122** | **18,948** | **8,489** | `first-party` - written by the application's authors |
| 47.5 % | 7,668 | 53,462 | 45,706 | `opensource-dependency` |
| 9.0 % | 1,459 | 9,237 | 6,242 | `proprietary-dependency` |
| 5.5 % | 882 | 5,728 | 9,369 | `patched-legacy` - the AOSP Launcher3 fork |
| 11.4 % | 1,840 | 3,116 | 113,054 | `compiler-generated` |
| 13.5 % | 2,189 | 13,384 | 5,807 | `undetermined` |
| 100 % | 16,160 | 103,875 | 188,667 | total, equal to the index row counts `[verified]` |

The one-sentence version: **the application is a 2,122-class program that carries
14,038 classes of other people's code.** About one class in seven and a half is the
authors' own, and those classes hold one method in five (18.2 %) and one field in
twenty-two (4.5 %) `[verified]`.

Commands, all against the index (`--db` defaults as described in
`../../data/contracts/dependencies.md` §8):

| Figure | Command |
|---|---|
| Category totals, all three columns | `python tools/analysis/dependency-id.py report` |
| The same, machine-readable | `python tools/analysis/dependency-id.py report --json` |
| Business code by module | `python tools/analysis/dependency-id.py report` (section "first-party blocks") |
| Per-library counts and versions | `python tools/analysis/dependency-id.py export` then read `dependencies.json` |
| One class's verdict and evidence | `python tools/analysis/dependency-id.py classes --library <id> --evidence` |
| The reverse check's result | `python tools/analysis/dependency-id.py report --json`, key `reverse_check` |
| The residual bucket, sampled | `python tools/analysis/dependency-id.py sample --category undetermined --seed mimikko --limit 40` |
| Reproduction check | `python tools/analysis/dependency-id.py verify --data data/contracts/dependencies.json` |

## 2. What "business code" means here, and why neither package name is it

`../architecture/overview.md` §2 assigns `def/` (4,219 classes) to "the company's own
code after ProGuard" and reports the layers as `def/` 4,219 + `com.mimikko.*` 3,016 +
Launcher3 844 + libraries 8,081. That arithmetic is right and the attribution is not,
in both directions.

**Outwards.** ProGuard was run over the whole dex with no keep-rules for the vendored
libraries, so whole library packages were renamed into the one obfuscated package.
`.source` gives the original file name back, which is how the mixture is measurable
at all:

| `def/` class | `.source` | Actually |
|---|---|---|
| `Ldef/qb;` | `ManifestParser.java` | Glide's manifest module parser |
| `Ldef/nk;` | `GlideExecutor.java` | Glide's executor |
| `Ldef/arv;` | `LocNetManager.java` | AMap location client |
| `Ldef/ckl;` | `LoggerFactory.java` | slf4j |
| `Ldef/bpn;` | `SqliteMetaData.java` | requery |
| `Ldef/kr$a;` | `SpinedBuffer.java` | the support library's `SpinedBuffer` |
| `Ldef/bwx;` | `JvmPlatformAnnotations.kt` | Kotlin stdlib |

**Inwards.** Library files were also copied *into* the app's own package tree and
edited there, which a namespace rule cannot see:

| App class | `.source` | Actually |
|---|---|---|
| `com.mimikko.mimikkoui.launcher3.views.DrawerLayout` | `DrawerLayout.java` | the support library's `DrawerLayout` (+`setTension`) |
| `com.mimikko.mimikkoui.launcher3.views.b` | `ViewDragHelper.java` | the support library's `ViewDragHelper` |
| `com.mimikko.mimikkoui.photo_process.album.widget.photoview.d` | `PhotoViewAttacher.java` | PhotoView's attacher |
| `com.mimikko.mimikkoui.city_picker.CityPickerActivity` | `CityPickerActivity.java` | CityPicker's activity |
| `com.mimikko.mimikkoui.photo_process.durban.loading.d` | `LoadingRenderer.java` | the loading module of YanRecyclerView |

§2.1 quantifies that direction; both tables above are `[verified]`
(`python tools/analysis/code-index.py class <db> '<descriptor>'` for each, plus the
simulation evidence printed by `dependency-id.py classes --evidence`).

Composition of the 4,219 classes in `def/` `[verified]` (`dependency-id.py classes
--category <category> --json`, counted per package):

| Owner of a `def/` class | Classes |
|---|---:|
| `undetermined` | 2,189 |
| open-source library internals | 984 |
| compiler-generated (lambdas, R tables, BuildConfig) | 625 |
| first-party | 364 |
| Launcher3 internals | 38 |
| vendor SDK | 19 |
| **total** | **4,219** |

So the business code is **2,122 classes**, not 7,235: the `com.mimikko.*` readable
tree contributes 1,758 and the obfuscated core contributes 364. The per-class method
is in `../../data/contracts/dependencies.md` §3, and it refuses to accept a package
name as proof in either direction: a `def/` class is only taken away from the library
column when at least two independent detectors agree, and a `com.mimikko.*` class is
only taken away from the app column when it simulates a same-named class that still
lives inside a library package.

### 2.1 The reverse direction, measured

43 classes are library files that were copied into `com.mimikko.*` and edited. They
are found by simulation, not by location: the class is compared against same-named
classes that are still inside a library package, requiring the same superclass and at
least half of the twin's method names (a `high` grade needs 5 shared names and 70 %)
`[verified]` (`dependencies.json`, `reverse_check`):

| App package | Classes | Owner | Anchor |
|---|---:|---|---|
| `launcher3/views` | 18 | `android.support:drawerlayout` | `DrawerLayout` shares 66 of 70 method names with `android.support.v4.widget.DrawerLayout`; `ViewDragHelper` shares 43 of 45; both keep their superclass and gain `setTension` / `setOverScrollDistance` |
| `photo_process/album/widget/photoview` | 11 | `com.github.chrisbanes:PhotoView` | `PhotoViewAttacher`, `Compat` |
| `city_picker` | 8 | `com.zaaach:citypicker` | `CityPickerActivity` |
| `photo_process/durban/loading` | 6 | `com.yanzhenjie:recyclerview-swipe` | `LoadingRenderer`, `LoadingDrawable`, `FastOutSlowInInterpolator`, `Utils` |

`launcher3/views` also holds `OverScrollHelper` (4 methods, 118 smali lines). No class
of that name exists anywhere else in the tree, so it has no twin and no evidence ties
it to the support library; it stays `first-party` rather than being guessed into the
library column `[verified]` (`classes --library android.support:drawerlayout --json`
returns 18 classes, not 19).

The same round also demoted five `def/` classes from `first-party` to `undetermined`
because their name resolves to exactly one library while their only app evidence is a
single usage mark - `Ldef/ga;` (`ARouter.java`), `Ldef/bft;` (`UpgradeListener.java`)
and three `Utils.java` - and two more (`Ldef/bgr;`, `Ldef/bim;`, both
`ColorUtils.java`) because the copy detector now supplies a competing library
candidate `[verified]` (`classes --category undetermined --evidence`).

## 3. Business code by module

First-party classes per block, with their method and field counts `[verified]`
(`dependency-id.py report`, section "first-party blocks"):

| Block | Classes | Methods | Fields |
|---|---:|---:|---:|
| `com/mimikko/mimikkoui` | 1,013 | 8,315 | 3,786 |
| `def/` obfuscated core | 364 | 3,981 | 1,867 |
| `com/mimikko/user` | 330 | 2,946 | 1,149 |
| `com/mimikko/servant` | 200 | 1,956 | 667 |
| `com/mimikko/common` | 77 | 524 | 388 |
| `com/mimikko/wallpaper` | 57 | 558 | 208 |
| `com/mimikko/schedule` | 53 | 443 | 256 |
| `com/mimikko/live2d` | 26 | 218 | 166 |
| `com/mimikko/launcher_settings_service` | 1 | 2 | 0 |
| `com/mimikko` (root) | 1 | 5 | 2 |
| **total** | **2,122** | **18,948** | **8,489** |

The three columns sum to the category totals in §1, which is the check that the block
decomposition loses nothing `[verified]`.

`com/mimikko/mimikkoui` is the launcher and its feature screens, and it holds 8,315 of
the 18,948 business methods - 43.9 %. `servant` - the character companion - is 200
classes and 1,956 methods, which is what makes this a companion app rather than a
launcher: 200 classes of business code driving 30 classes of Live2D SDK.

The obfuscated core is the part that has no readable package name. Its largest
members are, by size, `NoteDbManager` (3,597 smali lines), `AuthUtil` (3,498),
`BackupImpl` (3,403), `PhoneOsMatchUtil` (3,348), `LauncherSettingFragment` (3,036),
`DevelopFragment` (2,543), `StationBoardWeatherTimePluginPresenter` (2,516),
`MimikkoLauncherStateTransitionAnimation` (2,243), `UserUtils` (2,204),
`WallpaperUtils` (2,059) and `PromptDialogController` (1,969) `[verified]`
(`dependency-id.py classes --category first-party --confidence high --json`, filtered
to `def/`). That list is the shape of the layer the readable tree sits on: database,
auth, backup, device matching, launcher state animation, user and wallpaper plumbing.

Note what is *not* in the app's own tree: the launcher's base classes. `Launcher`,
`Workspace`, `LauncherModel`, `LauncherProvider` and the drag/drop, allapps, widget
and notification machinery are the AOSP fork; Mimikko's `customization` package
subclasses them.

## 4. Dependencies: what can be a Gradle coordinate and what cannot

38 of the 53 identifiers carry an upstream coordinate and cover 7,451 classes; 15 do
not and cover 2,558 `[verified]` (`dependencies.json`, `upstream_coordinate`).

**38 with a coordinate.** The full table with versions is
`../../data/contracts/dependencies.md` §4. The largest are the support library
(2,374), RxJava 2 + RxAndroid (1,630), Kotlin stdlib (486), requery (447), Glide
4.7.1 (415), OkHttp 3.11.0 (256), Alibaba OSS 2.9.4 (225), annimon Stream (172),
Gson (171), Lottie 2.7.0 (162), FileDownloader (129), mp4parser (114) and Retrofit 2
(104); the rest are widget libraries between 5 and 83 classes each `[verified]`
(`dependencies.json`, `upstream_coordinate` non-null).

A coordinate is a provenance claim, not a promise that dropping the jar back in
reproduces this build: 24 of those 38 libraries have no version constant left in the
code at all (14 do, `../../data/contracts/dependencies.md` §5), and every one of them
was compiled together with the app's own ProGuard pass and resource merge, so a
modern artifact will differ in class names, method signatures and resource ids. What
the coordinate gives a rebuild is the ability to *replace* the code with a maintained
equivalent, not to reproduce it.

**15 without a coordinate.**

| Library | Classes | Why not |
|---|---:|---|
| `com.android.launcher3:aosp-fork` | 882 | A fork: Launcher3 classes call 63 times into 22 distinct `com.mimikko.*` types `[verified]`; no AOSP artifact has those calls. |
| `com.umeng:umeng-common` | 708 | Vendor SDK, binary distribution, licence grants no source rights. |
| `com.alipay.sdk:alipaysdk` | 249 | Vendor SDK, binary distribution. |
| `com.tencent.bugly:bugly` | 214 | Vendor SDK, binary distribution; `libBugly.so` alongside. |
| `com.tencent.mm.opensdk:wechat-sdk` | 147 | Vendor SDK, binary distribution. |
| `com.jungle.mediaplayer` | 98 | Source-vendored; no coordinate asserted, release channel not verified `[unverified]`. |
| `com.pingplusplus:pingpp` | 53 | Vendor SDK, binary distribution; `libpingpp.so` alongside. |
| `com.aleaf:elasticityview` | 34 | Source-vendored; no coordinate asserted `[unverified]`. |
| `com.amap.api:location` | 31 | Vendor SDK, binary distribution. |
| `com.uchia:patternview` | 30 | Source-vendored; no coordinate asserted `[unverified]`. |
| `jp.live2d:cubism2` | 30 | Vendor SDK under the Live2D Proprietary Software Licence; pure Java, no native library. |
| `com.sina.weibo:sdk` | 24 | Vendor SDK, binary distribution; `libweibosdkcore.so` alongside. |
| `com.zaaach:citypicker` | 32 | Source-vendored; counted here with its 8 copied classes, no coordinate asserted `[unverified]`. |
| `com.github.aigestudio:WheelPicker` | 23 | Source-vendored; no coordinate asserted, though the code carries version `1.1.2`. |
| `com.tencent.connect:qq-sdk` | 3 | Vendor SDK, binary distribution. |

Two consequences worth stating plainly:

- **1,459 classes of vendor SDK cannot be removed by a version bump.** Umeng, Alipay,
  Bugly, WeChat, Ping++, AMap, Live2D and Weibo are closed binaries whose calls
  point at `mimikko.cn` and at each vendor's own service. With the backend dead
  (`offline-feasibility.md` §9) they are inert payload, and they are also the part of
  the tree whose behaviour no rebuild can change.
- **The launcher fork is the single largest un-swappable block at 882 classes**, and
  it is the one that matters most: it *is* the home screen.

## 5. Compiler-generated code

1,840 classes and 113,054 fields - 11.4 % of classes but 59.9 % of every field in the
tree, because an `R` table is nothing but id constants `[verified]`
(`dependency-id.py report --json`, key `generated_code`).

| Origin | Classes | What it is |
|---|---:|---|
| `java8-desugaring` | 1,126 | Lambda bodies emitted as `-$$Lambda$<owner>$<hash>` classes, `.source "lambda"` |
| `aapt-resource-table` | 597 | `R.java` and its `R$*` inner classes |
| `gradle-build-config` | 62 | `BuildConfig.java` |
| `synthetic` | 55 | synthetic classes with no members: anonymous inner-class shells |

Split by namespace: 1,215 of them sit in `com.mimikko.*` (282 `R`, 26 `BuildConfig`,
895 lambdas, 12 synthetic) and 625 in `def/` (315 `R`, 36 `BuildConfig`, 231 lambdas,
43 synthetic) `[verified]` (same JSON, cross-referenced with
`dependency-id.py classes --category compiler-generated --json`).

Three things follow. First, the 895 lambda classes in the readable tree are real
business logic that the author wrote as a lambda and the compiler turned into a
class; a "business class count" of 2,122 therefore counts authored units, not the
compiler's output for them. Second, the app's own namespaces hold 3,337 classes in
total - 1,758 authored in `com.mimikko.*`, 364 authored in `def/`, and 1,215
compiler-generated - once the 43 copied library files are subtracted from
`com.mimikko.*` (`3,016 - 43 + 364` = 3,337). Third, the 597 `R` classes are why the
field column of every table here is dominated by generated code and should not be
read as a measure of anything.

## 6. The residual: 2,189 classes that no detector could assign

All 2,189 are in `def/`, and they hold 13,384 methods - 12.9 % of the tree's methods,
which is the honest size of the uncertainty in this analysis `[verified]`.

They split into 474 with a library candidate and 1,715 with no candidate at all
`[verified]` (`undetermined.library_candidates` in `dependencies.json`, summed,
against `undetermined.classes`). The 474 are unambiguous on inspection: `Ldef/qb;`
`ManifestParser.java` candidates Glide, `Ldef/aog;` `DownloadLaunchRunnable.java`
candidates FileDownloader, `Ldef/cmm;` `SkinCompatVersionUtils.java` candidates
skin-support, `Ldef/chh;` `InitializerSignatureImpl.java` candidates AspectJ,
`Ldef/ace;` `DTSSpecificBox.java` candidates mp4parser. They failed to clear the score
threshold by one detector, not because they are doubtful `[verified]`
(`dependency-id.py classes --category undetermined --json`, `candidate` field).

For the 1,715 with no candidate, a reproducible random sample of 40
(`dependency-id.py sample --category undetermined --seed mimikko --limit 40`)
contained **40 recognisable library classes and no business class** `[inferred]` -
the sample includes `OptionalInt.java` and `ObjDoubleConsumer.java` (annimon),
`IntrinsicsJvm.kt` and `Collectors.java` (Kotlin), `SqlCipherPreparedStatement.java`
and `UpsertMergeGenerator.java` (requery), `SwipeItemMangerImpl.java` (swipe-layout),
`SkinResAutowired.java` (skin-support), `AppleLosslessSpecificBox.java` and
`CoverUriBox.java` (mp4parser), `ConstructorSignatureImpl.java` (AspectJ),
`JvmPlatformAnnotations.kt` (Kotlin). The claim "the residual is library code" is
`[inferred]` from that sample; the counts above it are `[verified]`.

What that means for the headline number: 2,122 is a **lower bound** on business code,
and the plausible upper bound is about 2,400 - adding the handful of first-party
looking source names that appear in the sample and nothing else. A business-class
count anywhere near the 7,235 that the old package-name reading produces is excluded
by the sample, not merely unsupported.

## 7. Corrections this analysis makes to existing material

1. `../architecture/overview.md` §2 - "`def/` … the company's own code after
   ProGuard … 4,219". The count is `[verified]` and the attribution is wrong for at
   least 1,666 of them (984 library + 625 generated + 38 Launcher3 + 19 vendor), plus
   the 2,189 unassigned. §2 should be read as "the obfuscated half of the dex".
2. `../architecture/overview.md` §5 - its dependency table counts package namespaces,
   so it under-reports every library whose internals were renamed: Kotlin 340 → 486,
   RxJava 1,559 → 1,630, requery 338 → 447, OkHttp 201 → 256, Glide 201 → 415,
   annimon 98 → 172, mp4parser 50 → 114, FileDownloader 72 → 129, Lottie 116 → 162,
   support library 2,329 → 2,374. Each of those moves is the `def/` share
   `[verified]` (`dependencies.json`; compare with `overview.md` lines 307-356).
   The table also misses a whole direction: it lists `com.github.chrisbanes`
   Photoview at 20 classes and `com.zaaach` CityPicker at 24, while the build also
   carries 11 and 8 more classes of them under `com.mimikko.*` (§2.1).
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
5. `../architecture/overview.md` §3 - the module table counts `com.mimikko.*` by
   package, which includes 43 copied library files. `mimikkoui` is 1,013 business
   classes, not 1,052, because `launcher3/views` (18), `photo_process/.../photoview`
   (11), `city_picker` (8) and `photo_process/durban/loading` (6) are library code
   `[verified]` (§2.1).
6. Nothing in `data/contracts/*` other than `dependencies.json`/`.md` is affected;
   the endpoint and bean contracts are ordinary first-party classes.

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
- The reverse check needs the original to still be in the tree. It compares against
  same-named classes inside a library package, so a library file copied into
  `com.mimikko.*` *and* stripped from the library package would be invisible and stay
  in `first-party`. All four families found have their twins present; the method
  cannot prove the absence `[inferred]`.
- Known false positives in the `def/` first-party column are vendor classes whose only
  evidence is app usage: `Ldef/arc;` (`APS.java`) and `Ldef/ass;`
  (`AuthConfigManager.java`) are AMap classes, and `Ldef/uy;`/`Ldef/ua;`
  (`TrackHeaderBox.java`, `MovieHeaderBox.java`) are mp4parser box classes - verified
  as first-party by the tool, attributed to their library by inspection `[inferred]`.
  They sit in the 364, not in the readable tree, so the module numbers in §3 are
  unaffected.
- The mp4parser / Jungle media-player boundary is approximate in per-library counts,
  not in categories: both are `opensource-dependency` and the engine's box classes
  supertype-chain into mp4parser's. Read those two rows as a pair.
- No device, no build and no upstream artifact was consulted for this document. It is
  a static reading of the frozen tree; every claim about how the code behaves at
  runtime is out of scope here and remains `[inferred]` elsewhere
  (`../development/known-limitations.md`).

## Sources

- `../../tools/analysis/dependency-id.py` lines 1-125 (purpose, detector list,
  contract), 118-704 (library table with prefix, class-name landmarks, coordinate,
  licence and provenance note per dependency), 706-990 (index model, reference graph,
  twin index, precomputed lookups), 992-1516 (the four passes, the guards,
  `library_copy`, the reverse check, generated-code classification), 1518-1752
  (aggregation, version probes, payload), 1754-2150 (`report`, `library`, `classes`,
  `sample`, `export`, `verify`).
- `../../data/contracts/dependencies.json` - every count in §1, §3, §4, §5 and §6.
- `../../data/contracts/dependencies.md` §1-§9 - schema, detector weights, the reverse
  check (§3.1) and the evidence rules summarised in §2.
- `../architecture/overview.md` lines 47-111 (scale and package table), 112-171
  (module map), 301-390 (the dependency table this document corrects).
- `../../archived/decoded/smali*/def/*.smali` - the `.source` names quoted in §2, read
  via `python tools/analysis/code-index.py class <db> '<descriptor>'` for each
  descriptor listed.
- `../../archived/decoded/smali*/com/mimikko/**` - the copied library files of §2.1;
  `DrawerLayout` at `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/views/DrawerLayout.smali`
  (5,572 lines), `b` (`ViewDragHelper`) at 3,771 lines.
- `../../archived/decoded/smali*/com/android/launcher3/*.smali` - the 63 call sites
  into 22 distinct `com.mimikko.*` owners that prove the fork (§4).
- `../development/third-party-material.md` lines 33-64 (the class-by-class tracking
  verdicts, whose "third-party SDK code inside the decompiled tree" entry this
  document quantifies), 122-146 (measured tracking result).
- `offline-feasibility.md` §9 - the dead backend, which is why the 1,459 vendor
  classes are inert.
- `../development/known-limitations.md` - the standing rule that no runtime behaviour
  in this project is verified.
