# Launcher upstream identification

Which open-source launcher the frozen desktop is built on, how much of it is
still upstream code, what Mimikko changed, and what importing an AOSP tag would
actually buy.

Pass date 2026-12-12. Evidence tags per `docs/development/documentation-style.md`.
Every count below was measured in this pass; the method that produced it is stated
in §2 and in the `## Sources` list, and the scratch outputs are retained in
`<local>/_scratch/launcher/`.

## 1. Verdict

| Question | Answer | Grade |
|---|---|---|
| Which upstream? | AOSP **`packages/apps/Launcher3`, tag `android-8.1.0_r1`** (Android 8.1.0 Oreo MR1), plus a small pre-Oreo compatibility layer kept alive for `minSdkVersion 19` | `[verified]` |
| How much of it survives verbatim in file inventory? | **310 of 310** AOSP 8.1 source files are present. 287 keep their package path under `com.android.launcher3`; the other 23 exist only in obfuscated form under `def/` (so they are *not* part of the "844 classes under `com.android.launcher3`" figure — see §3.1) | `[verified]` |
| Is the desktop core the same source as the official pure-launcher 1.0.1? | **Yes.** 844/844 class descriptors and 844/844 `.source` attributes are identical; only 9 anonymous/lambda classes differ. Different obfuscation seeds, different first-party feature set | `[verified]` |
| How much Mimikko code is on top of it? | `com.mimikko.mimikkoui.launcher3` 267 classes / 1,860 methods, plus edits *inside* AOSP classes in at least 92 of the 313 top-level launcher3 classes | `[verified]` |
| Can AOSP 8.1 sources be reused? | Yes for the whole launcher core; no for the 267-class Mimikko layer. Apache-2.0 permits reuse with attribution | `[verified]` for the inventory and the licence headers, `[inferred]` for the effort |

The headline correction to the repository's own description: the desktop is not
"an AOSP Launcher3 fork of unknown vintage". It is **Android 8.1.0_r1 Launcher3**
with a measurable, enumerable delta.

## 2. Method

Two independent measurements were taken.

**M1 — inventory diff against real AOSP tags.** The full source tree of
`platform/packages/apps/Launcher3` was downloaded per tag
(`/+archive/refs/tags/<tag>/src/com/android/launcher3.tar.gz`) and compared with
the set of `.source` attributes recovered from `archived/decoded`. Because the
frozen tree preserves the `SourceFile` attribute for 96.94 % of all classes
(`python tools\analysis\code-index.py stats <db>`), an obfuscated class can still
be named by the file it was compiled from.

**M2 — structural comparison of the shipped DEX files.** Class descriptors,
per-class member descriptors and `.source` attributes were read straight out of
`<local>/upstream/official-launcher-1.0.1/*.apk` with a hand-rolled DEX string
pool reader (`android.googlesource.com` style raw parsing of `string_ids`,
`type_ids`, `class_def`), then diffed against the code index.

Both measurements are reproducible offline; the AOSP tarball is 620,336 bytes for
`android-8.1.0_r1`.

## 3. Evidence: the 8.1 inventory match

`src/com/android/launcher3` at `android-8.1.0_r1` contains **310 `.java` files**.
The frozen tree carries **307 distinct `.source` values** for
`Lcom/android/launcher3/**` (844 classes, 349 of them in the bare package, all in
the `smali/` dex root `[verified]`: `code-index.py sql ... group by dex_root`).

| Set | Count | Content |
|---|---|---|
| Identical relative path in both | **287** | e.g. `CellLayout.java`, `allapps/AllAppsGridAdapter.java`, `model/LoaderTask.java` |
| Present in the APK, absent from 8.1 | 20 | `R.java`, `BuildConfig.java`, 9 pre-O `compat/` classes, 5 legacy root classes, `folder/GridFolderIconLayoutRule`, `shortcuts/ShortcutInfoBackport`, 2 parser artefacts |
| Present in 8.1, not under `com.android.launcher3` in the APK | 23 | exactly the whole `anim/`, `badge/`, `config/`, `keyboard/`, `logging/`, `provider/` packages |

The 23 "missing" files are not missing at all. Each one was found in `def/` with
the same `.source` value — 24 top-level obfuscated classes, 40 including their
inner classes `[verified]`:

```
def/gl  AnimationLayerSet.java        def/ha  ViewGroupFocusHelper.java
def/gm  CircleRevealOutlineProvider   def/hb  DumpTargetWrapper.java
def/gn  PropertyListBuilder.java      def/hc  FileLog.java
def/go  PropertyResetListener.java    def/hd  LoggerUtils.java
def/gp  RevealOutlineAnimation.java   def/he  UserEventDispatcher.java
def/gq  RoundedRectRevealOutlineProv  def/hg  ImportDataTask.java
def/gr  SpringAnimationHandler.java   def/hh  LauncherDbUtils.java
def/gs  BadgeInfo.java                def/hi  LossyScreenMigrationTask.java
def/gt  BadgeRenderer.java            def/hj  RestoreDbTask.java
def/gu  FolderBadgeInfo.java          def/gv  BaseFlags.java
def/gw  FeatureFlags.java             def/gx  CustomActionsPopup.java
def/gy  FocusIndicatorHelper.java     def/gz  FocusedItemDecorator.java
```

`def/` is the ProGuard `-repackageclasses` target (`docs/research/deobfuscation.md`),
so six whole AOSP packages were renamed and moved there while the rest of the
tree kept its names. That is an obfuscation artefact, **not** a Mimikko rewrite
`[inferred]` — the file names and the class shapes are AOSP's.

Net result: **310 / 310 = 100 % of the `android-8.1.0_r1` launcher3 file
inventory is accounted for** `[verified]`.

### 3.1 Package accounting — where the 844 classes actually live

`844` is the size of the whole `com.android.launcher3.**` subtree, **not** the
count under the bare `com.android.launcher3` package. Measured with
`code-index.py sql ... group by pkg` `[verified]`:

| Package | Classes | | Package | Classes |
|---|---|---|---|---|
| `com/android/launcher3` (bare) | **349** | | `com/android/launcher3/pageindicators` | 15 |
| `com/android/launcher3/util` | 63 | | `com/android/launcher3/dynamicui` | 12 |
| `com/android/launcher3/folder` | 60 | | `com/android/launcher3/allapps/search` | 10 |
| `com/android/launcher3/model` | 56 | | `com/android/launcher3/shortcuts` | 9 |
| `com/android/launcher3/compat` | 47 | | `com/android/launcher3/touch` | 8 |
| `com/android/launcher3/dragndrop` | 43 | | `com/android/launcher3/qsb` | 6 |
| `com/android/launcher3/allapps` | 35 | | `com/android/launcher3/views` | 6 |
| `com/android/launcher3/graphics` | 26 | | `com/android/launcher3/discovery` | 5 |
| `com/android/launcher3/widget` | 23 | | | |
| `com/android/launcher3/popup` | 22 | | | |
| `com/android/launcher3/notification` | 17 | | | |
| `com/android/launcher3/testing` | 17 | | | |
| `com/android/launcher3/accessibility` | 15 | | | |

Bare package **349** + **495** across the 20 sub-packages = **844**.

Two further groups are AOSP Launcher3 code that does **not** appear under the
`com.android.launcher3` prefix at all, and they must not be added to the 844:

| Group | Where | Classes |
|---|---|---|
| the six AOSP packages `anim/`, `badge/`, `config/`, `keyboard/`, `logging/`, `provider/` | `def/gl`–`def/hj` | **24** top-level (40 including inner classes) |
| the first-party launcher layer | `com.mimikko.mimikkoui.launcher3.**` | **267** |

So the desktop's class population is `844 + 24 + 267 = 1,135` classes, of which
**844 are AOSP in an AOSP package, 24 are AOSP in a first-party package, and 267
are first-party**. Every statement in this document that says "844" means the
first group only `[verified]`.

## 4. Evidence: why 8.1 and not 8.0, 7.1 or 9.0

Version-adjacent Launcher3 releases differ in package layout, and layout is
directly observable. Every row below was read from a real tag listing or tarball.

| Discriminator | 7.1.2 | 8.0.0 | **8.1.0** | 9.0.0 | Frozen tree |
|---|---|---|---|---|---|
| `allapps/search/` package | absent | absent | **present, 5 files** | present | present, 5 files `[verified]` |
| `allapps/SearchUiManager.java` | in `allapps/` | absent (has `DefaultAppSearchController`) | **in `allapps/`** | in `allapps/search/` | `allapps/g` = SearchUiManager `[verified]` |
| `allapps/LandscapeFastScroller.java` | absent | absent | **present** | present | present `[verified]` |
| `allapps/` file count | 14 | 15 | **12** | — | 12 `[verified]` |
| `discovery/` package | absent | absent | **5 files** | absent | exactly those 5 `[verified]` |
| `dynamicui/` files | 3 | 3 | **5** (adds `WallpaperColorInfo`, `ColorExtractionAlgorithm`) | — | 5 `[verified]` |
| `folder/` files | 5 | 6 | **12** | — | 13 = 12 + `GridFolderIconLayoutRule` `[verified]` |
| `notification/` files | — | 9, includes `SwipeHelper` and `FlingAnimationUtils` | **7, both gone** | — | exactly the 8.1 seven `[verified]` |
| `model/` files | 6 | 15 | **18** | — | 18 + 1 parser artefact `[verified]` |
| `shortcuts/` files | 9 | — | **8** | — | 9 = 8 + `ShortcutInfoBackport` `[verified]` |
| `util/` files | 35 | 38 | **39** | — | 39 `[verified]` |
| root package files | 103 (`LauncherClings`, `QsbBlockerView`, `DeferredHandler`, `AnotherWindowDropTarget`, `HolographicOutlineHelper` in root) | 104 | **81** (`HolographicOutlineHelper` moved to `graphics/`) | 81 | 81 + 8 extras; `HolographicOutlineHelper` in `graphics/` `[verified]` |
| `states/` package (LauncherState machine) | absent | absent | absent | **present** | absent `[verified]` |
| `config/` package | — | `BaseFlags` only | **`BaseFlags` only** | `BaseFlags` only | `BaseFlags` (`def/gv`) + `FeatureFlags` (`def/gw`) `[verified]` |

Two more structural fingerprints, both inside the code rather than the file list:

- **Workspace database schema.** The frozen `LauncherSettings.Favorites` CREATE
  TABLE string is AOSP 8.1's column list in AOSP's order — including the
  O-era `rank INTEGER NOT NULL DEFAULT 0` and `options INTEGER NOT NULL DEFAULT 0`
  — with exactly two columns added:
  `mimikkoUUID TEXT` after `appWidgetId`, and
  `curversion INTEGER NOT NULL DEFAULT 0` appended
  (`archived/decoded/smali/com/android/launcher3/al$d.smali`, `const-string`
  operands; AOSP side: `LauncherSettings.java` `addTableToDb`) `[verified]`.
  A 7.x base could not produce `rank`/`options`; a Mimikko-only table would not
  reproduce AOSP's column order.
- **`InvariantDeviceProfile` shape.** Fields `numColumns`, `numRows`,
  `numHotseatIcons`, `numFolderColumns`, `numFolderRows`, `gridSizeId`,
  `defaultLayoutId`, `demoModeLayoutId`, and the `@Deprecated`
  `minAllAppsPredictionColumns` are all present
  (`archived/decoded/smali/com/android/launcher3/y.smali:1-90`); the
  `@Deprecated` marker on `minAllAppsPredictionColumns` is the O-generation
  signature `[verified]` for presence, `[inferred]` for the version reading.

### 4.1 What is *not* 8.1 — the compatibility layer

Sixteen files in the tree have no 8.1 counterpart. They fall into three groups,
all consistent with a vendor build that must install on API 19:

1. **Pre-O `compat/` paths** that AOSP deleted when Launcher3 became
   platform-matched: `AppWidgetManagerCompatV16`, `LauncherActivityInfoCompat`,
   `LauncherActivityInfoCompatV16`, `LauncherActivityInfoCompatVL`,
   `LauncherAppsCompatV16`, `PackageInstallerCompatV16`,
   `PathInterpolatorCompatCreator`, `UserHandleCompat`, `UserManagerCompatV17`.
   Eight of the nine are present in AOSP 6.0.1's `compat/` package, which is the
   most likely source for a backport; `PathInterpolatorCompatCreator` is in
   neither 6.0.1 nor 7.1.2 nor 8.1 `[verified]` for all three listings,
   `[inferred]` for the backport reading.
2. **Legacy root helpers**: `AlphaUpdateListener` (an `AnimatorListenerAdapter`
   that fades a `View`), `TransitionStates` (a `Workspace.State` pair),
   `PaletteUtils` (extracts a dominant colour and returns a `WallpaperPartMode`),
   `WallpaperPartMode` (a two-boolean value object), `PageDragInterface`
   (a marker interface). None of the five appears in the 7.1.2, 8.0 or 8.1 root
   listings `[verified]` for absence; their origin is not established
   `[unverified]`. `PaletteUtils` demonstrably calls Mimikko utilities
   (`def/bgq` BitmapUtils, `def/bhw` WallpaperUtils, `def/bgl` LogUtils), so it
   was at least touched first-party `[verified]`.
3. **`folder/GridFolderIconLayoutRule`** and **`shortcuts/ShortcutInfoBackport`**:
   pre-Oreo implementations retained next to their 8.1 replacements
   `[inferred]`.

`def/gw` `FeatureFlags` is the one file that 8.1's `config/` does not ship, and it
is expected to be absent: 8.1's `config/BaseFlags.java` is `abstract` and its
javadoc says flags are "redefined in `{@link FeatureFlags}`" — the subclass lives
in the product tree, not the library tree. Its presence as an obfuscated class is
the normal AOSP arrangement, not a Mimikko invention `[verified]` for the javadoc
and the absence, `[inferred]` for the reading.

## 5. Corrections to existing project documentation

| Document statement | Correction | Evidence |
|---|---|---|
| `docs/architecture/launcher.md` §1: "`com.android.launcher3` — **844** classes … Not obfuscated" | 844 is the whole `com.android.launcher3.**` subtree; only **349** sit in the bare `com.android.launcher3` package (table in §3.1). "Not obfuscated" is wrong for the bare package: its top-level classes are renamed in place (`com.android.launcher3.y` = `InvariantDeviceProfile`), and six AOSP packages are renamed *and* repackaged into `def/`, so they are not part of the 844 at all. Sub-packages (`allapps`, `folder`, `model`, `widget`, …) did keep their names | `code-index.py stats` (349), `sql ... group by pkg` (844 total), `y.smali:3`, §3.1 |
| `docs/architecture/launcher.md` §2: the `aiB()`/`aiw()`/`aiy()` façade mapping | Re-verified and correct. `aiw()` declares `()Lcom/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat;` and reaches it by loading the `Hotseat`-typed field then `check-cast`ing — the pattern the façade uses for every subtyped surface | `MimikkoLauncher.smali:1213-1221` |
| "the launcher is an AOSP Launcher3 fork" (various) | True, and now dated: `android-8.1.0_r1` | §3, §4 |

## 6. Comparison with official MimikkoUI pure launcher 1.0.1-962

Measured on `<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk`
(2 dex, 11,301 classes).

| Measure | Value | Grade |
|---|---|---|
| `com.android.launcher3` classes | **844 in both** | `[verified]` |
| Identical class descriptor sets | 835 of 844; the 9 differences are all anonymous or lambda classes | `[verified]` |
| Difference worth naming | the archived `Launcher` has anonymous classes `$1`–`$40` plus `$7$1`; 1.0.1 has `$1`–`$41` plus `$8$1`. So 1.0.1's `Launcher.java` declares **one more anonymous class** than the archived build, and every later anonymous index shifts. Everything else is class-for-class identical | `[verified]` |
| Identical `.source` attribute per class | **844 / 844, zero mismatches** | `[verified]` |
| Obfuscation dictionary | Same: `com.android.launcher3.y` → `InvariantDeviceProfile.java` in both APKs | `[verified]` |
| Obfuscation seed for members | Different: the archived build names members `sC`, `iF`, `aZz`, `ckK`; 1.0.1 names them `Bd`, `ri`, `ckL`, `zX` — i.e. two separate ProGuard runs over the same input | `[verified]` |
| `com.mimikko.mimikkoui.launcher3` classes | 267 (archived) vs 193 (1.0.1) | `[verified]` |
| Launcher-layer classes present only in 1.0.1 (non-lambda) | **0** | `[verified]` |
| Launcher-layer classes present only in the archived build (non-lambda) | **42** | `[verified]` |

The 42 are, in full: the entire `customization/gesture/drawer/shortcut` package
(`ShortcutMenuContainer`, `ShortcutMenuAdapter`, `ShortcutMenuPoolAdapter`,
`ShortcutMenuItem`, `ShortcutMenuManager`, `ShortcutMenuAnimationUtil`,
`ShortcutMenuUtils` and their inners), the entire
`customization/widget/appwidgets` package (`MimikkoSpecAppWidgetHostView`,
`MimikkoSpecLauncherAppWidgetProviderInfo`, `MimikkoSpecAppWidgetManager`,
`MimikkoSpecLauncherAppWidgetInfo`, `MimikkoSpecWidgetsProvider`,
`MimikkoWidgetsModel`, `PluginMasterProxyManager`), the quick-menu provider
(`gesture/drawer/menubase/QuickMenuProviderImpl` and `menubase/a`), plus
`MimikkoLauncher$7`, `MimikkoAllAppsContainerView$5`, `MimikkoCellLayout$1`,
`customization/c$5` `[verified]`.

**Conclusion.** The desktop core is not merely "same lineage" — it is the same
source at the same obfuscation dictionary. 1.0.1 is that core minus the
shortcut-menu drawer, minus the plugin-hosted widget layer and minus the
quick-menu provider; the archived build adds them back. This sharpens the
`[reported]` claim in `docs/research/upstream-newline-study.md` §6 from "same
shell with the servant module stripped" to a per-package measurement.

## 7. What Mimikko changed

### 7.1 The two-layer structure, counted

| Layer | Package | Classes | Methods | Grade |
|---|---|---|---|---|
| AOSP Launcher3 8.1 (forked) | `com.android.launcher3.**` | 844 (313 non-inner) | 5,542 | `[verified]` |
| Mimikko launcher layer | `com.mimikko.mimikkoui.launcher3.**` | 267 (85 non-inner) | 1,860 | `[verified]` |
| AOSP classes renamed into `def/` | `def/g*`, `def/h*` | 24 + 16 inners | — | `[verified]` |

The Mimikko layer, per sub-package, summed from the code index (`267` total)
`[verified]`:

| Sub-package | Classes | Sub-package | Classes |
|---|---|---|---|
| `customization/gesture/drawer/shortcut` | 44 | `customization/workspace` | 13 |
| `customization/allapps` | 39 | `customization/topmenu` | 9 |
| `customization/gesture/drawer/quickmenu` | 29 | `launcher3` (root) | 6 |
| `customization` (root of layer) | 19 | `customization/hotseat` | 6 |
| `customization/apphider` | 19 | `customization/shadowlayer` | 4 |
| `views` | 19 | `services` | 4 |
| `customization/overpanel` | 18 | `customization/gesture/core` | 3 |
| `customization/model` | 16 | `customization/apphider/dots` | 2 |
| `customization/widget/appwidgets` | 15 | `customization/gesture/drawer/menubase` | 2 |

### 7.2 Edits inside AOSP classes

`[verified]` by call-graph: **92 of the 313** top-level `com.android.launcher3`
classes make at least one call into `def/` or `com.mimikko.*` (184 distinct
caller→callee pairs); 33 of those classes also carry a first-party type in a
method signature (only one class references such a type without calling it).
The heaviest seams are `dynamicui/a` → `def/bai` (`Range`) 81 calls,
`LauncherProvider$b` → `def/hh$a` (`LauncherDbUtils`) 35, `model/c` (`BgDataModel`)
→ `def/hb` (`DumpTargetWrapper`) 20, `Launcher` → `def/he`
(`UserEventDispatcher`) 16, `Launcher` → `com.mimikko.mimikkoui.launcher3.customization.allapps.MimikkoAllAppsContainerView` 7.

Method names are obfuscated inside these classes, so a name diff cannot enumerate
every addition. What it does prove is a **lower bound of 31 added public or
private methods** whose names were kept (a name that exists in the smali but not
in the AOSP file of the same class) `[verified]`:

| Class | Methods present in the APK, absent from the 8.1 file |
|---|---|
| `CellLayout` | `getFullScreenWidgetLayer`, `setBindFullScreenWidgetAction`, `getBindFullScreenWidgetAction`, `getContainerTypeForShortcuts`, `getTouchFeedbackView`, `getFixedPaddingLeft`, `getFixedPaddingTop`, `setNormalFixedSize` |
| `Workspace` | `getServantPage`, `getServicePage` (both `()Lcom/android/launcher3/CellLayout;`) |
| `PagedView` | `setIsDragToRemove(Z)`, `setOvershootTension(F)`, `setScreenSnapDuration(I)` |
| `LauncherAppsCompat` / `LauncherAppsCompatVL` | `getShortcuts`, `getShortcutIconDrawable`, `hasShortcutHostPermission`, `pinShortcuts`, `startShortcut` (deep-shortcut support backported into the compat layer) |
| `DragLayer` | `setQuickMenuTransitionController(Lcom/mimikko/…/gesture/core/a;)` |
| `DragView` | `setColorScale(ILandroid/graphics/ColorMatrix;)` |
| `ExtendedEditText` | `setNeedBlockTouchEvent(Z)` |
| `PageIndicator` / `PageIndicatorDots` | `setAnimateEnable(Z)` / `getNumPages()` |

### 7.3 The character injection point (the important one)

The companion is not an overlay window; it is a widget bound into a fork-added
layer of the **AOSP `CellLayout`** `[verified]`:

- `CellLayout` gains a `RelativeLayout` field (`tu`) exposed as
  `getFullScreenWidgetLayer()` (`CellLayout.smali:6899`, returning the field at
  Java source line 337), and a `String` field (`sZ`) plus an int (`sY`) exposed as
  `setBindFullScreenWidgetAction` / `getBindFullScreenWidgetAction`
  (`CellLayout.smali:8645`, `:6766`).
- `CellLayout.hz()Z` (`CellLayout.smali:7391-7420`) returns true only when the
  container type is `3` **and** the bind action equals the literal
  `com.mimikko.mimikkoui.servant_service.ServantUIService`. Five classes in the
  dex emit that literal; `CellLayout` is the only one of them in
  `com.android.launcher3`, the other four being the servant-side
  `ServantBindViewService` and three `def/` proxies `[verified]` by string-table
  query. That is how AOSP's cell layout knows it hosts the character rather than
  an ordinary app widget.
- The consumer side is `def/azi` (`ServantViewProxy.java`, extends
  `def/azg BaseBindViewProxy`), which resolves `IServantBindViewService` through
  `def/bhj` (`RouterUtils`) and adds the Live2D view into
  `getFullScreenWidgetLayer()` — documented in `docs/architecture/launcher.md` §4
  and re-checked here only at the seam `[verified]`.

Consequence for any rebuild: the character survives only if this CellLayout
extension is carried over. Plain AOSP `CellLayout` has neither the layer, the
bind action nor the container type.

### 7.4 Desktop layout, folders and icons

- **Default workspace is first-party XML.** `res/xml/h.xml` is a `<favorites>`
  document using two custom tags, `<folders>` and `<folderapp>`, and seeds
  **8 `<folder>` elements containing 119 `<folderapp>` entries** pre-grouping
  Chinese apps by category `[verified]` by counting elements in the file; the
  category reading of each folder (video/music, beauty/camera, social, games,
  shopping, tools, reading, life) is `[inferred]` from the package names inside
  it.
- **A custom layout parser handles them.** `MimikkoLayoutParser`
  (`com/mimikko/mimikkoui/launcher3/a`, `extends com.android.launcher3.j`
  = `DefaultLayoutParser`) declares the tag constants `"folders"` and
  `"folderapp"` (`a.smali:20,22`, dispatch at `:221,250`) `[verified]`.
  AOSP's own parser accepts `favorites` (the root), `favorite`, `shortcut`,
  `appwidget`, `folder`, `partner-folder` and `resolve`
  (`android-8.1.0_r1 DefaultLayoutParser.java`) and knows neither Mimikko tag.
- **The favourites table carries Mimikko's own identity column**:
  `mimikkoUUID TEXT` (§4), read and written by
  `MimikkoLoaderTask.rD()` (`customization/model/f.smali:962`, which also writes
  the preference key `key_servant_page_has_created`) and by
  `MimikkoSpecLauncherAppWidgetInfo.a(ContentWriter)` (`widget/appwidgets/b`) `[verified]`.
  `curversion` is the second added column.
- **Icon treatment** is 8.1's own (`graphics/LauncherIcons`, `IconNormalizer`,
  `IconShapeOverride`, `dynamicui` colour extraction) plus Mimikko's
  `MimikkoAllAppsList`, `MimikkoAppListAdapter` and
  `MimikkoAllAppIconUpdateTask` in the glue layer `[verified]`.

### 7.5 Gesture, drawer, quick menu, over panel, hotseat

| Surface | Class | Parent |
|---|---|---|
| Gesture drawer root | `views/DrawerLayout` (88 methods, the support-library `DrawerLayout` API) | `android.view.ViewGroup` |
| Gesture scroll | `customization/gesture/core/GestureDrawerLayout`, `core/a` `GestureScrollToController` | `views/DrawerLayout` |
| Quick menu | `customization/gesture/drawer/quickmenu/QuickMenuContainer` (+29 classes) | `RelativeLayout`; manager `quickmenu/d` extends `def/ayk` `BaseGestureManager` |
| Shortcut menu (archived only) | `customization/gesture/drawer/shortcut/ShortcutMenuContainer` (+44 classes) | `RelativeLayout`; manager `shortcut/d` extends `def/ayk` |
| Over panel | `customization/overpanel/BottomPage` (+18) | `FrameLayout` over a `ViewPager` |
| Top menu | `customization/topmenu/TopMenuBar`, `CellDeleteDropButton` | `RelativeLayout` / `FrameLayout` |
| Hotseat | `customization/hotseat/MimikkoHotSeat` | `com.android.launcher3.Hotseat` |

`[verified]` for every class/`.source`/superclass pair in the table
(`code-index.py sql ... where descriptor like 'Lcom/mimikko/mimikkoui/launcher3/%'`).
The provenance statement for `views/DrawerLayout` and `views/ViewDragHelper` is
`[inferred]` and deliberately weak: both classes carry the support-library API
(`DrawerLayout`'s 88 methods `addDrawerListener`, `openDrawer`,
`getDrawerViewOffset`, …; `ViewDragHelper`'s 53 methods `captureChildView`,
`smoothSlideViewTo`, `continueSettling`, …), but the dex cannot tell a copy from
an independent implementation of the same API, so neither is called "forked" or
"re-implemented" here `[verified]` for the method inventories, `[unverified]` for
the provenance.
`DragLayer.setQuickMenuTransitionController(gesture/core/a)` is the AOSP-side hook
that lets the drag layer animate into the quick menu `[verified]` for the
signature, `[inferred]` for the animation reading.

### 7.6 Widgets and the plugin host

`customization/widget/appwidgets` (15 classes in the archived build) replaces
AOSP's widget plumbing with a "spec" flavour:
`MimikkoSpecAppWidgetManager`, `MimikkoSpecWidgetsProvider`,
`MimikkoSpecWidgetsModel`, `MimikkoSpecAppWidgetHostView`,
`MimikkoSpecLauncherAppWidgetInfo`, `PluginMasterProxyManager`. `InfoDropTarget`
calls into `widget/appwidgets/a` directly `[verified]`. The whole package is
absent from the 1.0.1 build (§6), so this is the newest of the launcher features.

### 7.7 Wallpaper

The launcher side owns 8.1's wallpaper stack
(`compat/WallpaperManagerCompatVOMR1`, `WallpaperManagerCompatVL$ColorExtractionService`,
`dynamicui/WallpaperColorInfo`, `ColorExtractionService` declared in the manifest
with `android:process=":wallpaper_chooser"` at `AndroidManifest.xml:107-108`)
`[verified]`. The visible wallpaper surface lives in the separate
`com.mimikko.wallpaper` module (119 activity-package classes) and is reached
through the `IWallpaperService` AIDL action in the `:mimikko` process, i.e. **not**
through the launcher's own classes — no call edge from `com.android.launcher3` to
`com.mimikko.wallpaper` exists in the index `[verified]` by absence in the
call-edge query. `WallpaperPartMode` and `PaletteUtils` (§4.1) are the only
wallpaper-related fork helpers inside the launcher tree.

### 7.8 Entry chain (re-verified)

`AndroidManifest.xml:46-54` declares `MimikkoStartActivity` with
`android.intent.category.LAUNCHER` **and no HOME category**; `:56-61` declares
`MimikkoLauncher` with `android.intent.category.HOME`, `launchMode="singleTask"`,
`clearTaskOnLaunch="true"`, `screenOrientation="portrait"` `[verified]`. So the
icon tap hits the trampoline and the system home key hits the real launcher.
`MimikkoStartActivity.onCreate` (`MimikkoStartActivity.smali:22-99`) logs, asks
`def/avq.df(context)` whether the app is the default launcher, double-checks
through `desktopresolver.b.aal().cD(context)`, then either starts
`MimikkoLauncher` with `FLAG_ACTIVITY_NEW_TASK` (`0x10000000`) via
`com.mimikko.common.utils.b.h(...)` or takes the already-default path via
`com.mimikko.common.utils.b.cq(...)`, and finishes with `finishAffinity()`
`[verified]`. This matches `docs/architecture/app-lifecycle.md` §6 exactly.

### 7.9 Where the `.source` names overstate the code

The recovered `.source` attribute gives a file name, not a specification, and
three places in this layer proved that the hard way during review
`[verified]` by member and reference inspection:

| Class | Name suggests | Members actually show |
|---|---|---|
| `customization/apphider/c` | a manager, i.e. state that persists something | a 2-D grid interface (`getRowCount`, `getColumnCount`, `getSize`, `bs`/`bt` read a cell, `aB`/`c`/`d` write one, `clear`, `akc`) with **zero implementers, zero type references and zero call sites** in the dex `[verified]` |
| `customization/shadowlayer/b` | an owner of the shadow bitmap | a singleton that keeps a `List` of `IShadowLayerView` presenters and broadcasts one alpha value to them `[verified]` |
| `customization/model/a` | a filter over loader results | a builder of favourites `ContentValues` for a component/user pair plus add/remove calls through a `Handler`, with a `HashSet` of affected keys `[verified]` |

`data/mappings/symbols/launcher.json` records these with the matching status —
`apphider/c` is `candidate` / `low` with the rejected readings in `alternatives`,
the other two are `confirmed` but describe only what the members do.

## 8. Upstream reuse feasibility

### 8.1 What importing `android-8.1.0_r1` gives you

| Item | Coverage | Note |
|---|---|---|
| Launcher3 source files | **310 / 310 (100 %)** | the entire AOSP side of the desktop exists upstream, unmodified in 287 cases by path and in 23 cases by class file name |
| Classes | 844 class descriptors map onto 310 files | inner classes included |
| Must be re-created from other AOSP tags | 9 `compat/` classes + `GridFolderIconLayoutRule` + `ShortcutInfoBackport` + 5 legacy root helpers | 7.1.2 has `LauncherActivityInfoCompat*` in `compat/` `[verified]`; eight of the nine `V16`/legacy compat classes exist in 6.0.1's `compat/` `[verified]` |
| Must be written from scratch | **all 267** `com.mimikko.mimikkoui.launcher3` classes | 1,860 methods; no upstream counterpart |
| Must be re-edited into AOSP classes | ≥ 92 classes carrying first-party call edges, ≥ 31 named additions | lower bound (§7.2) |
| Must be re-authored | the R/`res` tree, the default-workspace XML, `mimikkoUUID`/`curversion` DB columns and their migration paths | the resources are obfuscated names (`res/xml/h.xml` → `@xml/h`), so they cannot be copied out of AOSP |

The measurable upper bound on "take it unchanged" is **752 of 844 classes = 89 %**
(844 minus the 92 with a proven first-party call edge). The lower bound is not
measurable: a class can be edited without ever calling first-party code — changed
constants, deleted methods — and 20 classes are not in 8.1 at all. Planning range
**87–89 %**, with the 92-class figure as the delta that is actually known.

Read as one sentence: the AOSP half is cheap, the Mimikko half is the product.

### 8.2 Licensing

- `android-8.1.0_r1` Launcher3 is Apache-2.0: **259 of its 310 `.java` files carry
  the standard `Licensed under the Apache License, Version 2.0` header**, verified
  in the downloaded tree; the remaining 51 are resources-adjacent or generated
  `[verified]`. The upstream repository is distributed under Apache-2.0
  `[reported]` — the repository root `LICENSE` file could not be fetched in this
  session (HTTP 404 on the tag path, then connection resets), so the header count
  is the evidence actually obtained.
- Apache-2.0 permits reuse, modification and redistribution including in a closed
  product, with the obligations: keep the licence and NOTICE, state changes, keep
  the patent grant, and do not imply endorsement. That makes an AOSP-based rebuild
  legally clean `[inferred]` from the licence text, not from a legal review.
- What Apache-2.0 does **not** cover: Mimikko's own launcher layer, its
  resources, the character bundle, the Live2D models and the `mimikko.cn` marks.
  Those remain the vendor's copyrighted material and are already treated as
  non-distributable throughout this repository
  (`docs/development/third-party-material.md`, `archived/README.md`).
- This repository must not gain a remote or a published artefact either way
  (`AGENTS.md` §9).

### 8.3 The practical seams a rebuild must reproduce

1. `CellLayout`'s full-screen widget layer, bind-action string and container type
   3 (§7.3) — otherwise no companion.
2. `mimikkoUUID` + `curversion` in the favourites table, plus the two paths that
   touch them (`MimikkoLoaderTask`, `MimikkoSpecLauncherAppWidgetInfo`) (§7.4).
3. `MimikkoLayoutParser`'s `folders`/`folderapp` tags and the default-workspace
   XML (§7.4).
4. The `IMimikkoLauncher` façade — `MimikkoLauncher` implements
   `customization/a` and exposes `getActivity()`, `aiB()→TopMenuBar`,
   `ais()→MimikkoLauncherPresenter`, `ait()→MimikkoAllAppsList` (reached through
   `MimikkoLauncherModel.alw()`), `aiu()→def/ha FocusIndicatorHelper`,
   `aiw()→MimikkoHotSeat`, `aiy()→Launcher.State` (`MimikkoLauncher.smali:1139-1253`)
   `[verified]`. Every customisation component talks to the launcher through it.
5. `minSdkVersion 19`: AOSP 8.1 Launcher3 is platform-matched; the compat layer in
   §4.1 is what makes an API-19 install possible.
6. The `META-INF/services` plugin contracts and the manifest AIDL actions
   (`docs/architecture/launcher.md` §3) — a rebuild that drops them silently loses
   the notes drawer, the float ball, the assistant cards and the character.

## 9. Risks and open items

| Item | Status |
|---|---|
| Per-class edit volume inside the 92 touched AOSP classes | **Unknown.** Obfuscated private methods defeat a name diff; a byte-level measurement needs a decompiled-and-recompiled comparison, which `docs/research/modernization-feasibility.md` §3 rules out as a compile path |
| Origin of `AlphaUpdateListener`, `PaletteUtils`, `PageDragInterface`, `TransitionStates`, `WallpaperPartMode` | `[unverified]`. Absent from 7.1.2, 8.0 and 8.1 root listings; 6.0.1 root could not be fetched this pass |
| Whether the vendor modified 8.1 files *as well as* adding to them (deletions, changed constants) | `[unverified]`. The DB schema and `CellLayout` show additions; deletions would need a per-method body comparison |
| AOSP `LICENSE` file content | `[reported]`; the fetch failed, the 259 Apache headers are the `[verified]` part |
| `config/FeatureFlags` (`def/gw`) | `[verified]` absent from 8.0/8.1/9.0 `config/`; `[inferred]` that it is the product-tree subclass the 8.1 javadoc expects |
| Runtime behaviour of anything here | `[unverified]`. No device was attached; nothing in this document was executed on hardware |

## 10. Verification against a checked-out upstream tree

Sections 3-5 identified the tag from the frozen build's own inventory. This pass
checked out the upstream source and matched it in the other direction, which is a
different and stronger test: every upstream file has to be findable in the build,
not merely every build class in upstream.

Four tags were cloned shallow into `<local>/upstream/` and matched with
`tools/analysis/upstream-match.py`:

```
git clone --depth 1 --branch <tag> \
  https://android.googlesource.com/platform/packages/apps/Launcher3 \
  <local>/upstream/launcher3-<tag>
python tools/analysis/upstream-match.py <local>/upstream/launcher3-android-8.1.0_r1 \
  --db <local>/index/mimikko-index.sqlite
```

| tag | files checked out |
|---|---|
| `android-7.1.2_r1` | 551 |
| `android-8.0.0_r1` | 589 |
| `android-8.1.0_r1` | 714 (310 `.java` under `src/com/android/launcher3`) |
| `android-9.0.0_r1` | 989 |

Against `android-8.1.0_r1` the match is complete `[verified]`:

| outcome | count |
|---|---|
| upstream `.java` files under the package | 310 |
| matched because the class kept its descriptor | 104 |
| matched only through the `.source` attribute (renamed into `launcher3/` or `def/`) | 206 |
| **upstream files with no counterpart in the frozen build** | **0** |

So the desktop core is not "similar to" AOSP Launcher3 8.1; every one of its 310
files is present in the build, and the 206 that lost their names can be traced
back by the file name ProGuard left behind.

The reverse direction finds 52 classes in the package with no upstream file, and
they split cleanly `[verified]`:

| group | count | reading |
|---|---|---|
| `-$$Lambda$...` | 10 | compiler-generated, not authored |
| `R` inner classes | 21 | generated resource table |
| compat family: `AppWidgetManagerCompatV16`, `LauncherActivityInfoCompat`, `LauncherActivityInfoCompatV16`, `LauncherActivityInfoCompatVL`, `LauncherAppsCompatV16`, `PackageInstallerCompatV16`, `UserHandleCompat`, `UserManagerCompatV17` | 8 classes | **present in `android-7.1.2_r1`, removed in 8.0** - the fork carries a 7.1.2 compat layer underneath 8.1 code |
| `AlphaUpdateListener` | 1 | present only in `android-9.0.0_r1` - a forward-port |
| `PageDragInterface` (3 classes), `PaletteUtils`, `TransitionStates`, `WallpaperPartMode`, `PathInterpolatorCompatCreator`, `GridFolderIconLayoutRule`, `ShortcutInfoBackport` | 7 classes | in **none** of the four tags; vendor-authored or from a fork that is not AOSP |

Section 9 listed five of those last files as unverified. This measurement extends
the list to seven and, more usefully, resolves the compat family: it is not vendor
code, it is Launcher3 7.1.2 code that survived into the 8.1 fork.

**What this changes for route C.** The reusable base is 310 upstream files, and it
is real source on disk rather than a hypothesis. But eight of the classes in this
package must *not* be taken from 8.1: they do not exist there, and compiling the
8.1 compat package in their place would silently change behaviour, because 7.1.2's
`V16` variants exist precisely because 8.0 replaced them with feature-tested
`VL`/`VO` classes. `AlphaUpdateListener` is the mirror case: it exists only in
9.0, so a reuse pass must either take it from 9.0 or re-implement it, and either
way that is a decision with a behaviour consequence rather than a copy.

## Sources

- `archived/decoded/smali/com/android/launcher3/**` — 844 classes, `y.smali`
  (`InvariantDeviceProfile.java` fields), `CellLayout.smali` (smali lines 6766,
  6899, 7391, 8645), `al$d.smali` (favourites CREATE TABLE), `Launcher.smali`,
  `LauncherSettings` inner classes
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/**` — 267
  classes; `MimikkoStartActivity.smali:22-99`,
  `customization/MimikkoLauncher.smali:1139-1253, 1213, 3193`,
  `customization/model/f.smali:962`, `MimikkoLayoutParser` (`launcher3/a.smali:20,22,221,250`)
- `archived/decoded/smali_classes3/def/g*.smali`, `def/h*.smali` — the 24
  repackaged AOSP classes and their `.source` attributes
- `archived/decoded/res/xml/h.xml` — default workspace, 8 `<folder>`, 119 `<folderapp>`
- `archived/decoded/AndroidManifest.xml:45-61, 63, 69, 71-75, 92-121`
- `archived/decoded/apktool.yml` — `minSdkVersion: 19`, `targetSdkVersion: 28`
- `data/mappings/class-name-map.json` — `def/` → `.source` recovery, 4,219
  entries, 3,645 with an original name
- `<local>/index/mimikko-index.sqlite` — `classes`, `methods`, `calls`,
  `strings` tables; queries recorded in §1–§7
- `<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk` —
  class descriptors, `.source` attributes, member descriptors (DEX string pool)
- `android.googlesource.com/platform/packages/apps/Launcher3` — tags
  `android-6.0.1_r1`, `android-7.1.2_r1`, `android-8.0.0_r1`, `android-8.1.0_r1`,
  `android-9.0.0_r1`; `src/com/android/launcher3.tar.gz` for 8.1.0_r1 (620,336 B,
  310 `.java` files) plus per-directory `?format=JSON` listings for the other tags
- `<local>/_scratch/launcher/` — this pass's scratch: `l3-all.txt`,
  `o101-srcmap.json`, `arch-srcmap.json`, `aosp81/`, `aosp/*.json`,
  `extra-methods.json`, `cmp81.py`, `sigs.py`
- `docs/architecture/launcher.md` §1, §2, §4, §6; `docs/architecture/app-lifecycle.md`
  §6; `docs/research/version-lineage.md` §2.1; `docs/research/upstream-newline-study.md` §6;
  `docs/research/deobfuscation.md`; `docs/research/modernization-feasibility.md` §3;
  `docs/development/third-party-material.md`; `AGENTS.md` §2, §6, §9
