# Third-party dependency inventory

Who wrote each of the 16,160 classes in `archived/decoded/`, and which version of
each library is inside the build. `dependencies.json` is the machine-readable form;
this document is its schema, its provenance and its limits.

The inventory exists because the package name is not a verdict - in either direction.
ProGuard renamed whole library packages into the obfuscated `def/` package: `def/qb`
is Glide's `ManifestParser`, `def/arv` is AMap's `LocNetManager`, `def/ckl` is
slf4j's `LoggerFactory`, `def/kr$a` is the support library's `SpinedBuffer`
`[verified]` (enumerated in the index and re-read with `code-index.py class`). And the
opposite happened too: library files were copied into the app's own namespace under
the app's package name - `com.mimikko.mimikkoui.launcher3.views.DrawerLayout` is the
support library's `DrawerLayout`, 66 of its 70 method names shared with
`android.support.v4.widget.DrawerLayout`, 5,572 smali lines of it `[verified]` (§3.1).

Counting `def/` as first-party code - the position `../../docs/architecture/overview.md`
§2 records - yields 7,235 business classes. Counting `com.mimikko.*` as first-party
yields 3,016. Attributing both directions correctly yields **2,122**. That difference
is what this file is for.

## 1. Totals

Produced by `python tools/analysis/dependency-id.py report` against the index built
from `archived/decoded` (16,160 classes / 103,875 methods / 188,667 fields) `[verified]`.

| Category | Classes | Methods | Fields |
|---|---:|---:|---:|
| `first-party` | 2,122 | 18,948 | 8,489 |
| `opensource-dependency` | 7,668 | 53,462 | 45,706 |
| `proprietary-dependency` | 1,459 | 9,237 | 6,242 |
| `patched-legacy` | 882 | 5,728 | 9,369 |
| `compiler-generated` | 1,840 | 3,116 | 113,054 |
| `undetermined` | 2,189 | 13,384 | 5,807 |
| **total** | **16,160** | **103,875** | **188,667** |

The total row equals the index row count exactly, and each column sums to it
independently - the check that no class was dropped or double counted `[verified]`
(`dependency-id.py report --json`, `totals`).

## 2. Categories

| Category | Means |
|---|---|
| `first-party` | Written by the application's authors. Either the readable feature tree (`com.mimikko.*`, minus the copies in §3.1) or a class in `def/` carrying app-specific evidence. |
| `opensource-dependency` | An open-source library whose upstream source can be fetched from a public repository or artifact host. |
| `proprietary-dependency` | A vendor SDK distributed as a binary, under a licence that does not grant source rights. |
| `patched-legacy` | A vendored source tree that the application's authors edited in place, so the upstream artifact is not a drop-in replacement. One member: the AOSP Launcher3 fork. |
| `compiler-generated` | No author: emitted by aapt, the Gradle plugin, kotlinc or the Java 8 desugarer. Attributed to whichever library's package it sits in when it sits in one. |
| `undetermined` | No detector fired with enough weight. The `candidate` field carries the strongest library hypothesis, or `null` when there is none. |

## 3. How a class is attributed

Four passes, each producing named evidence that is stored per class and printed by
`dependency-id.py classes --evidence` `[verified]`
(`../../tools/analysis/dependency-id.py` lines 992-1516).

1. **Namespace** - the class sits inside a library's own package.
2. **Vocabulary and propagation** - for `def/` only. Every class already attributed
   contributes its `.source` file name, its simple name and its distinctive string
   literals to per-library vocabularies; a name or literal that occurs in exactly one
   library is evidence for that library. Supertypes, enclosing classes and desugared
   lambdas (`-$$Lambda$<enclosing>$...`) inherit the owner of the class they come
   from. Twelve rounds, because a renamed library class usually has renamed library
   neighbours.
3. **Reverse check** - the same structural simulation run in the other direction
   (§3.1), before the residual pass, so the namespace rule never gets the last word
   inside the app's own tree.
4. **Residual** - app markers, then generated code, then `first-party`, then
   `undetermined`.

Which detector actually decided each class, grouped by the side it decided `[verified]`
(primary evidence line per class, `dependency-id.py classes --evidence --json`):

| Primary detector | Library classes | First-party classes |
|---|---:|---:|
| `namespace` | 8,925 | 1,758 |
| `supertype-chain` | 336 | - |
| `source-vocab` | 271 | - |
| `inner-of` | 239 | - |
| `app-inbound` | - | 185 |
| `inbound-cohesion` | 136 | - |
| `app-symbols` | - | 164 |
| `supertype-hint` | 88 | - |
| `chinese-copy` | - | 15 |
| `renamed-copy` | 12 | - |
| `name-vocab` | 2 | - |
| **subtotal** | **10,009** | **2,122** |

`8,925` is the number of classes that live in a library's own package. The other
`1,084` library classes were decided from evidence, `1,041` of them inside `def/` and
43 inside the app's namespace; `336` of the `def/` cases are supertype chains and
`271` are `.source` names shared with exactly one library.

Two guards keep the app's own code out of the library columns `[verified]`:

- A `def/` class carrying a hard app marker needs a library score of at least 6
  before it can change owner, and a class with any app marker needs at least 4; the
  weights that produce those scores are `library_evidence()` in the tool, and a
  `supertype-hint` alone (extends a class still in the library's *named* package -
  which every integrating app does) is worth 2, so it never clears the bar on its
  own.
- A `com.mimikko.*` class is only moved out of `first-party` by the reverse check in
  §3.1, never by a supertype or a string, and never merely for extending a library
  class.
- A `def/` class with **one** weak app mark whose name resolves to exactly one
  library is left `undetermined` instead of being claimed as first-party. Five
  classes turn on this: `Ldef/ga;` (`ARouter.java`), `Ldef/bft;`
  (`UpgradeListener.java`) and three `Utils.java` classes, all of which the app
  merely calls `[verified]` (`classes --category undetermined --evidence`, evidence
  text `weak app evidence only`). The vocabularies are deliberately *not* grown from
  these names: an attribution feeds the vocabulary, so keying on a name like `Cache`
  or `Utils` would let whichever family claimed it first pull in the rest.

### 3.1 The reverse check: library code inside the app's own package

A library file copied into `com.mimikko.*` loses its package name but keeps its class
name, its `.source` file name, its superclass and most of its method names, so it can
be simulated against the original that is still sitting in the library's package. The
detector `renamed-copy` requires the same superclass and at least half of the twin's
method names, and a `high` grade needs 5 shared names and 70 % `[verified]`.

The scan found four families, 43 classes `[verified]` (`dependencies.json`,
`reverse_check`):

| App package | Classes | Owner | Evidence |
|---|---:|---|---|
| `com/mimikko/mimikkoui/launcher3/views` | 18 | `android.support:drawerlayout` | `DrawerLayout` 66 of 70 method names shared with `android.support.v4.widget.DrawerLayout`, `ViewDragHelper` 43 of 45 with `android.support.v4.widget.ViewDragHelper`, same superclass in both; the copy adds `setTension` and `setOverScrollDistance` |
| `com/mimikko/mimikkoui/photo_process/album/widget/photoview` | 11 | `com.github.chrisbanes:PhotoView` | `PhotoViewAttacher` and `Compat` simulate the library's own classes |
| `com/mimikko/mimikkoui/city_picker` | 8 | `com.zaaach:citypicker` | `CityPickerActivity` simulates the library activity, and is a manifest component in both |
| `com/mimikko/mimikkoui/photo_process/durban/loading` | 6 | `com.yanzhenjie:recyclerview-swipe` | `LoadingRenderer`, `LoadingDrawable`, `FastOutSlowInInterpolator`, `Utils` from the library's loading module |

`launcher3.views` holds one further class, `OverScrollHelper` (4 methods, 118 smali
lines). No class of that name exists anywhere in the tree, so it has no twin and no
evidence ties it to the support library; it stays `first-party` rather than being
guessed into the library column `[verified]`
(`dependency-id.py classes --library android.support:drawerlayout --json` returns 18,
not 19).

The same detector also runs on `def/` and moved 6 more classes out of `undetermined`
- `Ldef/aro;`/`Ldef/aro$a;` (`Cache.java`) and `Ldef/bgl;`+`Ldef/bgl$a;`/`Ldef/bgk;`
(WeChat SDK logging) and `Ldef/cde;` (`Base64.java`) - and gave 2 classes
(`Ldef/bgr;`, `Ldef/bim;`, both `ColorUtils.java`) a library candidate they did not
have before, which is what moved them from `first-party` to `undetermined`: the
first-party rule only applies when nothing else competes `[verified]` (`classes
--category undetermined --json`, `candidate` non-null).

Net effect on the first-party column of the whole round: **2,168 → 2,122 (−46)**,
of which 39 come from the reverse check (43 files moved, 4 of which had been counted
as `compiler-generated`), 5 from the name-twin veto in §3 and 2 from those two
`ColorUtils` classes `[verified]` (`totals.by_category` before and after, plus
`reverse_check.classes_moved_from_app_namespace` = 43).

## 4. Libraries

53 library identifiers in the JSON: 43 open-source, 9 vendor, 1 fork. `classes` counts
every class attributed to that library, including the ones ProGuard renamed into
`def/` and the copies that were moved back out of `com.mimikko.*`; the split is in
§3.1 and §6. The library table in the tool also carries one further entry,
`com.android.tools.build:aapt-r`, which describes the generated-code bucket rather
than a dependency: it owns no classes, so it does not appear in the JSON.

### opensource-dependency: 43 libraries, 7,668 classes

`android.support:drawerlayout` has no package prefix: it exists only as a copy, and
it is recognised by the class names `DrawerLayout`, `ViewDragHelper` and
`OverScrollHelper` resolving to a twin inside `android/support`.

| Library | Package prefix | Classes | Version | Upstream coordinate |
|---|---|---:|---|---|
| `com.android.support:support-compat` | `android/support` | 2374 | - | com.android.support:support-v4, support-v7, design, constraint |
| `io.reactivex.rxjava2:rxjava` | `io/reactivex` | 1630 | - | io.reactivex.rxjava2:rxjava, io.reactivex.rxjava2:rxandroid |
| `org.jetbrains.kotlin:kotlin-stdlib` | `kotlin` | 486 | - | org.jetbrains.kotlin:kotlin-stdlib, kotlin-reflect |
| `io.requery:requery` | `io/requery` | 447 | - | io.requery:requery, io.requery:requery-android |
| `com.github.bumptech.glide:glide` | `com/bumptech/glide` | 415 | 4.7.1 | com.github.bumptech.glide:glide |
| `com.squareup.okhttp3:okhttp` | `okhttp3` | 256 | 3.11.0 | com.squareup.okhttp3:okhttp |
| `com.aliyun.dpa:oss-android-sdk` | `com/alibaba/sdk/android` | 225 | 2.9.4 | com.aliyun.dpa:oss-android-sdk |
| `com.annimon:stream` | `com/annimon/stream` | 172 | - | com.annimon:stream |
| `com.google.code.gson:gson` | `com/google/gson` | 171 | - | com.google.code.gson:gson |
| `com.airbnb.android:lottie` | `com/airbnb/lottie` | 162 | 2.7.0 | com.airbnb.android:lottie |
| `com.liulishuo.filedownloader:library` | `com/liulishuo/filedownloader` | 129 | - | com.liulishuo.filedownloader:library |
| `com.googlecode.mp4parser:isoparser` | `com/googlecode/mp4parser` | 114 | - | com.googlecode.mp4parser:isoparser |
| `com.squareup.retrofit2:retrofit` | `retrofit2` | 104 | - | com.squareup.retrofit2:retrofit, converter-gson, adapter-rxjava2 |
| `com.jungle.mediaplayer` | `com/jungle/mediaplayer` | 98 | 1.8 | - |
| `skin.support:skin-support` | `skin/support` | 83 | 1.0 | skin.support:skin-support, skin-support-constraint-layout |
| `com.alibaba:arouter-api` | `com/alibaba/android/arouter` | 80 | - | com.alibaba:arouter-api |
| `com.yanzhenjie:recyclerview-swipe` | `com/yanzhenjie` | 72 | - | com.yanzhenjie:recyclerview-swipe |
| `android.arch:lifecycle-runtime` | `android/arch` | 64 | - | android.arch.lifecycle:runtime, android.arch.persistence.room:* |
| `com.tencent.sonic:sonic-sdk` | `com/tencent/sonic` | 64 | 3.0.0 | com.tencent.sonic:sdk |
| `com.github.CymChad:BaseRecyclerViewAdapterHelper` | `com/chad/library` | 58 | - | com.github.CymChad:BaseRecyclerViewAdapterHelper |
| `org.aspectj:aspectjrt` | `org/aspectj` | 40 | - | org.aspectj:aspectjrt |
| `com.aleaf:elasticityview` | `com/aleaf/eleastictyview` | 34 | 1.1 | - |
| `com.trello.rxlifecycle2:rxlifecycle` | `com/trello/rxlifecycle2` | 34 | - | com.trello.rxlifecycle2:rxlifecycle-android |
| `com.github.chrisbanes:PhotoView` | `com/github/chrisbanes/photoview` | 33 | 1.0 | com.github.chrisbanes:PhotoView |
| `com.zaaach:citypicker` | `com/zaaach/citypicker` | 32 | 1.0 | - |
| `com.uchia:patternview` | `com/uchia/patternview` | 30 | 1.0 | - |
| `org.greenrobot:greendao` | `org/greenrobot` | 28 | - | org.greenrobot:greendao |
| `com.google.android:flexbox` | `com/google/android/flexbox` | 24 | 0.2.2 | com.google.android:flexbox |
| `com.github.aigestudio:WheelPicker` | `com/aigestudio/wheelpicker` | 23 | 1.1.2 | - |
| `com.daimajia.swipelayout` | `com/daimajia/swipe` | 22 | - | com.daimajia.swipelayout:library |
| `androidx.core:core` | `androidx` | 20 | - | androidx.core:core, androidx.versionedparcelable:versionedparcelable |
| `com.dd:circular-progress-button` | `com/dd/processbutton` | 19 | 1.0.4 | com.github.dmytrodanylyk:circular-progress-button |
| `com.kyleduo:switchbutton` | `com/kyleduo` | 19 | 2.0.0 | com.kyleduo.switchbutton:library |
| `android.support:drawerlayout` | *(none: copy only)* | 18 | - | com.android.support:support-compat (android.support.v4.widget) |
| `com.daasuu:EasingInterpolator` | `com/daasuu/ei` | 18 | 1.0.0 | com.daasuu:EasingInterpolator |
| `github.hellocsl:guidebanner` | `github/hellocsl` | 15 | 1.0 | com.github.hellocsl:GuideBanner |
| `com.makeramen:roundedimageview` | `com/makeramen` | 13 | 2.3.0 | com.makeramen:roundedimageview |
| `me.relex:circleindicator` | `me/relex/circleindicator` | 12 | 1.2.2 | me.relex:circleindicator |
| `org.ahocorasick:ahocorasick` | `org/ahocorasick` | 8 | - | org.ahocorasick:ahocorasick |
| `com.tbruyelle.rxpermissions2:rxpermissions` | `com/tbruyelle` | 7 | - | com.tbruyelle.rxpermissions2:rxpermissions |
| `com.jakewharton.rxbinding2:rxbinding` | `com/jakewharton/rxbinding2` | 5 | - | com.jakewharton.rxbinding2:rxbinding |
| `org.json:json` | `org/json` | 5 | - | org.json:json |
| `org.slf4j:slf4j-api` | `org/slf4j` | 5 | - | org.slf4j:slf4j-api |

### proprietary-dependency: 9 libraries, 1,459 classes

| Library | Package prefix | Classes | Version | Upstream coordinate |
|---|---|---:|---|---|
| `com.umeng:umeng-common` | `com/umeng` | 708 | 1.0.2 | - |
| `com.alipay.sdk:alipaysdk` | `com/alipay` | 249 | 15.6.8 | - |
| `com.tencent.bugly:bugly` | `com/tencent/bugly` | 214 | 2.6.5 | - |
| `com.tencent.mm.opensdk:wechat-sdk` | `com/tencent/mm` | 147 | - | - |
| `com.pingplusplus:pingpp` | `com/pingplusplus` | 53 | 2.2.6 | - |
| `com.amap.api:location` | `com/amap`, `com/autonavi` | 31 | 3.2.0 | - |
| `jp.live2d:cubism2` | `jp/live2d` | 30 | 2.0.06 | - |
| `com.sina.weibo:sdk` | `com/sina` | 24 | - | - |
| `com.tencent.connect:qq-sdk` | `com/tencent/connect`, `com/tencent/tauth`, `com/tencent/open` | 3 | 5.2.0 | - |

### patched-legacy: 1 library, 882 classes

| Library | Package prefix | Classes | Version | Upstream coordinate |
|---|---|---:|---|---|
| `com.android.launcher3:aosp-fork` | `com/android/launcher3` | 882 | - | - |

`com/android/launcher3` is 844 classes in its own package plus 38 `def/` classes
attributed by supertype chain `[verified]`. The fork is proven by coupling, not by
assertion: launcher3 classes call **63 times into 22 distinct `com.mimikko.*` types**
- `MimikkoLauncherModel`, `MimikkoLauncher`, `TopMenuBar`, `MimikkoAllAppsContainerView`
and others - which no unmodified AOSP tree can do `[verified]`
(`code-index.py sql <db> "select count(*) from calls k join methods m on m.id=k.method_id join classes c on c.id=m.class_id where c.pkg like 'com/android/launcher3%' and k.owner like 'Lcom/mimikko/%'"`
→ 63; the `count(distinct k.owner)` of the same join is 22). Its references into
`def/` (154) point at its own renamed internals - `SpringAnimationHandler`,
`PropertyListBuilder`, `LauncherLogProto` - which is the same phenomenon seen from
the other side. No AOSP base revision is recoverable: the BuildConfig-shaped class
`Lcom/android/launcher3/g;` carries `VERSION_NAME` `2.7.6`, the *application's* own
version, which is further evidence of an in-tree fork and not evidence of which AOSP
tag it started from `[verified]` (`dependency-id.py library com.android.launcher3:aosp-fork --json`).

## 5. Versions and their evidence

26 of the 53 identifiers carry a version read out of the code. Every row below can
be re-checked with the command in the Evidence column's parenthetical path plus
`code-index.py class <db> <descriptor>`.

| Library | Version | Confidence | Evidence |
|---|---|---|---|
| `com.umeng:umeng-common` | `1.0.2` | high | `VERSION_NAME` of `Lcom/umeng/commonsdk/BuildConfig;` (`archived/decoded/smali_classes2/com/umeng/commonsdk/BuildConfig.smali`) |
| `com.github.bumptech.glide:glide` | `4.7.1` | high | `VERSION_NAME` of `Lcom/bumptech/glide/a;` (`archived/decoded/smali/com/bumptech/glide/a.smali`) |
| `com.squareup.okhttp3:okhttp` | `3.11.0` | high | User-Agent literal `okhttp/3.11.0` in `Lokhttp3/internal/Version;` (`archived/decoded/smali_classes2/okhttp3/internal/Version.smali`, line not attached to the literals array) |
| `com.alipay.sdk:alipaysdk` | `15.6.8` | high | `PayTask.getVersion()` return literal, `Lcom/alipay/sdk/app/PayTask;` |
| `com.aliyun.dpa:oss-android-sdk` | `2.9.4` | high | `VERSION_NAME` of `Lcom/alibaba/sdk/android/oss_android_sdk/BuildConfig;` |
| `com.tencent.bugly:bugly` | `2.6.5` | high | crash-report SDK version literal in `Lcom/tencent/bugly/crashreport/common/info/a;`, line 39 |
| `com.airbnb.android:lottie` | `2.7.0` | high | `VERSION_NAME` of `Lcom/airbnb/lottie/a;` |
| `com.jungle.mediaplayer` | `1.8` | high | `VERSION_NAME` of `Lcom/jungle/mediaplayer/a;` |
| `com.tencent.sonic:sonic-sdk` | `3.0.0` | high | `VERSION_NAME` of `Lcom/tencent/sonic/sdk/BuildConfig;` |
| `com.pingplusplus:pingpp` | `2.2.6` | high | `sdkVersion` literal in `Lcom/pingplusplus/android/PingppDataCollection;` |
| `com.amap.api:location` | `3.2.0` | high | `getVersion()` literal in `Lcom/amap/api/location/a;` |
| `jp.live2d:cubism2` | `2.0.06` | high | `Live2D.dLt` field, `archived/decoded/smali_classes2/jp/live2d/Live2D.smali` |
| `com.google.android:flexbox` | `0.2.2` | high | `VERSION_NAME` of `Lcom/google/android/flexbox/a;` |
| `com.github.aigestudio:WheelPicker` | `1.1.2` | high | `VERSION_NAME` of `Lcom/aigestudio/wheelpicker/a;` |
| `com.dd:circular-progress-button` | `1.0.4` | high | `VERSION_NAME` of `Lcom/dd/processbutton/a;` |
| `com.kyleduo:switchbutton` | `2.0.0` | high | `VERSION_NAME` of `Lcom/kyleduo/switchbutton/a;` |
| `com.makeramen:roundedimageview` | `2.3.0` | high | `VERSION_NAME` of `Lcom/makeramen/roundedimageview/a;` |
| `me.relex:circleindicator` | `1.2.2` | high | `VERSION_NAME` of `Lme/relex/circleindicator/a;` |
| `com.tencent.connect:qq-sdk` | `5.2.0` | high | OpenAPI version literal in `Lcom/tencent/tauth/AuthActivity;`, line 98 |
| `com.aleaf:elasticityview` | `1.1` | high | `VERSION_NAME` of `Lcom/aleaf/eleastictyview/a;` |
| `skin.support:skin-support` | `1.0` | medium | `VERSION_NAME` of `Lskin/support/constraint/a;` - a source-vendored module's declared version, not a release tag |
| `com.uchia:patternview` | `1.0` | medium | `VERSION_NAME` of `Lcom/uchia/patternview/a;` |
| `com.zaaach:citypicker` | `1.0` | medium | `VERSION_NAME` of `Lcom/zaaach/citypicker/a;` |
| `com.github.chrisbanes:PhotoView` | `1.0` | medium | `VERSION_NAME` of `Lcom/github/chrisbanes/photoview/a;` |
| `com.daasuu:EasingInterpolator` | `1.0.0` | medium | `VERSION_NAME` of `Lcom/daasuu/ei/a;` |
| `github.hellocsl:guidebanner` | `1.0` | medium | `VERSION_NAME` of `Lgithub/hellocsl/layoutmanager/gallery/a;` |

Six of the 26 are `medium` because the value is `1.0`/`1.0.0`: that is a real field
value, but a module declaring `1.0` for its own source is not evidence of a release
number, and a release tag must not be inferred from it.

Two libraries carry a second observation that the primary one would hide; it is in
`additional_versions` in the JSON. Umeng is the interesting one: its `commonsdk`
constant is `1.0.2`, its socialize half reports `6.9.2`, its `com.umeng.qq` module
declares `UMENG_VERSION` `6.9.2` and its analytics module carries the literal
`7.5.0` `[verified]` (`code-index.py strings <db> --pattern 7.5.0` →
`Lcom/umeng/analytics/pro/i;->d`). Bugly's second observation is `1.3.5`, the
Beta/Tinker upgrade module, next to the `2.6.5` crash-report SDK. Two version numbers
in one vendor package is normal here and is why the JSON keeps a list.

Twenty-seven identifiers carry **no** version: the support library, the architecture
components, AndroidX, RxJava, requery, Kotlin, Retrofit, Gson, AspectJ, annimon,
greenDAO, slf4j, FileDownloader, ARouter, mp4parser, WeChat OpenSDK, Weibo SDK,
RxPermissions, RxBinding, org.json, ahocorasick, recyclerview-swipe,
BaseRecyclerViewAdapterHelper, RxLifecycle, the copied `android.support:drawerlayout`
family and Launcher3. For those the release number is not recoverable from this build
and must not be guessed: a `null` version in the JSON means "no version constant
survives", which is a finding, not a gap `[verified]` (`dependency-id.py report
--json`, `version: null` rows).

## 6. The `def/` mixture

`def/` is not one party's code. Composition of the 4,219 classes in that package
`[verified]` (`dependency-id.py classes --category <c> --json`, counted per package):

| Owner | Classes |
|---|---:|
| `undetermined` | 2,189 |
| `opensource-dependency` (renamed library internals) | 984 |
| `compiler-generated` (lambdas, R tables, BuildConfig) | 625 |
| `first-party` | 364 |
| `patched-legacy` (Launcher3 internals) | 38 |
| `proprietary-dependency` | 19 |
| **total** | **4,219** |

The largest renamed libraries inside `def/` are Glide 214 classes, Kotlin 146,
requery 109, annimon 74, RxJava 71, mp4parser 64, FileDownloader 57, OkHttp 55,
Lottie 46, support library 45 and Launcher3 38 `[verified]`. That list is the
concrete reason the package-name reading fails: Glide alone holds 415 classes, of
which 214 - the majority - are not in `com/bumptech/glide` at all.

## 7. Schema

`dependencies.json`, `schema_version` 1. Keys:

| Key | Type | Meaning |
|---|---|---|
| `schema_version` | int | 1. Bumped when a key changes meaning. |
| `generated_by` | string | The command that writes the file. |
| `method` | string | One-line statement of the attribution method. |
| `index.database` | string | File name only of the index database, never its path. |
| `index.source_tree` | string | `archived/decoded`. |
| `index.schema_version` | string | The `code-index.py` schema version. |
| `index.files_indexed` | int | 16,160. |
| `index.classes` | int | 16,160. |
| `totals.classes/methods/fields` | int | Sums, equal to the index row counts. |
| `totals.by_category.<category>` | object | `classes`, `methods`, `fields` for each of the six categories. |
| `dependencies[]` | array | One object per library, sorted by class count desc then id. |
| `dependencies[].id` | string | Stable identifier: `<group>:<artifact>` where the coordinate is known, otherwise a kebab-case name. |
| `dependencies[].name` | string | Human name. |
| `dependencies[].category` | string | One of the three library categories. |
| `dependencies[].package_prefixes` | array | Package prefixes owned by the library, longest match wins; empty for a family that exists only as a copy. |
| `dependencies[].classes/methods/fields` | int | Counts attributed to the library, `def/` and copies included. |
| `dependencies[].confidence` | object | `high`/`medium` class counts. |
| `dependencies[].version` | string \| null | Primary version, or `null` when none survives. |
| `dependencies[].version_evidence` | string \| null | Where that version was read. |
| `dependencies[].version_confidence` | string \| null | `high` or `medium`; see §5. |
| `dependencies[].additional_versions` | array | Further version observations, each with its evidence. |
| `dependencies[].upstream_coordinate` | string \| null | Gradle coordinate when the artifact is a drop-in dependency, `null` for a vendor binary or a fork. |
| `dependencies[].licence` | string | Licence identity and how well it is known. |
| `dependencies[].version_note` | string \| null | Why a version is absent, when that itself needs saying (Launcher3). |
| `dependencies[].notes` | string | Provenance remark: how the library reaches the code. |
| `first_party.classes/methods/fields` | int | First-party totals. |
| `first_party.blocks[]` | array | Per-block first-party counts: `com/mimikko/*` module blocks and `def (obfuscated core)`. |
| `generated_code.classes/methods/fields` | int | Compiler-generated totals. |
| `generated_code.by_origin` | object | `aapt-resource-table`, `gradle-build-config`, `java8-desugaring`, `kotlin-when-mapping`, `synthetic`. |
| `reverse_check.classes_moved_from_app_namespace` | int | Classes the §3.1 pass moved out of `com.mimikko.*`. |
| `reverse_check.by_library` | object | Those classes per library. |
| `reverse_check.by_package` | object | Those classes per app package. |
| `reverse_check.method` | string | One-line statement of the simulation rule. |
| `undetermined.classes/methods/fields` | int | Residual bucket. |
| `undetermined.library_candidates` | object | How many residual classes carry each library as their best hypothesis. |

## 8. Regenerating and checking

Both commands need the index database, which is not tracked
(`../../docs/development/external-assets-and-dependencies.md`). `--db` defaults to
`$MIMIKKO_CODE_INDEX`, then `$MIMIKKO_LOCAL_ARCHIVE/index/mimikko-index.sqlite`.

```
python tools/analysis/code-index.py build archived/decoded -o <local>/index/mimikko-index.sqlite
python tools/analysis/dependency-id.py export --out data/contracts/dependencies.json
python tools/analysis/dependency-id.py verify --data data/contracts/dependencies.json
```

`export` is deterministic: it sorts every list and dict and writes UTF-8 with `\n`
endings, so a re-run on an unchanged index reproduces the file byte for byte.
`verify` recomputes the payload and compares seven sections, exiting 1 on any
mismatch `[verified]` (`verify` → `PASS: 53 libraries and 16160 class verdicts
reproduce exactly`).

## 9. Limits

- **2,189 classes stay `undetermined`.** They are all in `def/`. The attribution
  method cannot separate the rest without the upstream class lists of the libraries
  in §4, which are not in this workspace. A reproducible random sample of 40 of them
  (`dependency-id.py sample --category undetermined --seed mimikko --limit 40`)
  contained 40 recognisable library classes and no business class, so the bucket is
  predominantly library code, but that is a sample judgement and is marked
  `[inferred]` in `../../docs/research/business-code-scope.md` §6.
- **The reverse check only sees a copy whose original is still in the tree.** It
  needs the twin in a library package to simulate against. A library file copied into
  `com.mimikko.*` *and* stripped from the library package would be invisible, and
  would sit in `first-party`. Nothing in this tree looks like that - the four families
  found all have their twins present - but the method cannot prove the absence
  `[inferred]`.
- **A copied file that also registers a component keeps the library verdict.** A
  manifest `<activity>` entry says where a class is launched from, not who wrote it;
  `CityPickerActivity` is a component in both the app's manifest and, once, in the
  library it came from `[verified]`.
- **The mp4parser / Jungle media player boundary is approximate.** Both are MP4 box
  parsers; the media player engine's own classes were renamed into `def/` next to
  mp4parser's, and supertype chains pull some engine classes into the mp4parser
  column. Both are the same category, so category totals are unaffected; per-library
  counts for those two should be read as a pair `[inferred]`.
- **Library class counts are class counts after ProGuard**, so they are lower bounds
  on the upstream artifact: ProGuard removed unused classes and merged some. Do not
  compare the `classes` column with an upstream jar's class count.
- **The ARouter route tables are generated from app annotations.** The 68
  `com.alibaba.android.arouter.routes.ARouter$$*` classes are annotation-processor
  output for the app's own `@Route` annotations, counted in the library column because
  their generator is the library. They are the one place where "library package" and
  "app source" overlap by construction `[verified]`
  (`code-index.py sql <db> "select count(*) from classes where pkg like 'com/alibaba/android/arouter/routes%'"`
  → 68).
- **`upstream_coordinate` is a provenance claim, not a build input.** Nothing here
  was resolved against a repository; the coordinate names the artifact the class
  names and version constants belong to. Where the coordinate is `null` the library
  is a vendor binary, a fork or a copy and no coordinate exists.
- **`com.mimikko.live2d` (26 classes) is first-party**, not Cubism: the in-house
  wrapper. `jp/live2d` (30 classes, 5 of them in `def/`) is the SDK.

## Sources

- `../../tools/analysis/dependency-id.py` lines 1-125 (docstring, detector list,
  contract), 118-704 (the library table, prefixes, class-name landmarks, licence and
  provenance notes), 706-990 (class model, reference graph, twin index, precomputed
  lookups), 992-1516 (the four passes, the guards, `library_copy`, the reverse check,
  generated-code classification), 1518-1752 (aggregation, version probes, payload),
  1754-2150 (`report`, `library`, `classes`, `sample`, `export`, `verify`, database
  opening).
- `../../docs/architecture/overview.md` lines 47-111 (scale, package table), 301-390
  (the prior dependency table and native libraries) - the inventory this file
  supersedes for attribution and version numbers.
- `../../docs/development/third-party-material.md` lines 44-64 (verdict classes for
  SDK code and decompiled trees), 122-146 (measured tracking result).
- `archived/decoded/smali*/**` - every count above is enumerated from this tree
  through the index; specific version constants and the copied classes are cited
  inline with their path.
- `archived/decoded/AndroidManifest.xml` - component and feature assertions, share
  intent filters, the `tencent1105785185` scheme.
- `../../docs/development/tool-conventions.md` lines 31-110 - the CLI, path,
  dependency, error and idempotency contract this tool follows.
- `dependencies.json` - the machine-readable form of every table in this document.
