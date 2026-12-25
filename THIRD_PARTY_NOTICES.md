# Third-party notices

## 1. What this repository is, and what it is not

This public project uses interoperability research to support a [non-commercial reconstruction](docs/product/vision.md) of the classic Android launcher (`com.mimikko.mimikkoui`, `兽耳桌面`, "beast-ear desktop"). The modified archive is a reference, not the maintained application.

**No ownership is claimed over any third-party software, asset or trademark in
this repository.** Project-authored work includes:

- the documentation under `docs/`,
- the data mappings and contracts under `data/`,
- the build, analysis, device and verification tooling under `tools/` and
  `tests/`.

The decompiled `com.mimikko.*` code, the application resources and the character
data are proprietary third-party material. They are present in
`archived/decoded/` as a frozen reference to the modified build, so that the archived build stays reproducible and auditable. They
are covered by their owner's terms, not by this project's terms.

No third-party redistribution licence is granted by this project. Public access does not make proprietary components MIT-licensed, public domain, or "open source". Where a licence could not be
established from the material itself, the entry below says
`licence not determined` instead of guessing.

**Tracked** describes storage on the existing public remote, not permission to use or distribute a component. [ADR 0009](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md) lists the exceptions, including the generated [Java reading aid](reference/README.md). Keep attribution and notices with any permitted reuse. The [Launcher3 study](docs/research/launcher-upstream-identification.md) §8.2 records header evidence, not clearance for the fork or its assets.

## 2. First-party vendor material (proprietary, no licence granted here)

| Component | Availability | Tracked |
|---|---|---|
| Application code, resources and manifest of `com.mimikko.mimikkoui` (patched 2.7.6, local label 4.0.1) (versionCode 114514, minSdk 19, targetSdk 28) `[verified]` | Discontinued consumer product | yes, as decompiled smali and decoded resources |
| Character asset bundle `acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` (47.4 MB), first-party servant data `[verified]` | Preserved in the modified build | yes, archived bundle only |
| Live2D model, texture, motion and voice data extracted from the product and from the follow-up 4.4.2 line `[verified]` | Copyrighted character content | no, excluded |
| Official APK 2.7.6 (`兽耳桌面_官方原版_2.7.6.apk`, "official 2.7.6 original release") and launcher 1.0.1 `[verified]` | Official vendor download | yes, `upstream/` |
| Modified v19 comparison APK | [Version lineage](docs/research/version-lineage.md) §2 | yes, `baseline/archived.apk` |

Trademarks, character designs and voice recordings belong to their owners. This
project does not grant licences or sublicences for them.

## 3. Embedded Android libraries found in the decompiled tree

Presence was verified by inspecting the decoded package directories under
`archived/decoded/smali*/`. Versions are given only where a version literal was
found in the decoded files or in `archived/decoded/original/META-INF/`.

| Component | Package root in the decompiled tree | What it does here | Version | Licence | Tracked |
|---|---|---|---|---|---|
| AndroidX Core / AppCompat / Fragment / RecyclerView / CardView / CoordinatorLayout / ViewPager / Transition / Loader / Palette and related | `androidx/**` | Platform compatibility layer | 1.0.0 `[verified]` | Apache-2.0 | yes |
| Android Architecture Components (runtime, lifecycle, livedata, viewmodel) | `android/arch/**` | Lifecycle-aware components | 1.1.1 `[verified]` | Apache-2.0 | yes |
| Android Support Library (v4, v7, design, compat, constraint, multidex, etc.) | `android/support/**` | Legacy support layer retained by old dependencies | not determined | Apache-2.0 | yes |
| Material Components for Android | `com/google/android/material/**` | UI widgets | 1.0.0-rc01 `[verified]` | Apache-2.0 | yes |
| Kotlin standard library, runtime, stdlib-jdk7 and stdlib-jdk8 | `kotlin/**`, `original/META-INF/kotlin-*.kotlin_module` | Language runtime for the Kotlin parts of the app | exact version not determined `[unverified]` | Apache-2.0 | yes |
| OkHttp | `okhttp3/**` | HTTP client | 3.11.0 `[verified]` | Apache-2.0 | yes |
| Retrofit | `retrofit2/**` | REST client generated from service interfaces | not determined | Apache-2.0 | yes |
| RxJava | `io/reactivex/**` | Reactive streams | 2.1.3 `[verified]` | Apache-2.0 | yes |
| RxAndroid | `io/reactivex/android/**` | Android schedulers for RxJava | not determined | Apache-2.0 | yes |
| RxBinding 2 | `com/jakewharton/rxbinding2/**` | View events as Observables | not determined | Apache-2.0 | yes |
| RxPermissions 2 | `com/tbruyelle/rxpermissions2/**` | Runtime permission requests | not determined | Apache-2.0 | yes |
| RxLifecycle 2 | `com/trello/rxlifecycle2/**` | Binds subscriptions to lifecycle | not determined | Apache-2.0 | yes |
| requery | `io/requery/**` | SQLite ORM and query generator | not determined | Apache-2.0 | yes |
| greenDAO | `org/greenrobot/greendao/**` | SQLite ORM | not determined | Apache-2.0 | yes |
| Gson | `com/google/gson/**` | JSON serialisation | not determined | Apache-2.0 | yes |
| Glide | `com/bumptech/glide/**` | Image loading and caching | not determined | licence not determined | yes |
| Lottie | `com/airbnb/lottie/**` | Renders the bundled animation JSON in `archived/decoded/assets/lottie/` | not determined | Apache-2.0 | yes |
| Live2D Cubism SDK for Java | `jp/live2d/**` | Runs Cubism 2.0 model motion and physics | 2.0.06 `[verified]` | proprietary, licensed by Live2D Inc. | yes |
| Umeng Analytics / CommonSDK / Socialize, QQ and WeChat channels | `com/umeng/**` | Chinese analytics and social sharing | not determined | vendor licence, terms not determined | yes |
| Tencent Bugly | `com/tencent/bugly/**` | Crash reporting | not determined | vendor licence, terms not determined | yes |
| Tencent Sonic | `com/tencent/sonic/**` | HTTP acceleration for WebView traffic | not determined | vendor licence, terms not determined | yes |
| WeChat OpenSDK | `com/tencent/mm/**` | WeChat login and sharing | not determined | vendor licence, terms not determined | yes |
| QQ OpenSDK (connect, tauth) | `com/tencent/connect/**`, `com/tencent/tauth/**` | QQ login and sharing | not determined | vendor licence, terms not determined | yes |
| Sina Weibo SDK | `com/sina/**` | Weibo login and sharing | not determined | vendor licence, terms not determined | yes |
| Alipay SDK | `com/alipay/**`, `org/json/alipay/**` | Payment client | 15.6.8 `[verified]` | vendor licence, terms not determined | yes |
| Ping++ | `com/pingplusplus/**` | Payment channel aggregator | not determined | vendor licence, terms not determined | yes |
| AMap / AutoNavi location | `com/amap/**`, `com/autonavi/**` | Location fix for the weather and city features | 3.2.0 `[verified]` for the location module | vendor licence, terms not determined | yes |
| Alibaba OSS Android SDK | `com/alibaba/sdk/android/oss_android_sdk/**` | Object storage uploads | not determined | licence not determined | yes |
| Android Launcher3 (AOSP) | `com/android/launcher3/**` | Launcher grid, drag and drop, wallpaper plumbing | not determined | Apache-2.0 | yes |
| RenderScript support library (Java side) | `android/support/v8/renderscript/**`, used from `def/bhx`, `def/bhz` for a blur filter | Blur effect | not determined | Apache-2.0 | yes |
| slf4j | `org/slf4j/**` | Logging facade | not determined | MIT | yes |
| AspectJ runtime | `org/aspectj/**` | Compile-time aspect weaving support | not determined | EPL-1.0 | yes |
| Aho-Corasick interval matcher | `org/ahocorasick/interval/**` | Multi-pattern string matching | not determined | licence not determined | yes |
| CityPicker | `com/zaaach/citypicker/**` | Chinese city selection dialog | not determined | licence not determined | yes |
| PatternView | `com/uchia/patternview/**` | Pattern unlock widget | not determined | licence not determined | yes |
| Gallery layout manager | `github/hellocsl/layoutmanager/**` | Gallery-style RecyclerView layout | not determined | licence not determined | yes |
| PhotoView | `com/github/chrisbanes/**` | Zoomable image view | not determined | Apache-2.0 | yes |
| CircleIndicator | `me/relex/circleindicator/**` | Page indicator | not determined | Apache-2.0 | yes |
| SwitchButton | `com/kyleduo/switchbutton/**` | Switch widget | not determined | licence not determined | yes |
| RoundedImageView | `com/makeramen/roundedimageview/**` | Rounded corners for images | not determined | Apache-2.0 | yes |
| AndroidSwipeLayout | `com/daimajia/swipe/**` | Swipe-to-reveal list rows | not determined | Apache-2.0 | yes |
| ProcessButton | `com/dd/processbutton/**` | Buttons with progress states | not determined | licence not determined | yes |
| WheelPicker | `com/aigestudio/wheelpicker/**` | Wheel selector | not determined | licence not determined | yes |
| Loading / SwipeRecyclerView helpers | `com/yanzhenjie/loading/**`, `com/yanzhenjie/recyclerview/**` | List state views and swipe menus | not determined | licence not determined | yes |
| FileDownloader | `com/liulishuo/filedownloader/**` | Resumable downloads of character assets | not determined | Apache-2.0 | yes |
| Lightweight-Stream-API | `com/annimon/stream/**` | Java 8 stream backport | not determined | Apache-2.0 | yes |
| BaseRecyclerViewAdapterHelper | `com/chad/library/**` | RecyclerView adapter base classes | not determined | licence not determined | yes |
| ElasticTextView / elastic view helper | `com/aleaf/eleastictyview/**` | Animated text sizing | not determined | licence not determined | yes |
| Easing interpolator helper | `com/daasuu/ei/**` | Interpolators | not determined | licence not determined | yes |
| mp4parser | `com/googlecode/mp4parser/**` | MP4 container handling | not determined | Apache-2.0 | yes |
| Skin support loader | `skin/support/**` | Runtime theme/skin swapping | not determined | licence not determined | yes |
| `com/jungle/mediaplayer` (audio playback helper) | `com/jungle/mediaplayer/**` | Character voice playback | not determined | licence not determined | yes |

## 4. Native libraries in the frozen archive

Ten `.so` files, ABIs `armeabi-v7a` and `x86` only, 2.49 MB in total
`[verified]`. Identification was done by reading the exported symbol and string
tables of each file `[verified]`.

| File | Identity | ABIs | Licence | Tracked |
|---|---|---|---|---|
| `librsjni.so`, `libRSSupport.so` | Android RenderScript support library (`android/support/v8/renderscript` JNI bridge, "RenderScript JNI") | armeabi-v7a, x86 | Apache-2.0 | yes |
| `libBugly.so` | Tencent Bugly native crash reporter (`printBuglySoArch`, `CrashReport-Native`) | armeabi-v7a, x86 | vendor licence, terms not determined | yes |
| `libpingpp.so` | Ping++ payment SDK helper | armeabi-v7a, x86 | vendor licence, terms not determined | yes |
| `libweibosdkcore.so` | Sina Weibo SDK JNI (`Java_com_sina_weibo_sdk_net_HttpManager_calcOauthSignNative`) | armeabi-v7a, x86 | vendor licence, terms not determined | yes |

These are the only native libraries in the archived build. None of them belongs
to the Live2D engine: the Cubism 2.0 Java renderer is pure Java, and the only
RenderScript consumer in the tree is a bitmap blur helper. All ten files are tracked under `archived/decoded/lib/` as [legacy inputs](docs/development/external-assets-and-dependencies.md) §6.3.

## 5. Web runtime for the Live2D viewer — present locally, not redistributed

`tools/assets/live2d-viewer/index.html` and `voice.js` are written for this
project. Everything under `lib/` and `model/` is third-party and excluded from
Git.

| File | What it is | Version | Licence | Tracked |
|---|---|---|---|---|
| `pixi.min.js` | pixi.js, 2D WebGL renderer | 7.4.2 `[verified]` | MIT `[verified]` (file banner) | no |
| `pixi6.min.js` | pixi.js, 2D WebGL renderer | 6.5.10 `[verified]` | MIT `[verified]` (file banner) | no |
| `pixi-live2d-display.min.js`, `pixi-live2d-display.full.min.js` | Live2D display plugin for pixi.js | 0.4.0 `[verified]` | licence not determined | no |
| `live2dcubismcore.min.js` | Live2D Cubism Core | not determined | proprietary, (C) 2019 Live2D Inc.; the file states it is "Redistributable Code" under Live2D's own agreement `[verified]` | no |
| `live2d.min.js` | Live2D Cubism 2 runtime for the browser (minified, no banner) | not determined | licence not determined | no |

## 6. Local toolchain and tracked framework

| Tool | Version | Licence | Notes |
|---|---|---|---|
| apktool | 2.9.3 `[verified]` | Apache-2.0 | Decodes `app.apk` into `archived/decoded/` and rebuilds it. `<local>/dependencies/tools/apktool.jar` is a local copy only. Bundles commons-cli, commons-io, commons-lang3, commons-text, Guava (+ failureaccess, listenablefuture, jsr305, error-prone annotations, j2objc annotations), ANTLR 3 and StringTemplate 4 `[verified]` from the jar's `META-INF/maven/*/pom.properties` entries. |
| uber-apk-signer | 1.3.0 `[verified]` | Apache-2.0 | zipalign + debug/release signing of the rebuilt APK. Bundles `at.favre.lib:bytes` and the Android `apksig` classes `[verified]`. |
| jadx | 1.5.1 | Apache-2.0 | Produces the Java tree kept in the local archive (`<local>/decompiled/`). |
| JDK | Eclipse Temurin 17.0.20.1+1 `[verified]` | GPLv2 with Classpath Exception | Runs apktool, the signer and jadx. |
| Android SDK platform-tools | 37.0.1 `[verified]` | Apache-2.0 for the tools, plus Google's SDK terms | `adb` and `fastboot`; only needed for device work, not for the build. |
| Android framework file `1.apk` | 4.04 MB `[verified]` | extracted from the vendor APK | Tracked framework cache at `dependencies/framework/1.apk`; toolchain jars stay outside Git. |

## 7. How versions were established

- `archived/decoded/apktool.yml` carries the tool version (2.9.3), the target
  application's `versionName` 4.0.1, `versionCode` 114514, `minSdkVersion` 19 and
  `targetSdkVersion` 28.
- `archived/decoded/original/META-INF/*_*.version` (36 files) and
  `rxjava.properties` carry the exact AndroidX, Android Architecture Components,
  Material Components and RxJava versions.
- `archived/decoded/smali/okhttp3/**` carries the literal `"okhttp/3.11.0"`.
- `archived/decoded/smali_classes2/jp/live2d/Live2D.smali` carries the literal
  `"2.0.06"`.
- `archived/decoded/smali/com/alipay/sdk/app/PayTask.smali` and
  `com/alipay/sdk/cons/a.smali` carry `"15.6.8"`.
- Jar versions come from each jar's `META-INF/MANIFEST.MF`; the JDK version from
  the JDK's `release` file; platform-tools from `source.properties`.
- Library presence without a version literal stays at `not determined`. This
  document does not infer a version from a class-name shape.
- Where a library ships no documentation in this tree, the "what it does here"
  column is `[inferred]` from its package name and from the call sites that use
  it. Licence and version columns are never inferred this way.

## 8. Reporting an error in this inventory

If a component is missing, misattributed, or its licence is stated incorrectly,
report it as described in `SECURITY.md`. A correction in this file is a
legitimate and welcome change; an unsupported licence claim is a defect.

## 9. Independent Home inputs

[verified] The [pinned AOSP Launcher3](experiments/launcher3/README.md) is a separate source input, not code copied from the vendor fork. Copyright The Android Open Source Project. Apache License 2.0 per MODULE_LICENSE_APACHE2 and NOTICE. The [bootstrap](tools/build/prepare_home.py) retains upstream headers and packages NOTICE including the license in assets/Launcher3-NOTICE. The [patch](app/launcher3.patch) marks modified files: platform API adaptation, feature flags, private settings, local seeding, launch validation, profile changes, page retention and companion integration. Setup, manifest, launch policy, test bird and service controls are independently authored.

[verified] [Build declarations](app/build.gradle) select Android Support 28.0.0 (Android Open Source Project, Apache-2.0) and protobuf-javanano 3.0.0-alpha-7 (Google, New BSD). The [protobuf notice](app/src/main/assets/protobuf-NOTICE) accompanies the nano implementation and compiler; generated classes implement the upstream schemas. Protoc 3.0.0-alpha-3, Gradle 8.11.1 and Android Gradle Plugin 8.9.2 are build tools, not application dependencies. JUnit 4.13.2 is test-only. No new grant for vendor code, branding or artwork. Check transitive obligations again before any distribution.

## Sources

- [Launcher3 source and notices](https://android.googlesource.com/platform/packages/apps/Launcher3/+/51722a312d590cd591ae53a87dcf13c113e8407d/), [protobuf license](https://github.com/protocolbuffers/protobuf/blob/v3.0.0-alpha-3/LICENSE) and [nano POM](https://repo.maven.apache.org/maven2/com/google/protobuf/nano/protobuf-javanano/3.0.0-alpha-7/protobuf-javanano-3.0.0-alpha-7.pom).

- [Tracking decision](docs/decisions/0009-track-the-build-inputs-in-the-private-remote.md), [baseline](baseline/README.md), [samples](upstream/README.md) and [framework](dependencies/README.md).
- `archived/decoded/apktool.yml` (lines 1-20: tool version, sdkInfo, versionInfo)
- `archived/decoded/original/META-INF/*_*.version`, `original/META-INF/rxjava.properties`
- `archived/decoded/smali/`, `smali_classes2/`, `smali_classes3/` (package tree, file counts, version literals)
- `<local>/dependencies/lib/{armeabi-v7a,x86}/*.so` (symbol and string tables)
- `archived/decoded/assets/lottie/`, `archived/decoded/assets/fonts/`
- `<local>/dependencies/tools/apktool.jar`, `<local>/dependencies/tools/uber-apk-signer.jar` (`META-INF/MANIFEST.MF`, `META-INF/maven/**`)
- `tools/assets/live2d-viewer/lib/*.min.js` (version banners)
- `tools/assets/live2d-viewer/index.html`, `tools/assets/live2d-viewer/voice.js`
- `.gitignore` (this repository, exclusion classes 1.5, 1.6, 1.7)

### CityPicker weather index

The archive's city database is byte-identical (Git blob
`f6eeef3b6d06da5817057335fb08319bc5c3e0a9`) to the asset bundled by
[CityPicker 1.1](https://github.com/zaaach/CityPicker/tree/6d0edc66f854b33187fe2f29274d119b1001df42).
Its [published module metadata](https://github.com/zaaach/CityPicker/blob/6d0edc66f854b33187fe2f29274d119b1001df42/citypicker/build.gradle)
declares Apache-2.0. Ordinary debug derives only ordered city name/pinyin pairs.
The [attribution, modification notice and license](app/third-party/CityPicker-NOTICE)
accompany that projection. No upstream library, location SDK or service is included;
this identification is for the matched city asset, not a license determination for
every bundled dependency or Mimikko as a whole.
