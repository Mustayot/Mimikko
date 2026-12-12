# Launcher subsystem

The launcher is the primary product surface and the host of every other module. This
document covers: the two-layer launcher architecture, the `I*Service` plugin system,
how the character is bound into the workspace, the individual launcher surfaces
(drawer, allapps, workspace, float ball, quick menu), and how the official
"pure launcher" build `MimikkoUI 1.0.1` differs.

All counts are from enumerating `archived/decoded/` during the governance pass
`[verified]`.

## 1. Two layers, not one

| Layer | Package | Classes | What it is |
|---|---|---|---|
| AOSP Launcher3, forked | `com.android.launcher3` | **844** | The entire upstream launcher: `Launcher` (abstract, `extends com.android.launcher3.BaseActivity`), `Workspace`, `CellLayout`, `AppsCustomizePagedView`, drag-and-drop, widgets, `LauncherProvider`, backup agent. Not obfuscated. |
| Mimikko customisation | `com.mimikko.mimikkoui.launcher3` | **267** | Subclasses and additions written by Mimikko: the real home activity, the Mimikko workspace/cell layout, drawer, allapps, hotseat, top menu, quick menu, overpanel, app-hider, gesture layer, shadow layer. |

The whole Mimikko layer is 31.6% the size of the AOSP layer it sits on. Reading
launcher behaviour therefore means deciding, for any given behaviour, whether it is
AOSP upstream or a Mimikko override — the package prefix is the reliable answer.

### 1.1 `com.mimikko.mimikkoui.launcher3` breakdown

| Sub-package | Classes | Role |
|---|---|---|
| `customization` | 19 | `MimikkoLauncher`, its anonymous callbacks, the launcher-side interfaces `a`/`b`/`c` |
| `customization/workspace` | 13 | `MimikkoWorkspace`, `MimikkoCellLayout`, scroll listener data |
| `customization/allapps` | 39 | All-apps paged view, `RadioContainer` tab selector, alphabet/pinyin index |
| `customization/overpanel` | 18 | The pull-down "over panel" (`BottomPage`) |
| `customization/gesture/drawer/shortcut` | 44 | Gesture-drawer shortcut grid |
| `customization/gesture/drawer/quickmenu` | 29 | Quick-menu container and cards |
| `customization/gesture/core` | 3 | Gesture recognition core |
| `customization/gesture/drawer/menubase` | 2 | `QuickMenuProviderImpl` + base |
| `customization/apphider` | 21 | Hide-apps feature, password gate, dot UI |
| `customization/model` | 16 | `MimikkoLauncherModel` — loader bound to the AOSP `LauncherModel` pipeline |
| `customization/topmenu` | 9 | `TopMenuBar`, `CellDeleteDropButton` |
| `customization/hotseat` | 6 | `MimikkoHotSeat` |
| `customization/shadowlayer` | 4 | `ShadowLayerView` — the drop-shadow layer behind the character |
| `customization/widget/appwidgets` | 15 | Widget host plumbing |
| `views` | 19 | Mimikko's own `DrawerLayout` (AOSP-derived, customised) |
| `services` | 4 | `MimikkoLauncherOpenService`, `MimikkoAppListService` |
| root (`launcher3/`) | 6 | `MimikkoStartActivity`, `Launcher3AppLife` and lambdas |

## 2. Entry and activity resolution

`MimikkoStartActivity` is a translucent trampoline; `MimikkoLauncher` is the home
screen. The mechanics are in `app-lifecycle.md` §6. What matters here is the
consequence: **`MimikkoLauncher.onCreate` is the real launcher start**, and it is
guarded by a static single-instance check over `MimikkoLauncher.ckF`
(`MimikkoLauncher.smali:2295-2340`) that finishes any other live instance `[verified]`.

`MimikkoLauncher` implements `com.mimikko.mimikkoui.launcher3.customization.a`, the
launcher-side façade that every customisation component talks to (it exposes
`getActivity()`, `aiB()` → `TopMenuBar`, `aiw()` → `MimikkoHotSeat`, `ais()`/`ait()`,
`aiy()` → `Launcher.State`, and so on — `MimikkoLauncher.smali:1139-1253`)
`[verified]`.

## 3. The service-provider plugin architecture

The launcher is not compiled against its features. It discovers them through **two
independent mechanisms**, and confusing them is the most common source of "the feature
is there but disabled" bugs.

### 3.1 Mechanism A — `java.util.ServiceLoader` over `META-INF/services`

Fifteen contract files exist in `archived/decoded/META-INF/services/` (each duplicated
under `original/META-INF/services/`) `[verified]`. Their contents are the
implementations:

| Contract (file name = interface FQN) | Implementation(s) listed |
|---|---|
| `com.mimikko.launcher_settings_service.ISetDefLauncherDialogService` | `...feature_launcher_settings.service.SetDefLauncherDialogService` |
| `com.mimikko.mimikkoui.app_widget_providers.IPluginProvider` | `...weather_widget_feature.provider.WeatherPluginProvider`, `...servant_board_feature.provider.ServantBoardProvider` |
| `com.mimikko.mimikkoui.launcher_core_service.ILauncherCoreService` | `...launcher3.services.MimikkoLauncherOpenService` |
| `com.mimikko.mimikkoui.launcher_core_service.IMimikkoAppListService` | `...launcher3.services.MimikkoAppListService` |
| `com.mimikko.mimikkoui.launcher_info_assistent.providers.ILeftDrawerService` | `...fetaure_note.service.NoteDrawerServiceImpl` |
| `com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider` | `...launcher_info_assistant.ui.quickmenu.QuickMenuCardProvider`, `...ui.usercard.UserCardProviderImpl`, `...information_feature.function.dailyshare.DailyShareCardProvider` |
| `com.mimikko.mimikkoui.launcher_info_assistent.providers.IServicePage` | `...launcher_info_assistant.ui.servicepage.ServicePageImpl` |
| `com.mimikko.mimikkoui.providers.IEyeShieldProvider` | `...eyeshield.EyeShieldProviderImpl` |
| `com.mimikko.mimikkoui.providers.IFloatBallProvider` | `...float_ball.FloatBallProviderImpl` |
| `com.mimikko.mimikkoui.providers.IQuickMenuProvider` | `...launcher3.customization.gesture.drawer.menubase.QuickMenuProviderImpl` |
| `com.mimikko.mimikkoui.servant_service.IAppResumeService` | `com.mimikko.servant.utils.ResumeUtils`, `...weather_widget_feature.provider.AppResumeService` |
| `com.mimikko.mimikkoui.servant_service.IServantBindViewService` | `com.mimikko.servant.service.ServantBindViewService` |
| `com.mimikko.mimikkoui.servant_service.IServantService` | `com.mimikko.servant.service.ServantServiceImpl` |
| `com.mimikko.mimikkoui.share_service.IShareService` | `...share_feature.ShareService` |
| `com.mimikko.mimikkoui.user_service.IOutUserService` | `com.mimikko.user.service.OutUserService` |

Lookup is through two thin helpers:

- `def/ec` (`.source "LoaderUtils.java"`) — `k(Class)` returns the **first**
  implementation or `null` (`def/ec.smali:16-56`), `l(Class)` returns all of them as a
  `List`, skipping nulls (`:58-110`) `[verified]`.
- `def/bhj` (`.source "RouterUtils.java"`) — `ac(Class)` is the same
  first-only lookup (`def/bhj.smali:166` calls `ServiceLoader.load`) `[verified]`.

Note the multiple-implementation cases: `IPluginProvider` (2), `IServiceCardProvider`
(3), `IAppResumeService` (2). `ServiceLoader` iteration order is the order of lines in
the services file, so **the first match wins** — for `IAppResumeService` that means
`com.mimikko.servant.utils.ResumeUtils` shadows the weather provider `[verified]` for
the ordering fact, `[inferred]` for the behavioural consequence.

### 3.2 Mechanism B — manifest-declared AIDL services

Cross-process contracts are Android services with an intent-filter action equal to the
contract's fully-qualified name:

| Action | Service | Process |
|---|---|---|
| `com.mimikko.mimikkoui.launcher_core_service.ILauncherCoreService` | `com.mimikko.mimikkoui.launcher3.services.MimikkoLauncherOpenService` (`AndroidManifest.xml:71-75`) | main |
| `com.mimikko.mimikkoui.servant_service.IServantControllerService` | `com.mimikko.servant.service.ServantControllerService` (`:135-139`) | main |
| `com.mimikko.mimikkoui.wallpaper_service.IWallpaperService` | `com.mimikko.wallpaper.services.WallpaperServiceImpl` (`:236-240`) | `:mimikko` |

These are real AIDL (`ILauncherCoreService` and `IServantControllerService` both
`.implements Landroid/os/IInterface;` with generated `$Stub`/`$Stub$Proxy` classes)
`[verified]`.

Why two mechanisms: mechanism A is in-process and zero-cost (used for UI surfaces that
must be inflatable synchronously); mechanism B is needed because the `wallpaper` module
and the servant control plane have to survive the launcher's own process restarts
`[inferred]`. Note that `MimikkoLauncherOpenService` is registered in **both** — it has
a `META-INF/services` entry *and* a manifest action — which is a legitimate use: the
`ILauncherCoreService` line lets the singleton be located in-process, while the intent
filter lets other apps/processes bind to it `[verified]` for the registration,
`[inferred]` for the intent.

### 3.3 The contract shapes

Three interfaces define what a launcher "surface" is:

```
IServiceCardProvider                       // a card in the assistant panel
  c(Context, ViewGroup) -> c               // create the holder
  a(c, b)                                  // bind data
  a(b) -> boolean                          // should this card show?
  eg(Context) -> List                      // card metadata list
  getSpanCount() / getType() / ahi() / dispatchDestroy()
  (com.mimikko.mimikkoui.launcher_info_assistent.providers.IServiceCardProvider)

IServicePage                               // a full page in the panel
  f(Context, ViewGroup) -> ViewGroup
  onResume() / onPause() / onDestroy()

ILeftDrawerService                         // content of the left drawer
  a(Context, ViewGroup) -> d               // (d = view holder: getView/kR/aZ/agG/onHide/onResume)
```

All three live in `com.mimikko.mimikkoui.launcher_info_assistent.providers`
(typo'd `-ent`), and all are `[verified]`.

`IQuickMenuProvider` (`com.mimikko.mimikkoui.providers.IQuickMenuProvider`) is the
narrowest: `i(ViewGroup, int) -> View` and `c(View, boolean)` `[verified]`.

`IFloatBallProvider` (`com.mimikko.mimikkoui.providers.IFloatBallProvider`) has 8
methods — view creation (`b(Context, ViewGroup)`), enablement (`enable()`, `isEnable()`,
`agO()`), position persistence (`dQ(Context)`, `v(Context, int)`, `p(View, int)`) and
visibility gating (`dO`/`dP`) `[verified]`.

## 4. How the character is bound into the launcher

This is the mechanism that makes the app a companion rather than a plain launcher, and
it is entirely a plugin binding — the launcher code never references the Live2D classes.

```
MimikkoLauncher (activity)
  └─ creates ServantViewProxy
        def/azi  (.source "ServantViewProxy.java", extends def/azg "BaseBindViewProxy.java")
          constructor:84-92   IServantBindViewService svc =
                                 def/bhj.ac(IServantBindViewService.class)   // ServiceLoader
          j(CellLayout):574-...  view = svc.getServantView(context, callback)
                                 cellLayout.getFullScreenWidgetLayer().removeAllViews()
                                 ... addView(view)
        IServantBindViewService impl = com.mimikko.servant.service.ServantBindViewService
          getServantView():29-33  -> def/bkz  (.source "ServantViewPresenter.java")
          def/bkz holds  Lcom/mimikko/live2d/view/Live2dView  dib
        Live2dView  (.source "Live2dView.java", extends android.opengl.GLSurfaceView)
```

Verified points:

- `def/azi.smali:84-92` resolves the service by `def/bhj.ac(...)` and stores it in
  field `ctt` `[verified]`.
- `def/azi.smali:78-84` (`j(CellLayout)`) early-returns if the service is null and logs
  `"can't create servant widget view by invoke."` if `getServantView` returns null —
  i.e. **the character silently does not appear when the servant module is absent**,
  with only a debug log `[verified]`.
- `def/azi.smali:586-600` removes all existing children of
  `CellLayout.getFullScreenWidgetLayer()` before adding the character view — the
  character *is* a full-screen widget in the workspace cell layout, not an overlay
  window `[verified]`.
- `def/azi.smali:679-700` (`onDestroy`) calls `IServantBindViewService.onDestroy()` and
  unregisters from the event bus `[verified]`.
- `def/azi.smali:845-861` (`setDefault`) forwards to
  `IServantBindViewService.setDefault()` `[verified]`.
- `def/azi$1.smali:57` / `def/azi$2.smali:57` forward `onResume()` / `onPause()`
  `[verified]`.
- `com.mimikko.servant.service.ServantBindViewService` is a 187-line adapter that owns
  one `def/bkz` (`ServantViewPresenter`) and forwards all five interface methods to it
  `[verified]`.
- `def/bkz` `ServantViewPresenter` (`def/bkz.smali:24-26`) declares the field
  `dib:Lcom/mimikko/live2d/view/Live2dView;` and an
  `IServantBindViewCallBack dif` built in the constructor (`:52-56`) `[verified]`.

`IServantBindViewCallBack` has exactly one method, `overlayTouchLock(int)`
(`smali_classes2/com/mimikko/mimikkoui/servant_service/IServantBindViewCallBack.smali`)
`[verified]`. That single callback is the whole coupling between "a touch happened on
the character" and "the launcher should stop consuming touches" — which is why touch
behaviour around the character is a recurring issue in this app.

**Correction to prior material:** the note that the character is "composited over the
launcher" as an overlay is imprecise `[reported]`. It is a child of the workspace's
full-screen widget layer, inside the launcher window
(`def/azi.smali:586-600`) `[verified]`. There is no `TYPE_APPLICATION_OVERLAY` /
`WindowManager` path for the character. The float ball *is* an overlay; the character
is not.

## 5. The launcher surfaces

### 5.1 Workspace

`customization/workspace` provides `MimikkoWorkspace` (subclass of the AOSP
`Workspace`) and `MimikkoCellLayout` (subclass of the AOSP `CellLayout`) with its own
`State` enum `[verified]`. The full-screen widget layer that hosts the character is a
`CellLayout` feature, so the character and the icons share one layout pass — which is
why the character can be occluded by icons and why `ShadowLayerView`
(`customization/shadowlayer`) exists: it draws a soft shadow *behind* the character
without participating in icon hit-testing `[inferred]`.

### 5.2 All apps

`customization/allapps` (39 classes) is the app-drawer content: a paged view plus a
`RadioContainer` (the A/B/C tab selector visible in the app-drawer) and an
alphabet/pinyin side index. Pinyin matters because the app indexes Chinese app names
by initial; `Launcher3AppLife` kicks off a pinyin dictionary load in a background
executor at startup (`Launcher3AppLife.smali:42-47`, `def/zb`, `def/zo`) `[verified]`.
The dictionary itself is `assets/pinyin_dict.txt` (68 bytes — a stub; the real
dictionary comes from the library) `[verified]` for file size, `[inferred]` for the
stub interpretation.

Sizing and colour of the all-apps surface are exposed to other processes through
`IMimikkoAppListService` (`getAppIconPerRow`, `getAppListBackgroundColor`,
`getAppListIconTextColor`, `setAppIconsPerPage`, `setAppListBlurRadius`,
`setAppListTextSize`, `setRowsPerPage`, …) `[verified]`. That interface is a plain
Java interface, served by `MimikkoAppListService` — it is how *other* Mimikko apps
(e.g. a theme tool) can restyle the drawer.

### 5.3 Drawer

Two distinct drawers exist and they are easy to confuse:

- `com.mimikko.mimikkoui.launcher3.views.DrawerLayout` (19 classes) — Mimikko's fork
  of the AOSP `DrawerLayout`.
- The "left drawer" plugin surface: `ILeftDrawerService`, implemented by
  `com.mimikko.mimikkoui.fetaure_note.service.NoteDrawerServiceImpl` `[verified]`.
  The launcher draws nothing itself; the note module supplies the entire content.

So the left drawer *is* the notes module as far as the launcher is concerned. Removing
the note module removes the drawer content without any launcher change.

### 5.4 Quick menu and over panel

- Quick menu: `customization/gesture/drawer/quickmenu` (29 classes,
  `QuickMenuContainer`) plus `IQuickMenuProvider` implemented by
  `...gesture.drawer.menubase.QuickMenuProviderImpl` `[verified]`.
- Over panel: `customization/overpanel` (18 classes, `BottomPage`) — the pulled-down
  panel.
- Top menu: `customization/topmenu` (`TopMenuBar`, `CellDeleteDropButton`) `[verified]`.

### 5.5 Float ball

`com.mimikko.mimikkoui.float_ball` (63 classes) with
`FloatBallAppLife`, `FloatBallProviderImpl` and a `ScreenShootActivity`
(`AndroidManifest.xml`, exported, `taskAffinity="task_screen_shoot.mimikko.mimikkoui"`)
`[verified]`. The provider interface is `IFloatBallProvider` (§3.3). Because the float
ball is a `WindowManager` overlay (`SYSTEM_ALERT_WINDOW` permission is declared in the
manifest) it is the only launcher surface that can appear on top of *other* apps
`[inferred]` from the interface shape (`b(Context, ViewGroup)` returning a `View`
attached by the caller) and the required permission `[verified]`.

### 5.6 App hider

`customization/apphider` (21 classes): `AppHiderActivity`,
`AppHiderPasswordActivity` (both reachable from `https://mimikko.cn/apphider/...`
deep links), plus a `dots` sub-package for the hidden-app indicator `[verified]`.
Hiding is implemented in the launcher's own model layer, not by disabling packages —
`MimikkoLauncherModel` (`customization/model`, 16 classes) is the loader that filters
what reaches the workspace `[inferred]`; `com.android.launcher3`'s
`AppFilter`/`LauncherModel` remain the upstream machinery `[verified]` for existence.

### 5.7 Assistant panel

`com.mimikko.mimikkoui.launcher_info_assistant` (131 classes) plus the typo'd
`launcher_info_assistent` (9 classes) host the assistant surface: user card
(`ui/usercard`, 28 classes), service pages (`ui/servicepage`, 13), quick-menu cards
(`ui/quickmenu`, 4), card edit (`ui/cardedit`, 9), overscroll widget
(`widget/overscroll`, 9) and Bangumi/anime (`bangumi`, 45) `[verified]`. Service-card
content is contributed by three modules through `IServiceCardProvider` (§3.1) — so
"the assistant panel is empty" is a plugin-registration symptom, not a layout bug
`[inferred]`.

## 6. The official pure-launcher build (MimikkoUI 1.0.1-962)

`<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk` is a
genuine first-party artefact and is the single most useful comparison point in the
repository. Verified this pass by reading the APK directly:

| Measure | Pure launcher 1.0.1-962 | Full app (archived) | Evidence |
|---|---|---|---|
| zip entries | **1,645** | **2,393** | both enumerated `[verified]` |
| `classes*.dex` | 2 (`7,626,192` + `5,303,240` B) | 4 | both enumerated `[verified]` |
| `assets/` files | **11** | 49 | both enumerated `[verified]` |
| native libs | 1 (`lib/armeabi/libBugly.so`) | 10 (2 ABIs × 5) | both enumerated `[verified]` |
| package name | **`com.mimikko.launcher`** | `com.mimikko.mimikkoui` | binary manifest string pool `[verified]` |
| `live2d` / `Live2D` / `cubism` / `moc3` substring count in dex | **0 / 0 / 0 / 0** (both dex files scanned) | present | byte scan of the dex files `[verified]` |
| `android.intent.category.HOME` | present | present | string pool `[verified]` |
| `android.intent.category.LAUNCHER` | present | present | string pool `[verified]` |
| `AppLifeModule` mechanism | present (`com.mimikko.common.AppBaseLife`, `AnalyticsAppLife`, `EyeShieldAppLife`, `LauncherSettingsAppLife`, `NoteAppLife`, …) | present | string pool `[verified]` |

Two conclusions follow, and they are stronger than the prior write-up:

1. **The pure launcher is the same source tree, built without the servant module.**
   Its manifest still declares `com.mimikko.mimikkoui.*` feature classes
   (`...feature_launcher_init.activity.GuideActivity`,
   `...feature_launcher_settings.ui.activity.*`, `...eyeshield.setting.EyeShieldSettingActivity`,
   `...desktopresolver.*`, `...fetaure_note.NoteAppLife`) and the same `AppLifeModule`
   boot mechanism — only the *application id* was changed to `com.mimikko.launcher`
   `[verified]`. It is not a rewrite; it is the same monolith with the servant packages
   and the Live2D engine stripped.
2. **The stripping was by code removal, not by feature flag.** `live2d`, `Live2D`,
   `cubism` and `moc3` appear zero times in either dex file, and the 49 MB servant
   archive plus all Lottie character animations are gone (11 assets remain:
   `agreement.html`, `cncity.txt`, `pinyin_dict.txt`, `privacy.html`, and the six
   `note_edit`/`note_todo_edit` web-editor files) `[verified]`. Sizes of those 11 files
   match their full-app counterparts by name `[verified]` for presence, not compared
   byte-for-byte.

Prior material states the pure build has "34 activity/alias" and "7 services"
`[reported]` (`<local>/historical/research/launcher/官方纯净版_MimikkoUI1.0.1_取证与评估.md` §2). The AXML
component counts were not re-derived this pass because the manifest is binary and the
comparison was made from the string pool; what *is* verified is that its manifest
string pool contains **36 distinct strings ending in `Activity`** `[verified]`, so
"34" is at least in the right neighbourhood but should not be quoted as exact.

The signing claim — that `META-INF/MIMIKKOU.RSA` in 1.0.1-962 has the same public-key
SHA-256 as official 2.7.6 — is `[reported]`; it was not re-verified this pass (it needs
a PKCS#7 parser). It is stated as the decisive ownership evidence in the prior
document and nothing contradicts it.

### 6.1 Practical use

- Pure launcher = a launcher with **zero** dead-network surfaces in the desktop path.
  Everything that remains (workspace, icons, drawer, notes, album, wallpaper picker,
  eye shield, app hider, skin) is local `[reported]` for "local", `[verified]` for
  "the code that would need the network is absent".
- The pure launcher cannot host the character: no engine, no models, no
  `IServantBindViewService` implementation. `ServantViewProxy` would resolve `null`
  and log `"can't create servant widget view by invoke."` (`def/azi.smali:83`)
  `[verified]` for the code path, `[inferred]` for the runtime outcome on that build.
- Because the package id differs and both use `sharedUserId cn.mimikko.uid.shared`
  (declared in the full app; `cn.mimikko.uid.shared` is also present in the pure
  launcher's manifest string pool) `[verified]` for both manifest strings, the two can
  coexist as long as they are signed by the same certificate. If the archived build is
  re-signed with a debug key, they can no longer share the UID and the "coexist"
  story changes `[inferred]`.

## Sources

- `archived/decoded/META-INF/services/*` (15 files) and `archived/decoded/original/META-INF/services/*`
- `archived/decoded/smali/def/azi.smali` (`ServantViewProxy.java`, lines 24-100, 555-620, 670-700, 838-865)
- `archived/decoded/smali/def/azg.smali` (`BaseBindViewProxy.java`)
- `archived/decoded/smali_classes3/def/azi$1.smali`, `azi$2.smali`
- `archived/decoded/smali_classes3/def/bhj.smali` (`RouterUtils.java`, line 166)
- `archived/decoded/smali_classes3/def/ec.smali` (`LoaderUtils.java`, lines 16-110)
- `archived/decoded/smali_classes3/def/bkz.smali` (`ServantViewPresenter.java`, lines 1-60, 555-620, 670-700)
- `archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali` (header)
- `archived/decoded/smali/com/mimikko/servant/service/ServantBindViewService.smali` (whole file, 187 lines)
- `archived/decoded/smali/com/mimikko/mimikkoui/servant_service/IServantBindViewService.smali`, `IServantBindViewCallBack.smali`
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistent/providers/*` (interfaces)
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/providers/IFloatBallProvider.smali`, `IQuickMenuProvider.smali`, `IEyeShieldProvider.smali`
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_core_service/IMimikkoAppListService.smali`, `ILauncherCoreService.smali`, `LauncherDefine.smali`
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/**` (enumerated; class names cited inline)
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/Launcher3AppLife.smali:42-47`
- `archived/decoded/AndroidManifest.xml:56-62,71-75,135-139,236-240`
- `<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk` (zip enumeration, dex byte scan, binary manifest string pool)
- `<local>/upstream/official-2.7.6/兽耳桌面_官方原版_2.7.6.apk`, `<local>/baseline/archived.apk` (zip enumeration)
- `<local>/historical/research/launcher/桌面能力对比.txt`
- `<local>/historical/research/launcher/官方纯净版_MimikkoUI1.0.1_取证与评估.md`
- `<local>/historical/research/architecture/14_链路_皮肤包与商店.md`
