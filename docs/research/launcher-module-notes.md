# Launcher module notes: the first-party call chains

Companion to `launcher-upstream-identification.md`. That document answers *what
the launcher is built from*; this one records *how the first-party layer drives
it*, as call chains that were actually read out of the smali. Nothing here
replaces `docs/architecture/launcher.md` — it adds the seams that only became
visible once the AOSP base was identified as `android-8.1.0_r1`.

Pass date 2026-12-12. Line numbers are smali lines unless stated otherwise.

## 1. Where the launcher starts

```
AndroidManifest.xml:46  MimikkoStartActivity  (MAIN + LAUNCHER, translucent)
  MimikkoStartActivity.smali:22  onCreate(Bundle)
    :30  def/avq.df(context)                        -> is this app the default launcher
    :31  desktopresolver.b.aal().cD(context)        -> second opinion from the in-app resolver
    :34  new Intent(this, MimikkoLauncher.class), action MAIN, flags 0x10000000
    :37  com.mimikko.common.utils.b.h(context, intent)   -> start (not-default path)
         com.mimikko.common.utils.b.cq(context)          -> reuse home task (default path)
    :92  finishAffinity()

AndroidManifest.xml:56  MimikkoLauncher  (MAIN + HOME, singleTask, portrait, clearTaskOnLaunch)
  MimikkoLauncher.smali:2279  onCreate(Bundle)
    :2295-2340  static guard over MimikkoLauncher.ckF: finishes any other live instance
    then          super.onCreate -> com.android.launcher3.Launcher.onCreate
```

`[verified]` — `MimikkoStartActivity.smali:22-99`, `MimikkoLauncher.smali:2279-2340`,
manifest lines as cited. This is the same chain `docs/architecture/app-lifecycle.md`
§6 records; it is repeated here only as the entry point of the chains below.

## 2. The full-screen widget subsystem (how the character gets into the workspace)

The companion is a *page* in the workspace, and the whole apparatus is
first-party while the host is an AOSP `CellLayout` `[verified]`:

```
customization/c (MimikkoLauncherPresenter).smali:108  <init> -> new def/azf  FullScreenWidgetManager
MimikkoLauncher.smali:132  ch() -> def/azf.ch()
MimikkoLauncher.smali:137  a()  -> def/azf.b()
MimikkoLauncher.smali:143  b()  -> def/azf.a()
customization/c.smali:293 aiV() -> def/azf.b()
customization/c.smali:302 aiW() / :306 aiX() -> def/azf.aiW() / aiX()
customization/c$3.run:459 -> def/azf.aiT()      (deferred activation)
customization/c$4.run:470 -> def/azf.aiS()

def/azf  FullScreenWidgetManager
  a()/b() overloads (:31, :44) manage the live widgets
  emits the literal "com.mimikko.mimikkoui.servant_service.ServantUIService"

def/aze  FullScreenWidgetBindView.amj()
  :21  new def/azc  BaseFullScreenWidget
  :29  new def/azj  ServicePageProxy
  :~   new def/azi  ServantViewProxy          (only construction site in the dex)

def/azc  BaseFullScreenWidget.<init>
  :60  CellLayout.setBindFullScreenWidgetAction("…ServantUIService")

def/azi  ServantViewProxy.j(CellLayout)
  :86-87  cellLayout.getFullScreenWidgetLayer()
  resolves IServantBindViewService through def/bhj.ac(...) (RouterUtils / ServiceLoader)
  then attaches the Live2D view into that layer

def/azj  ServicePageProxy   -- the second full-screen widget (assistant/service page)
def/azb  MimikkoSpecWidgetsParser -- layout parser for the fork's widget tags
def/azh  CellLayoutListener       -- per-cell observer used by the manager
def/azn  OverViewQuickEntryTaskUtils.l():99 -> CellLayout.hz()
```

`[verified]` for every edge above except the one marked `:~`
(`code-index.py callers` on `Ldef/azi;-><init>`, `Ldef/azc;-><init>`,
`Ldef/azj;-><init>`, `Ldef/azf;`, `Lcom/android/launcher3/CellLayout;->getFullScreenWidgetLayer`).
Class names are from `.source` via `data/mappings/class-name-map.json`; the roles
stated in prose for `def/azj`, `def/azb`, `def/azh` are `[inferred]` from those
names, not from their bodies.

Three consequences worth carrying into any rebuild:

1. **Two full-screen widgets, not one.** `ServantViewProxy` (character) and
   `ServicePageProxy` (assistant/service page) are siblings under the same
   manager, which is why the workspace can host both a Live2D view and an
   assistant page.
2. **The AOSP side is deliberately dumb.** `CellLayout` stores an action string
   and an int, and answers `hz()` (`:7391-7420`) with "yes, this cell is bound to
   `ServantUIService`". Everything else is first-party. Removing the first-party
   side leaves a CellLayout that still compiles and simply never reports a
   servant cell.
3. **The workspace knows about the page.** `Workspace.getServantPage()` is called
   from `Workspace.aB(...)` at `:4314` (inside the drag/scroll path), so the
   servant page participates in ordinary workspace geometry and is not a special
   case in the view hierarchy `[verified]` for the call site.

## 3. The loader chain

`com.android.launcher3.model` is 8.1 code, and Mimikko subclasses it rather than
replacing it `[verified]` by superclass:

```
com.android.launcher3.ad            LauncherAppState
  -> LauncherModel                  (com.android.launcher3.LauncherModel)
     -> model/i LoaderTask          -> MimikkoLoaderTask (customization/model/f, extends model/i)
        rD()  (:962)                loadWorkspace: safe mode check, DB reset,
                                    "load_default_favorites", servant-page creation gate
        rF()  (:4552)               the run path
        alB() (:485)                builds the workspace data pair
        model/c BgDataModel         -> reads/writes the favourites row
           -> model/h LoaderResults -> Workspace.bindItems
        model/j ModelWriter
        model/a AddWorkspaceItemsTask -> MimikkoAddWorkspaceItemsTask (customization/model/b)
        model/m PackageUpdatedTask    -> MimikkoAllAppUpdatedTask (customization/model/d)
        model/e LoaderCursor          -> MimikkoLoaderCursor (customization/model/e)
```

`rD()` is the fork's `loadWorkspace`: its own log literals are
`"loadWorkspace: resetting launcher database"` and
`"loadWorkspace: loading default favorites"`
(`customization/model/f.smali:962-1100`) `[verified]`.

Two first-party state markers live in this chain:

- the favourites column `mimikkoUUID TEXT`, read/written by
  `MimikkoLoaderTask.rD()` and by
  `MimikkoSpecLauncherAppWidgetInfo.a(ContentWriter)`
  (`customization/widget/appwidgets/b`) `[verified]` by string query;
- the preference key `key_servant_page_has_created`, written in the same method,
  which is what stops the loader from creating a second servant page on every
  boot `[verified]` for the write, `[inferred]` for the guard reading.

## 4. The app drawer chain

```
AllAppsContainerView (AOSP)  -> MimikkoAllAppsContainerView (customization/allapps)
  customization/allapps/b MimikkoAllAppsTransitionController extends allapps/d
  customization/allapps/c MimikkoAlphabeticalAppsList      extends allapps/e
  customization/allapps/a MimikkoAllAppsFastScrollHelper
  customization/allapps/d MimikkoAppListAdapter   (RecyclerView.Adapter)
  customization/allapps/e MimikkoAppListCustomizeManager
  customization/b MimikkoAllAppsList extends com.android.launcher3.b (AllAppsList)
  customization/model/c MimikkoAllAppIconUpdateTask extends model/b (BaseModelUpdateTask)
```

`[verified]` for each `extends` in the table (superclass column of the code
index). `com.android.launcher3.Launcher` references
`MimikkoAllAppsContainerView` from 7 call sites — the highest caller→callee count
from an AOSP class to any single `com.mimikko.*` type, which is why the drawer is
the most tightly coupled surface `[verified]` (call-edge count per callee).

Hiding is a **favourites-row** operation, not a package-manager one
`[verified]` from the members: `customization/model/a AppHiderModel` builds
favourites `ContentValues` for a `ComponentName` + `UserHandle` pair
(`b(ComponentName,UserHandle,Z)ContentValues`), adds and removes those rows
through a `Handler` (`a`/`f`/`aI`/`c`) and keeps a `HashSet` of affected keys
(`alu()`); `customization/b MimikkoAllAppsList` adds entry points that take the
hidden-item contract `IAppInfo` on top of the AOSP `AllAppsList`
`[verified]` for the signatures, `[inferred]` for the user-visible effect.

Warning for anyone reading this area: the `.source` names overstate the code.
`customization/apphider/c` is a file called `Manager.java` that declares a
ten-method 2-D grid interface (`getRowCount`/`getColumnCount`/`getSize`,
`bs`/`bt` to read a cell, `aB`/`c`/`d` to write one, `clear`, `akc`) and has
**zero implementers, zero type references and zero call sites** in the dex — it
is not a hidden-app registry, and nothing in the build uses it
`[verified]` by `code-index.py` reference and caller queries.
`customization/shadowlayer/b` (`ShadowLayerManager`) likewise holds a list of
presenters and broadcasts one alpha value; it does not own a shadow bitmap
`[verified]`.

## 5. The façade every component talks to

`MimikkoLauncher` implements `com.mimikko.mimikkoui.launcher3.customization.a`
`IMimikkoLauncher` and answers with a fixed set of accessors
(`MimikkoLauncher.smali:1139-1253`) `[verified]`:

| Accessor | Returns | Reached by |
|---|---|---|
| `getActivity()` | `Activity` | all customisation components |
| `aiB()` | `TopMenuBar` field | top menu bar wiring |
| `ais()` | `MimikkoLauncherPresenter` field | presenter-driven features |
| `ait()` | `MimikkoAllAppsList` via `LauncherModel.alw()` | drawer features |
| `aiu()` | `def/ha` `ViewGroupFocusHelper` | keyboard focus drawing |
| `aiw()` | `MimikkoHotSeat` (the field is declared `com.android.launcher3.Hotseat`, then `check-cast`; `MimikkoHotSeat extends com.android.launcher3.Hotseat`) | hotseat features |
| `aiy()` | `Launcher.State` | state-dependent features |
| `setWidgetButton(View)` | stores the view only | widget plumbing |

The `check-cast` pattern in `aiw()` is worth remembering while reading this build:
AOSP-typed fields, first-party return types, cast at the boundary.

## 6. Process and service edges the launcher depends on

- `MimikkoLauncherOpenService` is registered **twice**: as a
  `META-INF/services` line for `ILauncherCoreService` and as a manifest
  `<service>` with the same action string, so it can be found in-process and
  bound from another process (`docs/architecture/launcher.md` §3.2; re-checked
  manifest `:71-75`) `[verified]`.
- `MimikkoAppListService` (`IMimikkoAppListService`) is the only launcher state
  other Mimikko apps can read and write (icon columns, rows per page, blur
  radius, text size) `[verified]` for the interface.
- The launcher does **not** call the wallpaper module: zero call edges from
  `com.android.launcher3.**` to `com.mimikko.wallpaper.**` exist in the index
  `[verified]` by query. The wallpaper relation is the `IWallpaperService` AIDL
  action in the `:mimikko` process instead.

## 7. Reading order for anyone picking this up

1. `docs/architecture/launcher.md` §1–§3 — the two layers and the plugin system.
2. `launcher-upstream-identification.md` §3–§7 — what is AOSP, what is not.
3. This document §2 and §3 — the two chains that carry the product.
4. `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.smali`
   — 3,200 lines, the single file that orchestrates all of it.

## Sources

- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/MimikkoStartActivity.smali:22-99`
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.smali:132-143, 1139-1253, 1213-1221, 2279-2340, 3193`
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/c.smali:108, 293-306`
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/f.smali:485, 962-1100, 4552`
- `archived/decoded/smali_classes3/def/azi.smali`, `def/azc.smali`, `def/aze.smali`,
  `def/azf.smali`, `def/azh.smali`, `def/azj.smali`, `def/azn.smali`, `def/azb.smali`
- `archived/decoded/smali/com/android/launcher3/CellLayout.smali:6899, 7391-7420`
- `archived/decoded/smali/com/android/launcher3/Workspace.smali:4287, 4314`
- `archived/decoded/AndroidManifest.xml:46-61, 71-75`
- `data/mappings/class-name-map.json` — `def/az*` → `.source` recovery
- `<local>/index/mimikko-index.sqlite` — `calls`, `methods`, `classes`, `strings`
  queries on the edges quoted above
- `docs/architecture/launcher.md` §1–§4; `docs/architecture/app-lifecycle.md` §6
