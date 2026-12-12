# Application lifecycle and startup path

This document traces the cold-start path from process creation to the visible home
screen, and the foreground/background transitions that follow. All line numbers are
physical line numbers in the cited `.smali` file unless explicitly marked as a Java
`.line` directive.

## 1. The path in one picture

```
Process fork
  └─ Application attachBaseContext
       AppLifeApplication.attachBaseContext            (AppLifeApplication.smali:22)
         ├─ MultiDex.install(...)                      (:29)
         ├─ new ApplicationDelegate()                  (:31)
         └─ delegate.e(application)                    (:41)
              └─ ManifestParser.Aa()                   (ApplicationDelegate.smali:71)
                   └─ for each <meta-data ...="AppLifeModule">
                        Class.forName -> newInstance -> enable() -> e(app)
                        sorted by eU() descending      (ApplicationDelegate.smali:82)

  └─ Application.onCreate
       App.onCreate                                    (App.smali:39)
         ├─ TimeRecorder.ix("App#onCreate")            (:43)
         ├─ App.bHt = this                (singleton)  (:48)
         ├─ super.onCreate()  ->  AppLifeApplication   (:51)
         │      └─ delegate.onCreate()                 (AppLifeApplication.smali:66)
         │           └─ for each enabled module: onCreate()
         ├─ registerActivityLifecycleCallbacks(...)    (:58)
         └─ ErrorCode.a(ActivityStackManager)          (:65)

  └─ Launcher intent
       MimikkoStartActivity.onCreate                   (MimikkoStartActivity.smali:22)
         ├─ ResolverUtil.isDefaultLauncher(this)       (:40)
         └─ startActivity(MimikkoLauncher, NEW_TASK)   (:65-82)
              └─ finishAffinity()                      (:92)

  └─ MimikkoLauncher.onCreate                          (MimikkoLauncher.smali:2279)
```

## 2. The `Application` class

`AndroidManifest.xml:45` declares `android:name="com.mimikko.common.App"` `[verified]`.

`com.mimikko.common.App` (99 lines) is a thin shell
(`smali/com/mimikko/common/App.smali`):

| Line | What it does |
|---|---|
| 39 | `onCreate()` entry |
| 43 | `TimeRecorder.ix("App#onCreate")` — start of a named timing span (`def/bhr`) |
| 48 | `sput-object p0, App->bHt` — stores itself as a process-wide singleton |
| 51 | `invoke-super` → `AppLifeApplication.onCreate()` |
| 54-58 | `ActivityStackManager.avl()` then `registerActivityLifecycleCallbacks(...)` — global activity-stack tracking (`def/bjl`) |
| 65 | `ErrorCode.a(ActivityStackManager)` — installs the network error-code callback |
| 70 | `TimeRecorder.end("App#onCreate")` |
| 75-96 | `onTerminate()`: clears the activity stack, calls `ErrorCode.XJ()`, unregisters the callbacks |

`onTerminate()` is unreachable on a real device (Android does not call it for
production processes); it matters only as a statement of intent `[inferred]`.

There is no `MainActivity`-style heavy initialisation in `App`. Everything functional
is done by the module system below.

## 3. The AppLife module system

This is the single most important structural fact about startup: **the app boots by
reflection over its own manifest.**

### 3.1 Configuration source

`smali/com/mimikko/mimikkoui/toolkit/applife/b.smali` is `.source "ManifestParser.java"`.
It reads the `<application>`'s `metaData` bundle and picks every key whose value is
the literal `"AppLifeModule"`:

```
b.smali:7    .field private static final aHq:Ljava/lang/String; = "AppLifeModule"
b.smali:181  iget-object v2, v1, Landroid/content/pm/ApplicationInfo;->metaData
b.smali:210  const-string v4, "AppLifeModule"
b.smali:213  ... metaData.get(key) ; "AppLifeModule".equals(value)
b.smali:32   Class;->forName(key)
b.smali:40   Class;->newInstance()
b.smali:65   "Expected instanceof AppLifeModule, but found: "
```

The **meta-data key is the fully-qualified implementation class name**. 14 such
entries exist (`overview.md` §4.6) `[verified]`.

Two details worth recording because they are repair hazards:

- The parser was cloned from Glide's `ManifestParser`. The exception string at
  `b.smali:245` is still `"Unable to find metadata to parse GlideModules"` `[verified]`.
- Instantiation is `Class.newInstance()` with no argument, so every module must have a
  public no-arg constructor. A module whose constructor throws takes the whole process
  down before any `try/catch` in `onCreate` can run `[inferred]` — class
  initialisation failures surface as `VerifyError`/`ExceptionInInitializerError` at
  class load, not as a normal exception.

### 3.2 Ordering

`ApplicationDelegate.e(Application)` builds the module list, then sorts it:

```
ApplicationDelegate.smali:71   b.Aa()                       // collect
ApplicationDelegate.smali:34   a(m1, m2) { return m2.eU() - m1.eU(); }   // descending
ApplicationDelegate.smali:82   Collections.sort(list, comparator)
```

`Collections.sort` is stable, so modules with equal `eU()` keep the order in which
`Bundle.keySet()` yielded them — which is a `HashMap` iteration order over the
manifest, i.e. deterministic for a given build but not meaningful `[inferred]`.

Measured `eU()` overrides `[verified]`:

| Module | `eU()` |
|---|---|
| `com.mimikko.common.AppBaseLife` | `0x2710` = 10 000 (`AppBaseLife.smali:476`) |
| `com.mimikko.mimikkoui.feature_launcher_settings.utils.DevelopAppLife` | `0xa` = 10 (`DevelopAppLife.smali:92`) |
| all others | inherit `0` from `AppLife.eU()` (`AppLife.smali`) |

`DevelopAppLife` also overrides `enable()` to return `def/bgp.afV()` (debug flag), and
`DebugAppLife` overrides `enable()` to a constant `false` (`DebugAppLife.smali:66`)
`[verified]`. So the effective boot order is:

1. `AppBaseLife` — always first, by two orders of magnitude.
2. `DevelopAppLife` — only in debug builds.
3. Everything else at priority 0.

### 3.3 `AppBaseLife` — the real base initialisation

`smali/com/mimikko/common/AppBaseLife.smali` (559 lines) is where the app actually
becomes usable.

`e(Application)` (`.method at :420`):

```
:424        super.e(app)   -> AppLife.e() stores the Application reference
:430-437    computes def/bgp.cST (verbose-log flag) from build type + logger
:438        LogUtils.setDebug(...)
:440        def/bgp.cSU = false
:443        Xh()  -> LogUtils.setDebug(def/bjm.avn()), register crash logger (def/bgl.a)
```

then `onCreate()` (`.method at :484`, calls `super.onCreate()` at `:488`):

| Step | Call | Purpose |
|---|---|---|
| `:520` | `ActivityStackManager.clearAll()` | wipe stale stack from a previous process |
| `:523` | `WZ()` | see below |
| `:530-537` | process-name branch: main process → `Xa()`; `":mimikko"` → `Xb()` | **per-process initialisation split** |

`WZ()` (`.method at :22`) is the important one — it is the ordered core-init sequence:

```
WZ():49      APPLICATION_ID = manifest <meta-data name="applicationId">, else packageName
WZ():~70     Xe()  -> VectorCompat (only if SDK_INT < 21)
WZ():~72     Xf()  -> def/atr.b(app)               // ARouter.init
WZ():~74     Xd()  -> LocalResolver.init(ctx, appId)  // content://<appId>
WZ():~76     Xc()  -> def/bja.b(app) + skin-change listener  // Android-Skin-Loader
WZ():~80     def/bfq.setDebug(...)                 // analytics debug flag
WZ():~84     ApiTool.ck(ctx)                       // stash application context
WZ():~86     ApiTool.a(callback)                   // install auth-invalid callback
```

Note that `LocalResolver.init` is called with `APPLICATION_ID`, which comes from the
`applicationId` meta-data (`AndroidManifest.xml` declares
`<meta-data android:name="applicationId" android:value="com.mimikko.mimikkoui"/>`).
That is why the login-state provider authority equals the package name
(`network-and-protocols.md` §6).

`Xa()` = main-process extra: `Xg()` creates the `mimikkoui` `NotificationChannel`
(API 26+ only). `Xb()` = the `:mimikko` process only logs
`"start init Mimikko Progress."` — the content process does not repeat the core init
`[verified]`.

## 4. Multi-dex handling

`AppLifeApplication.attachBaseContext` calls
`android.support.multidex.MultiDex.install(context)`
(`AppLifeApplication.smali:29`) `[verified]`.

Details:

- 16 support-multidex classes are present under
  `smali/android/support/multidex/` (including `MultiDex$V4`, `$V14`, `$V19`,
  `MultiDexExtractor`, `ZipUtil`) `[verified]`.
- `apktool.yml` lists `androidsupportmultidexversion.txt` under `unknownFiles`, which is
  the marker file `multidex` writes at build time `[verified]`.
- `minSdkVersion` is 19, so the `V19` install path (append to `ClassLoader.pathList`
  via reflection) is the one taken; `V4`/`V14` are dead code on any device the app can
  install on `[inferred]`.
- The `Application` class itself lives in **dex 1** (`smali/com/mimikko/common/App.smali`)
  as does `AppLifeApplication` and the whole `toolkit.applife` package, which is
  precisely what `MultiDex` requires: the `Application` must be resolvable before the
  secondary dex files are attached `[verified]`.
- The app is *not* configured for Android 5.0+ native multidex: there is no
  `android:vmSafeMode` / `multiDexEnabled` manifest evidence, and `MultiDex.install`
  is still called unconditionally `[verified]`.

Consequence for anyone patching smali: a new class placed in `smali_classes4/` (or any
secondary dex) is only visible after `MultiDex.install` completes. Classes referenced
from `attachBaseContext` must live in dex 1. This is a real constraint, not a theory —
the prior pass flagged it as untested `[unverified]`
(`<local>/historical/docs-planning/工程现状报告_给高级模型.md` §6.1 item 5).

## 5. Service start-up order

### 5.1 Declared services and who starts them

Nothing in `App.onCreate` explicitly starts a service. Services come up by three
separate routes `[verified]`:

1. **Bound by the launcher** — `MimikkoLauncherOpenService` exposes the
   `launcher_core_service.ILauncherCoreService` action
   (`AndroidManifest.xml:71`) and is also registered through
   `META-INF/services/com.mimikko.mimikkoui.launcher_core_service.ILauncherCoreService`
   containing the single line
   `com.mimikko.mimikkoui.launcher3.services.MimikkoLauncherOpenService` `[verified]`.
2. **Started by the servant module** — `ServantControllerService` and
   `BootstrapService` (`AndroidManifest.xml:135`, `:140`).
3. **Started by the platform** — `NotificationListener` (system binds),
   `ColorExtractionService` (job-scheduled), `APSService` (amap),
   `FileDownloadService` (on first download).

### 5.2 `BootstrapService` — an in-service sub-service registry

`smali_classes2/com/mimikko/servant/service/BootstrapService.smali` is not a
long-running worker. Its constructor registers two sub-services into a
`ConcurrentHashMap<String, com.mimikko.servant.service.a>` `[verified]`:

```
:30 constructor
:55 a(new def/ble(this))                                  // sub-service 1
:62 a(new FileManagerService(this))                       // sub-service 2
:124 a(sub)  -> map.put(sub.id(), sub)
:148 onCreate() -> map.forEach(onCreate)
:168 onDestroy() -> map.forEach(onDestroy)
:193 onStartCommand(...)
:139 onBind(...)
```

`def/ble` is an obfuscated class; the second sub-service,
`com.mimikko.servant.service.filesystem.FileManagerService`, is readable. So
`BootstrapService` is the servant module's *own* internal service container, spawned
inside the same OS `Service` so that starting one component starts the whole group
`[inferred]`.

### 5.3 `ServantControllerService` — the character control plane

`smali/com/mimikko/servant/service/ServantControllerService.smali` (~3,000 lines)
implements the exported AIDL `IServantControllerService`
(`initServant`, `playSound`, `registerUpdateServantEvent`,
`sendClientPausedNotification`, `sendClientResumedNotification`,
`unregisterUpdateServantEvent` — `smali_classes2/com/mimikko/mimikkoui/servant_service/IServantControllerService.smali`).
Key members: `onCreate` at `:2707`, `onDestroy` at `:2877`, `onStartCommand` at `:2968`,
`onBind` at `:2698`, `dump` at `:2618`.

The `dump(FileDescriptor, PrintWriter, String[])` override at `:2618` is how the app
exposes its internal state to `adb shell dumpsys` — useful for field diagnosis
`[verified]`.

### 5.4 `ServantAppLife` — what the module does at boot

`smali_classes2/com/mimikko/servant/ServantAppLife.smali` `[verified]`:

```
e(app)             :24-25  super.e(app);  com.mimikko.mimikkoui.servant_library.utils.c.init(ctx)
onCreate()         :107    super.onCreate(); log process name
                   :132-136 Live2dHelper.Yt().a(new ServantLive2dHelper(app))   // register model helper
                   :34     if (!def/bhh.fv(ctx)) return;                        // process gate
                   :38     com.mimikko.servant.utils.g.ck(ctx)                  // servant file util init
                   :39-46  post delayed (2000 ms) -> agD()
                   :50     axo()                                                // download init
axo()              :58-68  def/apc.bBo = def/bgp.afV();  def/anh.bD(ctx)         // CDownload init
```

`def/auc` is `.source "Live2dHelper.java"` — a singleton adapter registry holding one
`def/aua` implementation, which `ServantAppLife` sets to `def/bkw`
(`.source "ServantLive2dHelper.java"`) `[verified]`. That indirection is how the
Live2D model-file resolver is decoupled from the servant module; see
`rendering-live2d.md` §4.

The 2000 ms delayed runnable at `:39-46` is worth flagging for anyone diagnosing slow
starts: whatever `agD()` does is deliberately off the critical path.

## 6. Launcher activity resolution

`MimikkoStartActivity` (`smali_classes2/.../launcher3/MimikkoStartActivity.smali`,
102 lines) is a trampoline `[verified]`:

```
:22  onCreate(Bundle)
:30  super.onCreate
:37  LogUtils.i("MimikkoStartActivity", "onCreate in startLauncher")
:40  def/avq.df(context)              -> is this app the default launcher?
:44  if (!default) {
:47-55    desktopresolver.b.aal().cD(context)   -> second opinion from own resolver
:57-62    log "onCreate start new task launcher"
:65-69    new Intent(this, MimikkoLauncher.class)
:71-74    setAction("android.intent.action.MAIN")
:76-79    addFlags(0x10000000)        -> FLAG_ACTIVITY_NEW_TASK
:82       com.mimikko.common.utils.b.h(context, intent)
     } else {
:88       com.mimikko.common.utils.b.cq(context)   -> the "already default" path
     }
:92  finishAffinity()
:99  log "onCreate end startLauncher"
```

So the icon tap always ends in `MimikkoLauncher`, but the *mechanism* differs: as the
default launcher the app re-launches the home task, otherwise it starts a new task and
kills its own affinity `[verified]`.

`MimikkoLauncher` (`smali_classes2/.../launcher3/customization/MimikkoLauncher.smali`,
3,200 lines) is `extends com.android.launcher3.Launcher`, which is itself
`extends com.android.launcher3.BaseActivity` `[verified]`.
`onCreate(Bundle)` starts at `:2279`; the first thing it does after logging is take a
static monitor on `MimikkoLauncher.ckF` (a `List<MimikkoLauncher>`) and finish any
*other* live `Launcher` instance it finds (`:2295-2340`) — a single-instance guard
across configuration changes `[verified]`.

## 7. Foreground / background and shutdown

### 7.1 Global activity tracking

`ActivityStackManager` (`def/bjl`) is registered as an
`Application.ActivityLifecycleCallbacks` in `App.onCreate:58`. Its instance is shared
with the network layer (`ErrorCode.a(...)` at `:65`) and with
`EventBus`-style dispatch used throughout `def/`. It is the closest thing the app has
to a global "is anything visible" signal `[verified]` for the registration, `[inferred]`
for the semantics.

### 7.2 Launcher-specific transitions

`MimikkoLauncher` overrides the full set `[verified]`:

| Lifecycle | Line | Notable behaviour |
|---|---|---|
| `onCreate` | 2279 | single-instance guard, then AOSP `Launcher.onCreate` |
| `onStart` | 3072 | |
| `onResume` | 3015 | |
| `onPause` | 2994 | |
| `onStop` | 3103 | |
| `onDestroy` | 2433 | |
| `onNewIntent` | 2921 | |
| `onWindowFocusChanged` | 3124 | |
| `onAttachedToWindow` | 1949 | |
| `onDetachedFromWindow` | 2542 | |
| `onConfigurationChanged` | (not overridden — inherited) | |

Foreground/background of the *character* is not driven by the launcher's own
callbacks but by the plugin contract: `ServantViewProxy` posts `onResume`/`onPause`
to the `IServantBindViewService`
(`smali/def/azi$1.smali:57` → `onResume()`, `smali/def/azi$2.smali:57` → `onPause()`)
through the `def/bhp` handler, and `ServantBindViewService.onResume/onPause`
(`smali/com/mimikko/servant/service/ServantBindViewService.smali:37-52`) forward to
`ServantViewPresenter` (`def/bkz`) `[verified]`. See `launcher.md` §5.

The `:mimikko` content process receives its own
`sendClientPausedNotification` / `sendClientResumedNotification` calls over AIDL
(`IServantControllerService`), so pausing the launcher also quiets the content process
`[verified]` for the AIDL surface, `[inferred]` for the call sites, which live in
obfuscated `def/` code.

### 7.3 Shutdown

There is no `Application.onTerminate`-driven teardown that a user will ever observe.
The observable shutdown paths are:

1. `MimikkoLauncher.onDestroy` (`:2433`) — releases the workspace and the servant view
   proxy (`ServantViewProxy.onDestroy` at `def/azi.smali:679-700` calls
   `IServantBindViewService.onDestroy()` and unregisters from the event bus).
2. `ServantControllerService.onDestroy` (`:2877`) — stops sound and drops the AIDL
   binder.
3. `BootstrapService.onDestroy` (`:168`) — iterates the sub-service map and calls
   `onDestroy()` on each (`:76-90`).
4. Process death by the system, which is the normal case for a launcher. Nothing in
   `App` persists state on the way down; persistence is done eagerly by each module
   (`LocalResolver`, `SharedPreferences`, requery) `[inferred]`.

## 8. Corrections to prior material

- Prior notes state that `com.android.launcher3.**` contains **2,380 classes**
  `[reported]` (`<local>/historical/research/architecture/10_链路_App启动.md` §6). Measured:
  **844** classes under `com/android/launcher3` `[verified]`. The 2,380 figure is the
  size of the whole `android/*` top-level package (`android.support` 2,329 +
  `android.arch` 51 = 2,380) `[verified]`. The two numbers coincide numerically,
  which is how the error survived.
- Prior notes describe `AppLife` as "the module interface that every feature module
  implements", and list `a`/`b` as "internal helpers" `[reported]` (translated from
  the Chinese source). More precisely: `a` *is* the interface
  (`.source "IAppLife.java"`), `AppLife` is the convenience base class, and `b` is
  `ManifestParser` — the reflection loader `[verified]`. The prior text implies the
  module list is discovered some other way; it is discovered from the manifest.
- Prior notes give `App.onCreate` at "line 39" and `onTerminate` at "line 75"
  `[reported]`. Both confirmed `[verified]`.
- Prior notes say `MimikkoStartActivity` branches on "is default launcher -> open
  MimikkoLauncher directly" `[reported]`. Correct, with the nuance that both branches reach
  `MimikkoLauncher`; only the task mechanics differ (`NEW_TASK` vs in-place) `[verified]`.

## Sources

- `archived/decoded/AndroidManifest.xml:45,46-54,56-62,71,135,140,269,270`
- `archived/decoded/smali/com/mimikko/common/App.smali` (lines 13, 19, 28, 39-70, 75-96)
- `archived/decoded/smali/com/mimikko/common/AppBaseLife.smali` (lines 51-86, 94-166, 465-500, 476 `eU`)
- `archived/decoded/smali/com/mimikko/common/DebugAppLife.smali:66`
- `archived/decoded/smali/com/mimikko/mimikkoui/toolkit/applife/AppLifeApplication.smali` (lines 22-41, 60-66)
- `archived/decoded/smali/com/mimikko/mimikkoui/toolkit/applife/ApplicationDelegate.smali` (lines 34, 63-106, 177-210)
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/toolkit/applife/AppLife.smali`, `a.smali` (`IAppLife.java`)
- `archived/decoded/smali/com/mimikko/mimikkoui/toolkit/applife/b.smali` (`ManifestParser.java`, lines 7, 32, 40, 65, 142-245)
- `archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/utils/DevelopAppLife.smali:92,100`
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/MimikkoStartActivity.smali` (whole file, 102 lines)
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.smali` (lines 2279-2360, 2433, 2921, 2994, 3015, 3072, 3103, 3124)
- `archived/decoded/smali/com/android/launcher3/Launcher.smali` (header)
- `archived/decoded/smali_classes2/com/mimikko/servant/ServantAppLife.smali` (lines 24-68, 107-186)
- `archived/decoded/smali_classes2/com/mimikko/servant/service/BootstrapService.smali` (lines 30-70, 124-200)
- `archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali` (line index)
- `archived/decoded/smali/com/mimikko/servant/service/ServantBindViewService.smali:37-52`
- `archived/decoded/smali/def/azi.smali`, `azi$1.smali`, `azi$2.smali` (`ServantViewProxy.java`)
- `archived/decoded/smali_classes3/def/auc.smali` (`Live2dHelper.java`)
- `archived/decoded/smali_classes2/jp/live2d/Live2D.smali`
- `archived/decoded/apktool.yml`
- `<local>/historical/research/architecture/10_链路_App启动.md`
- `<local>/historical/docs-planning/工程现状报告_给高级模型.md` §6.1
