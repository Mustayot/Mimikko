# Architecture overview

Scope: the frozen implementation in `archived/decoded/` (apktool project of the
archived APK). Every count in this document was produced by enumerating that tree
during the governance pass of 2026-12-12 unless tagged otherwise.

Evidence tags follow SPEC §5: `[verified]`, `[reported]`, `[inferred]`,
`[unverified]`.

For new work, use the [product vision](../product/vision.md) and [feature inventory](../research/recovery-status.md). These module and component counts describe the modified [v19 reference](../research/version-lineage.md) only. They are neither a proposed module layout nor an instruction to retain network, analytics or payment integrations.

## 1. What the application is

`com.mimikko.mimikkoui` is a **home-screen replacement (Android Launcher) with an
embedded Live2D character companion**, plus a set of first-party feature modules
(notes, schedule, wallpaper, photo album, check-in, store, user account) and a
business layer (login, VIP, voice packages, exchange).

It is not a normal foreground app that happens to draw a mascot: it declares
`android.intent.category.HOME` and is designed to *be* the device home screen. The
character is injected as a widget into the launcher's own workspace
(`docs/architecture/launcher.md` §4).

### 1.1 Identity

| Item | Value | Evidence |
|---|---|---|
| Package | `com.mimikko.mimikkoui` | `archived/decoded/AndroidManifest.xml:1` `[verified]` |
| `versionName` / `versionCode` in the apktool project | `4.0.1` / `114514` | `archived/decoded/apktool.yml` `[verified]` |
| `platformBuildVersionCode` / `platformBuildVersionName` in the manifest | `8894` / `2.7.6` | `archived/decoded/AndroidManifest.xml:1` `[verified]` |
| `minSdkVersion` / `targetSdkVersion` | `19` / `28` | `archived/decoded/apktool.yml` `[verified]` |
| `compileSdkVersion` | `28` | `archived/decoded/AndroidManifest.xml:1` `[verified]` |
| `sharedUserId` | `cn.mimikko.uid.shared` | `archived/decoded/AndroidManifest.xml:45` `[verified]` |
| `backupAgent` | `com.android.launcher3.LauncherBackupAgent` | `archived/decoded/AndroidManifest.xml:45` `[verified]` |
| `appComponentFactory` | `android.support.v4.app.CoreComponentFactory` | `archived/decoded/AndroidManifest.xml:45` `[verified]` |
| apktool version used to produce the project | `2.9.3` | `archived/decoded/apktool.yml` `[verified]` |

The `4.0.1` / `114514` pair is not the shipped version. The manifest's
`platformBuildVersion*` pair (`8894` / `2.7.6`) is self-consistent with the official
2.7.6 build, while `4.0.1` / `114514` is not consistent with anything; the prior
pass concluded the version fields were overwritten by hand in 2023-05-01 while the
four `classes*.dex` were left byte-identical to the official build `[reported]`
(`<local>/historical/docs-planning/工程现状报告_给高级模型.md` §1.3). Only the resource and manifest
layers differ `[reported]`.

The one source-tree fact worth carrying forward is therefore: **read the version
strings as artefacts of repackaging, and the code as an authentic 2020 build.**

### 1.2 Scale that matters

| Measure | Value | Evidence |
|---|---|---|
| smali classes total | **16,160** | enumerated `[verified]` |
| `smali/` (dex 1) | 6,650 | enumerated `[verified]` |
| `smali_classes2/` (dex 2) | 6,078 | enumerated `[verified]` |
| `smali_classes3/` (dex 3) | 3,431 | enumerated `[verified]` |
| `smali_classes4/` (dex 4) | 1 (`def/lq.smali`) | enumerated `[verified]` |
| resource files under `res/` | 2,353 | enumerated `[verified]` |
| files under `assets/` | 49 | enumerated `[verified]` |
| native libraries under `lib/` | 10 (5 ABI × 2 ABIs) | enumerated `[verified]` |
| `META-INF/` files | 15 | enumerated `[verified]` |
| jadx Java tree (`<local>/decompiled/`) | 7,639 `.java` | `report-mimikko.txt:42` `[verified]` |

`smali_classes4` holding exactly one class is a ProGuard/main-dex artefact: the 4-dex
split is a build-tooling decision, not an architectural boundary. Do not read module
boundaries out of the dex split.

## 2. Layered structure

Four layers, distinguished by *who wrote them*, not by dex:

| Layer | Package roots | Classes | Role |
|---|---|---|---|
| Obfuscated application core | `def/` | 4,219 | The company's own code after ProGuard. Business logic, managers, helpers, the Live2D glue layer. |
| Feature modules | `com.mimikko.mimikkoui.*`, `com.mimikko.servant`, `com.mimikko.user`, `com.mimikko.wallpaper`, `com.mimikko.schedule`, `com.mimikko.common` | 3,016 | Named, readable, mostly un-obfuscated feature code with `I*Service` plugin contracts. |
| Launcher base | `com.android.launcher3.*` | 844 | AOSP Launcher3 fork. Not obfuscated; differs from upstream AOSP but is recognisably Launcher3. |
| Libraries and SDKs | `android.support`, `android.arch`, `androidx`, `io.*`, `okhttp3`, `retrofit2`, `kotlin*`, `skin.*`, `jp.live2d`, `org.*`, `com.*` (third party), `me.*`, `github.*` | 8,081 | Support library, RxJava 2, requery, okhttp/retrofit, Kotlin stdlib, Android-Skin-Loader, Live2D Cubism 2 SDK, vendor SDKs. |

`4,219 + 3,016 + 844 + 8,081 = 16,160` `[verified]`.

Note the inversion that trips up readers: **`def/` is the first-party code and the
`com.mimikko.*` packages are the modules**, whereas `com.android.launcher3` is
third-party (AOSP) and `jp.live2d` is the Live2D vendor's own package name, kept
verbatim. `def/` survives readability only because ProGuard was configured with
`-keepattributes SourceFile`, so each class still carries `.source "RealName.java"`;
that is what the prior deobfuscation pass exploited `[reported]`
(`<local>/historical/research/architecture/00_总纲与阅读指南.md` §3.1).

### 2.1 Top-level package table

Counted by first path segment under each `smali*/` root `[verified]`:

| Top-level package | Classes |
|---|---|
| `com` | 6,807 |
| `def` | 4,219 |
| `android` | 2,380 |
| `io` | 1,897 |
| `kotlin` | 340 |
| `okhttp3` | 201 |
| `retrofit2` | 100 |
| `org` | 79 |
| `skin` | 65 |
| `jp` | 25 |
| `androidx` | 20 |
| `github` | 15 |
| `me` | 12 |
| **total** | **16,160** |

`com` decomposes into 3,016 first-party classes plus 3,791 third-party classes; the
third-party half is dominated by `com.android` (844), `com.umeng` (702) and
`com.tencent` (425).

## 3. Module map — the real `com.mimikko.*` feature tree

Counted per second-level package under `com/mimikko/` `[verified]`. Column "what it
is" is derived from the class names, manifest components and `.source` attributes
actually present in each directory.

| Module | Classes | Responsibility |
|---|---|---|
| `mimikkoui.launcher3` | 267 | Mimikko's launcher customisation on top of AOSP Launcher3: main activity, workspace, allapps, drawer, hotseat, top menu, quick menu, app-hider, gestures, shadow layer, app-widget layer. See `launcher.md`. |
| `mimikkoui.information_feature` | 139 | Feed content: news list/detail/search, daily recommendation (`amway`), daily share, mini-game entry. |
| `mimikkoui.feature_launcher_settings` | 138 | The launcher's own settings screens (desktop, drawer, scroll, float ball, quick menu, backup/restore, help, about, develop). |
| `mimikkoui.launcher_info_assistant` | 131 | The assistant/service-card surface bound into the launcher: user card, quick-menu cards, service pages, Bangumi (anime) centre. Note the sibling typo'd package `launcher_info_assistent` (9 classes) which holds the `providers` interfaces. |
| `mimikkoui.photo_process` | 130 | Album, gallery, camera capture, "Durban" filter editor, camera `FileProvider`. |
| `mimikko.mimikkoui.note` (`fetaure_note`) | 103 + 27 | Rich-text note editor (WebView based) and to-do notes. `fetaure_note` (sic) is the activity/app-life package; `note` is the model/UI package. |
| `mimikkoui.feature_checkin` | 90 | Daily check-in, re-sign, sign records. |
| `mimikkoui.float_ball` | 63 | Floating ball overlay and its functions (screenshot, etc.). |
| `mimikkoui.task` | 57 | Task/kill-background utilities surfaced in the launcher. |
| `mimikkoui.weather_widget_feature` | 53 | Weather app-widget and its `IPluginProvider`. |
| `mimikkoui.schedule_library` | 50 | Schedule/alarm UI widgets shared by the schedule module. |
| `com.mimikko.schedule` | 119 | Schedule module proper: activities, alarms, audio picker, receivers. |
| `mimikkoui.ui_toolkit_library` | 48 | In-house UI toolkit: skin-aware widgets and the cross-process skin data service. |
| `mimikkoui.web_library` | 44 | WebView host activity, TBS/Sonic-backed web acceleration, JS bridge. |
| `mimikkoui.toolkit` | 37 | The AppLife module framework itself (`applife/*`), logging and process helpers. |
| `mimikkoui.eyeshield` | 35 | Blue-light filter / eye-shield overlay. |
| `mimikkoui.analytics` | 31 | Analytics and Bugly crash/upgrade integration. |
| `mimikkoui.share_feature` | 28 | Share sheet and share targets. |
| `mimikkoui.desktopresolver` | 25 | "Set as default launcher" resolution, incl. an EMUI-specific activity. |
| `mimikkoui.city_picker` | 25 | Amap-backed city picker. |
| `mimikkoui.feature_store` | 21 | Store WebView, commodity recommendation, Ping++/Alipay payment plumbing. |
| `mimikkoui.servant_board_feature` | 21 | Servant "board"/widget provider registered as an `IPluginProvider`. |
| `mimikkoui.servant_service` | 20 | Cross-process servant contracts: `IServantService`, `IServantBindViewService`, `IServantControllerService` (AIDL), `IAppResumeService`. |
| `mimikkoui.feature_launcher_init` | 19 | First-run guide and "what's new" activities. |
| `mimikkoui.launcher_core_service` | 13 | AIDL `ILauncherCoreService` / `IMimikkoAppListService` and their constants. |
| `mimikkoui.compressor` | 13 | Image/video compression. |
| `mimikko.servant` | 377 | **The character companion module.** Model loading, appearance/costume data, voice packages, motion, the presenter for the "my servant" page, the Live2D view host, the servant provider and services. See `character-assets.md`. |
| `mimikko.user` | 563 | Account system: login/register, bind/unbind, VIP, awards, feedback, task centre, custom skin, inviter. |
| `mimikko.wallpaper` | 147 | Wallpaper browser/search/collection/picker plus a wallpaper `WallpaperService`. |
| `mimikko.common` | 110 | Cross-cutting: `App`, `LocalResolver`, network (`ApiTool`, `ErrorCode`), settings, config/enums, event bus helpers. |
| `mimikko.live2d` | 26 | The in-house Live2D wrapper (`framework/*`, `view/Live2dView`). See `rendering-live2d.md`. |
| `mimikko.launcher_settings_service` | 3 | `ISetDefLauncherDialogService` contract. |
| `mimikko` (root) | 1 | — |

The rows above account for 2,974 of the 3,016 `com.mimikko.*` classes. The remaining 42
are nine single-purpose contract packages: `mimikkoui.launcher_info_assistent` 9,
`mimikkoui.servant_library` 9, `mimikkoui.wallpaper_service` 5,
`mimikkoui.providers` 5, `mimikkoui.share_service` 4,
`mimikkoui.app_widget_providers` 4, `mimikkoui.user_service` 3,
`mimikkoui.user_library` 2, `mimikkoui.wxapi` 1 `[verified]`. Eight of the nine are
pure interface packages for the ServiceLoader/AIDL contracts, which is why they are
tiny.

The `servant` module deserves the emphasis: at 377 classes it is the largest single
feature module and it is the reason the app exists as a *companion* rather than a
plain launcher.

Two naming irregularities are real and should not be "fixed": the package
`launcher_info_assistent` (with `-ent`) hosts the `providers` sub-package that the
`META-INF/services` registrations name explicitly, and `fetaure_note` is a typo in
the shipped source. Renaming either breaks `ServiceLoader` lookup.

## 4. Component topology (from the manifest)

Counted from `archived/decoded/AndroidManifest.xml` (333 lines) `[verified]`:

| Component kind | Count |
|---|---|
| `<activity>` | 121 |
| `<activity-alias>` | 1 |
| `<service>` | 12 |
| `<provider>` | 6 |
| `<receiver>` | 3 |
| `<meta-data>` (application level) | 24 |
| `<uses-library>` | 1 (`org.apache.http.legacy`, `required="false"`) |

### 4.1 Launcher intent filters

Two activities carry launcher semantics `[verified]`:

- `com.mimikko.mimikkoui.launcher3.MimikkoStartActivity` —
  `action.MAIN` + `category.LAUNCHER` + `category.LAUNCHER_APP` + `category.MONKEY`
  (`AndroidManifest.xml:46-54`). This is the icon entry point; it is a trampoline
  that finishes itself.
- `com.mimikko.mimikkoui.launcher3.customization.MimikkoLauncher` —
  `action.MAIN` + `category.HOME` (`AndroidManifest.xml:56-62`), `launchMode=singleTask`,
  `stateNotNeeded=true`, `clearTaskOnLaunch=true`, `resumeWhilePausing=true`. This is
  the actual home screen.

`MimikkoStartActivity` is `excludeFromRecents` with
`Theme.Translucent.NoTitleBar.Fullscreen`, so the trampoline is invisible.

### 4.2 Services

| Service | Process | Role |
|---|---|---|
| `com.mimikko.mimikkoui.launcher3.services.MimikkoLauncherOpenService` (`:71`) | main | Advertises `com.mimikko.mimikkoui.launcher_core_service.ILauncherCoreService`. |
| `com.android.launcher3.dynamicui.ColorExtractionService` (`:107`) | `:wallpaper_chooser` | Palette extraction after wallpaper change. |
| `com.android.launcher3.compat.WallpaperManagerCompatVL$ColorExtractionService` (`:108`) | `:wallpaper_chooser` | Platform-specific variant of the same. |
| `com.android.launcher3.notification.NotificationListener` (`:109`) | main | Notification dots/badges; guarded by `@bool/k`. |
| `com.mimikko.servant.service.ServantControllerService` (`:135`) | main | Exported AIDL `IServantControllerService`; drives character init and sound. |
| `com.mimikko.servant.service.BootstrapService` (`:140`) | main | Internal sub-service registry (see `app-lifecycle.md` §5). |
| `com.mimikko.wallpaper.services.WallpaperServiceImpl` (`:236`) | `:mimikko` | AIDL `IWallpaperService`. |
| `com.mimikko.mimikkoui.ui_toolkit_library.skin.service.UpdateMimikkoProcessSkinDataService` | `:mimikko` | Pushes skin palettes across processes. |
| `com.amap.api.location.APSService` (`:316`) | main | Amap location. |
| `com.liulishuo.filedownloader.services.FileDownloadService$SharedMainProcessService` (`:319`) | main | FileDownloader. |
| `com.liulishuo.filedownloader.services.FileDownloadService$SeparateProcessService` (`:320`) | `:filedownloader` | FileDownloader isolated variant. |
| `com.tencent.bugly.beta.tinker.TinkerResultService` | main | Tinker patch-apply result. |

### 4.3 Providers

| Authority | Class | Notes |
|---|---|---|
| `com.mimikko.mimikkoui.settings` | `com.android.launcher3.LauncherProvider` (`:69`) | Exported, guarded by `com.mimikko.mimikkoui.permission.READ_SETTINGS` / `WRITE_SETTINGS`. Holds workspace layout. |
| `com.mimikko.mimikkoui.servant` | `com.mimikko.servant.provider.ServantProvider` (`:142`) | Not exported; same custom read/write permissions. |
| `com.mimikko.mimikkoui` | `com.mimikko.user.provider.UserProvider` (`:215`) | Exported, guarded by `com.mimikko.mimikkoui.user.read` / `.write`. |
| `com.mimikko.mimikkoui.provider` | `android.support.v4.content.FileProvider` | Share-target file access. |
| `com.mimikko.mimikkoui.fileProvider` | `com.tencent.bugly.beta.utils.BuglyFileProvider` | Bugly patch/APK delivery. |
| `com.mimikko.mimikkoui.album.camera.provider` | `com.mimikko.mimikkoui.photo_process.album.provider.CameraFileProvider` | `multiprocess="true"`, camera output URIs. |

The `UserProvider` at `com.mimikko.mimikkoui` is the one that matters functionally:
it is the store behind `LocalResolver`'s `ContentResolver.call()` login-state channel
(`network-and-protocols.md` §6).

### 4.4 Receivers

Three, all Launcher3 machinery: `com.android.launcher3.InstallShortcutReceiver`
(`com.android.launcher.action.INSTALL_SHORTCUT`, permission
`com.mimikko.mimikkoui.permission.INSTALL_SHORTCUT`),
`com.android.launcher3.SessionCommitReceiver` and
`com.android.launcher3.AppWidgetsRestoredReceiver`.

### 4.5 Process topology

Four processes `[verified]` (counting `android:process` attributes):

| Process | Components pinned to it |
|---|---|
| *(default, `com.mimikko.mimikkoui`)* | everything not listed below, including the launcher, `servant` services and `UserProvider` |
| `:mimikko` | 22 components — the whole `wallpaper` module, `information_feature` news/game/share, `feature_store`, `ServantPageActivity`, TBS `VideoActivity`, `jungle.mediaplayer`, the skin-data service |
| `:wallpaper_chooser` | 2 (`ColorExtractionService` variants) |
| `:filedownloader` | 1 (`FileDownloadService$SeparateProcessService`) |

`:mimikko` is a *content* process: the heavy, network-and-WebView-driven screens were
deliberately isolated so a WebView OOM does not take the home screen down. That is a
design inference from the component set `[inferred]`, but it is consistent with the
fact that every `information_feature`/`feature_store`/`wallpaper` activity carries
`android:process=":mimikko"` while every `feature_launcher_settings` and
`launcher_info_assistant` activity does not.

### 4.6 The AppLifeModule registry

24 application-level `<meta-data>` entries, of which **14** have
`android:value="AppLifeModule"` `[verified]`. This is the app's own module system;
see `app-lifecycle.md` §3. Declared modules:

| Declared class | Manifest line |
|---|---|
| `com.mimikko.mimikkoui.launcher3.Launcher3AppLife` | 55 |
| `com.mimikko.servant.ServantAppLife` | 141 |
| `com.mimikko.mimikkoui.feature_launcher_settings.utils.DevelopAppLife` | 148 |
| `com.mimikko.mimikkoui.feature_launcher_settings.LauncherSettingsAppLife` | 149 |
| `com.mimikko.user.UserAppLife` | 168 |
| `com.mimikko.schedule.ScheduleAppLife` | 216 |
| `com.mimikko.mimikkoui.weather_widget_feature.WeatherWidgetAppLife` | 241 |
| `com.mimikko.mimikkoui.fetaure_note.NoteAppLife` | 264 |
| `com.mimikko.mimikkoui.float_ball.FloatBallAppLife` | 265 |
| `com.mimikko.mimikkoui.eyeshield.EyeShieldAppLife` | 267 |
| `com.mimikko.common.AppBaseLife` | 269 |
| `com.mimikko.common.DebugAppLife` | 270 |
| `com.mimikko.mimikkoui.analytics.AnalyticsAppLife` | 286 |
| `com.mimikko.mimikkoui.web_library.WebLibraryAppLife` | 291 |
| `com.mimikko.mimikkoui.task.TaskAppLife` | 299 |

### 4.7 Deep-link and callback surface

- `com.mimikko.common.SchemeFilterActivity` — `mimikko://`, `http(s)://www.mimikko.cn`.
- `AppHiderActivity` / `AppHiderPasswordActivity` — `https://mimikko.cn/apphider/main`
  and `/apphider/password`.
- `com.mimikko.mimikkoui.wxapi.WXEntryActivity` (exported, WeChat login/share) and
  `WXPayEntryActivity` (an `<activity-alias>` to
  `com.pingplusplus.android.PaymentActivity`).
- `com.tencent.tauth.AuthActivity` — `tencent1105785185` scheme (QQ login).
- `com.sina.weibo.sdk.share.WbShareTransActivity` — `ACTION_SDK_REQ_ACTIVITY`.
- `com.mimikko.mimikkoui.fetaure_note` note/to-do editor actions
  (`com.mimikkoui.mimikko.note.editor`, `.todo_edit`).
- `com.mimikko.mimikkoui.SERVANT_PAGE` — explicit servant-page action.

The `tencent1105785185` numeric is a QQ-connect app id embedded in the manifest; it
is public client identity, not a secret, but it does identify the build.

## 5. Third-party dependencies actually embedded

Verified by enumerating the package trees; versions are taken from a surviving
`BuildConfig`/version field where one exists, and marked `[unverified]` where the
obfuscated code no longer carries a version string.

| Dependency | Package | Classes | Version | Evidence |
|---|---|---|---|---|
| Android Support Library v4/v7/design | `android.support` | 2,329 | `[unverified]` (no version const survives) | enumerated `[verified]` |
| Android Architecture Components | `android.arch` | 51 | `[unverified]` | enumerated `[verified]` |
| AndroidX (parcelable, media, core) | `androidx` | 20 | `[unverified]` | enumerated `[verified]` |
| AOSP Launcher3 (forked) | `com.android.launcher3` | 844 | `[unverified]` | enumerated `[verified]` |
| RxJava 2 + RxAndroid | `io.reactivex` | 1,559 | `[unverified]` | `io/reactivex/Observable`, `io/reactivex/android` present `[verified]` |
| requery (SQLite ORM) | `io.requery` | 338 | `[unverified]` | enumerated `[verified]` |
| OkHttp | `okhttp3` | 201 | `[unverified]` | includes `okhttp3/internal/publicsuffix/publicsuffixes.gz` (see `apktool.yml` `unknownFiles`) `[verified]` |
| Retrofit 2 (+ Gson converter, RxJava2 adapter) | `retrofit2` | 100 | `[unverified]` | `retrofit2/converter/gson`, `retrofit2/adapter/rxjava2` present `[verified]` |
| Gson | `com.google.gson` | 190 | `[unverified]` | enumerated `[verified]` |
| Kotlin stdlib | `kotlin.*` | 340 | `[unverified]` | enumerated `[verified]` |
| Glide | `com.bumptech.glide` | 201 | **4.7.1** | version field in `smali/com/bumptech/glide/a.smali` `[verified]` |
| Lottie | `com.airbnb.lottie` | 116 | **2.7.0** | version field in `smali/com/airbnb/lottie/a.smali` `[verified]` |
| Umeng (analytics, common, socialize, QQ, WeChat) | `com.umeng.*` | 702 | `commonsdk` **1.0.2**; others `[unverified]` | `smali_classes2/com/umeng/commonsdk/BuildConfig.smali` `[verified]` |
| Tencent Bugly + Tinker hotfix | `com.tencent.bugly` | 214 | `[unverified]` | enumerated `[verified]` |
| Tencent Sonic (web acceleration) | `com.tencent.sonic` | 68 | **3.0.0** | `smali_classes2/com/tencent/sonic/sdk/BuildConfig.smali` `[verified]` |
| WeChat SDK | `com.tencent.mm` | 144 | `[unverified]` | enumerated `[verified]` |
| QQ connect | `com.tencent.connect`, `com.tencent.tauth` | 3 | `[unverified]` | enumerated `[verified]` |
| Sina Weibo SDK | `com.sina.weibo`, `com.umeng.socialize.sina` | 24 + | `[unverified]` | enumerated `[verified]` |
| Alipay SDK (+ mRPC, security SDK) | `com.alipay.*` | 249 | `[unverified]` | enumerated `[verified]` |
| Ping++ payment | `com.pingplusplus.android` | 53 | `[unverified]` | enumerated `[verified]` |
| Alibaba OSS | `com.alibaba.sdk.android.oss` | 278 (incl. ARouter routes) | **2.9.4** | `smali/com/alibaba/sdk/android/oss_android_sdk/BuildConfig.smali` `[verified]` |
| ARouter | `com.alibaba.android.arouter` | 70 of the above | `[unverified]` | enumerated `[verified]` |
| Amap location | `com.amap`, `com.autonavi` | 26 | `[unverified]` | enumerated `[verified]` |
| FileDownloader | `com.liulishuo.filedownloader` | 72 | `[unverified]` | enumerated `[verified]` |
| Android-Skin-Loader | `skin.support` | 65 | `constraint` module **1.0** | `smali_classes2/skin/support/constraint/a.smali` `[verified]` |
| EventBus / greenDAO | `org.greenrobot` | 26 | `[unverified]` | enumerated `[verified]` |
| AspectJ runtime | `org.aspectj.lang.reflect` | 35 | `[unverified]` | enumerated `[verified]` |
| Aho-Corasick | `org.ahocorasick` | 8 | `[unverified]` | enumerated `[verified]` |
| slf4j | `org.slf4j` | 5 | `[unverified]` | enumerated `[verified]` |
| Live2D Cubism 2 SDK | `jp.live2d` + `com.mimikko.live2d` | 25 + 26 | SDK **2.0.06** | `smali_classes2/jp/live2d/Live2D.smali` field `dLt` `[verified]` |
| PhotoView | `com.github.chrisbanes.photoview` | 20 | `[unverified]` | enumerated `[verified]` |
| RxLifecycle 2 | `com.trello.rxlifecycle2` | 33 | `[unverified]` | enumerated `[verified]` |
| PatternView | `com.uchia.patternview` | 30 | `[unverified]` | enumerated `[verified]` |
| CityPicker | `com.zaaach.citypicker` | 24 | `[unverified]` | enumerated `[verified]` |
| WheelPicker | `com.aigestudio.wheelpicker` | 23 | **1.1.2** | `smali/com/aigestudio/wheelpicker/a.smali` `[verified]` |
| SwipeMenu / YanRecyclerView | `com.yanzhenjie` | 66 | `[unverified]` | enumerated `[verified]` |
| BaseRecyclerViewAdapterHelper | `com.chad.library` | 55 | `[unverified]` | enumerated `[verified]` |
| Easing / EI interpolators | `com.daasuu.ei` | 18 | **1.0.0** | `smali/com/daasuu/ei/a.smali` `[verified]` |
| Elasticity views | `com.aleaf.eleastictyview` | 34 | **1.1** | `smali/com/aleaf/eleastictyview/a.smali` `[verified]` |
| Gallery layout manager | `github.hellocsl` | 15 | `[unverified]` | enumerated `[verified]` |
| CircleIndicator | `me.relex.circleindicator` | 12 | **1.2.2** | `smali_classes2/me/relex/circleindicator/a.smali` `[verified]` |
| SweetAlert | `com.dd` | 19 | `[unverified]` | enumerated `[verified]` |
| switch-button | `com.kyleduo` | 19 | `[unverified]` | enumerated `[verified]` |
| RoundedImageView | `com.makeramen` | 13 | `[unverified]` | enumerated `[verified]` |
| RxPermissions | `com.tbruyelle.rxpermissions` | 7 | `[unverified]` | enumerated `[verified]` |
| Media player / recorder | `com.jungle.mediaplayer` | 75 | `[unverified]` | enumerated `[verified]` |
| AndroidAsyncStream / annimon | `com.annimon.stream` | 98 | `[unverified]` | enumerated `[verified]` |
| Pinyin (com.googlecode) | `com.googlecode` | 50 | `[unverified]` | enumerated `[verified]` |

Two corrections to older notes:

1. Prior research listed the stack as "okhttp / retrofit / RxJava / requery /
   greenDAO / glide / umeng / bugly / weibo / wechat / alipay / pingpp / live2d"
   `[reported]`. All of those are present `[verified]`. What the list missed is
   **ARouter** (70 route classes), **Android-Skin-Loader** (65), **AspectJ**,
   **FileDownloader**, **Tencent Sonic**, **Alibaba OSS** and **Tinker** — the last
   three materially change the tamper surface.
2. `com.tencent.smtt` (TBS WebView kernel) is **referenced by the manifest**
   (`com.tencent.smtt.sdk.VideoActivity`) but **has no classes in the dex**
   `[verified]`. TBS is loaded at runtime by the SDK; the manifest entry alone does
   not mean the kernel is bundled.

### 5.1 Native libraries

Ten `.so` files, two ABIs (`armeabi-v7a`, `x86`), five libraries `[verified]`:

| Library | Purpose | Evidence |
|---|---|---|
| `libBugly.so` | Bugly crash/hotfix native side | ASCII string `Bugly` in file `[verified]` |
| `libpingpp.so` | Ping++ payment crypto | `com.pingplusplus.android.crypto.Crypt` calls `System.loadLibrary` `[verified]` |
| `librsjni.so` | RenderScript JNI glue | ASCII strings `RenderScript`, `rsjni` `[verified]` |
| `libRSSupport.so` | RenderScript support library | ASCII string `RenderScript` `[verified]` |
| `libweibosdkcore.so` | Sina Weibo SDK core | ASCII string `weibo` `[verified]` |

**No `arm64-v8a` directory exists in the archived APK or in the official 2.7.6 APK**
`[verified]` — see `rendering-live2d.md` §5, which also resolves the open question
about whether any `.so` belongs to the Live2D stack (it does not).

The two RenderScript libraries are orphans: **no `android.support.v8.renderscript`
package exists in the dex** (0 classes) `[verified]`, so nothing in the archived code
path loads them. They survive because the dependency was on the compile classpath and
ProGuard removed the Java side while the packaging step kept the `.so`.

## 6. What the architecture is *for*

Reading the module map as a whole, the shape is:

```
            +-------------------------------------------+
            |  AOSP Launcher3 (com.android.launcher3)    |  home screen, workspace,
            |                                           |  allapps, widgets, drag/drop
            +---------------------+---------------------+
                                  | subclass / override
            +---------------------v---------------------+
            |  Mimikko launcher customisation layer      |  MimikkoLauncher, workspace,
            |  (mimikkoui.launcher3.*)                   |  drawer, hotseat, top/quick menu
            +---------------------+---------------------+
                                  | ServiceLoader plugin contracts
   +------------------------------+------------------------------+
   |              |               |              |               |
 servant      float ball      eyeshield      notes/drawer     weather/servant
 (Live2D)     provider        provider       provider         board providers
   |
   +--> com.mimikko.servant.*  -->  com.mimikko.live2d.view.Live2dView  --> jp.live2d
```

Everything else — notes, wallpaper, album, schedule, check-in, store, account — hangs
off the same launcher as ordinary activities and services, most of them in the
`:mimikko` process. The "assistant" is not a separate app: it is a plugin surface
inside the home screen.

## Sources

- `archived/decoded/AndroidManifest.xml` (whole file, 333 lines; specific lines cited inline)
- `archived/decoded/apktool.yml` (whole file)
- `archived/decoded/smali/`, `smali_classes2/`, `smali_classes3/`, `smali_classes4/` — enumerated for all counts
- `<local>/dependencies/lib/armeabi-v7a/*.so`, `<local>/dependencies/lib/x86/*.so` — binary string scan
- `archived/decoded/META-INF/services/*` — plugin registrations
- `archived/decoded/smali/com/bumptech/glide/a.smali`, `smali/com/airbnb/lottie/a.smali`, `smali/com/aigestudio/wheelpicker/a.smali`, `smali/com/daasuu/ei/a.smali`, `smali/com/aleaf/eleastictyview/a.smali`, `smali/com/alibaba/sdk/android/oss_android_sdk/BuildConfig.smali`, `smali_classes2/me/relex/circleindicator/a.smali`, `smali_classes2/skin/support/constraint/a.smali`, `smali_classes2/com/tencent/sonic/sdk/BuildConfig.smali`, `smali_classes2/com/umeng/commonsdk/BuildConfig.smali`, `smali_classes2/jp/live2d/Live2D.smali` — version fields
- `<local>/baseline/archived.apk`, `<local>/upstream/official-2.7.6/兽耳桌面_官方原版_2.7.6.apk`, `<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk` — zip entry and ABI enumeration
- `<local>/_inventory/report-mimikko.txt` (out-of-Git inventory dump this pass was measured from)
- `<local>/historical/docs-planning/工程现状报告_给高级模型.md` §1.3, §2, §4
- `<local>/historical/research/architecture/00_总纲与阅读指南.md`
- `<local>/historical/research/launcher/桌面能力对比.txt`
