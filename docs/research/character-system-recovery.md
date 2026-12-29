# Character system recovery: engine, render path, interaction, assets, migration

Scope: the character ("servant") subsystem of the frozen implementation in
`archived/decoded/`. This document answers four questions with evidence: which Live2D
engine the build actually contains, how a model gets from the encrypted pack to
pixels, where the interaction and state model lives, and what the long-term risk of
carrying an old Cubism engine is. The machine-readable symbol table that accompanies
this document is `data/mappings/symbols/character.json`.

Every count below was produced this pass either by a `code-index.py` query over
`<local>/index/mimikko-index.sqlite` or by reading the cited smali lines. Prior
project material is quoted as `[reported]` and not promoted.

## 1. Engine identity and version

**Conclusion: the renderer is the Live2D Cubism 2 Java SDK, self-identifying as
version `2.0.06`, with the 2.1 draw method selected by default. It is 100 % Dalvik
bytecode and contains no native component.** `[verified]`

### 1.1 The two package roots

| Package | Classes | Methods | Dalvik instructions | `.source` present |
|---|---|---|---|---|
| `jp/live2d` (vendor SDK core) | 25 | 211 | 8,475 | **no** (0 of 25) |
| `com/mimikko/live2d` (Mimikko's glue port) | 26 | 218 | 8,085 | yes (26 of 26) |
| **total** | **51** | **429** | **16,560** | 26 of 51 |

`[verified]` — counted from the index (`classes`, `methods`, `insns`, `source_file`
columns); instruction totals are the sum of `methods.insns` per package.

The obfuscation split is the diagnostic: no `jp/live2d` class carries a `.source`
attribute, so that package mixes the vendor's own readable names (`Live2D`,
`ALive2DModel`, `PhysicsHair`, `EyeBlinkMotion`) with single-letter internals (`a`, `b`,
`motion/a`…). Every one of the 26 `com/mimikko/live2d` classes, by contrast, carries a
`.source` attribute naming a recognisable file (`L2DBaseModel.java`,
`L2DViewMatrix.java`, `Live2dManager.java`, …). That is the signature of a vendor binary
dropped in as-is plus first-party code compiled with source attributes kept.
`[verified]` for the attributes, `[inferred]` for the provenance split.

### 1.2 The version string, and what "Cubism 2.1" actually means here

```
archived/decoded/smali_classes2/jp/live2d/Live2D.smali:52
  .field public static final dLt:Ljava/lang/String; = "2.0.06"
archived/decoded/smali_classes2/jp/live2d/Live2D.smali:167
  aLo() returns the same literal "2.0.06"
archived/decoded/smali_classes2/jp/live2d/Live2D.smali:139-141
  <clinit> sets dLO = Live2D$DrawMethodVersion.DEFAULT_2_1
```

`[verified]` — read this pass. So the precise statement is: **SDK 2.0.06, whose default
*draw method version* is the 2.1 one**, and which consumes Cubism 2.1-era containers
(`.moc`, `.model.json`, `.physics.json`, `.hitarea.json`, `.mtn`). The older project
phrasing "Cubism 2.1" `[reported]` is a fair shorthand for the *model* generation but
it is not the SDK's own version number; the SDK says `2.0.06`. `dLu = 0xbebc200`
(200,000,000) is a sleep/timeout constant, not a version. `[verified]`

### 1.3 No native Live2D library, confirmed from the archive itself

- The local native set is exactly two ABIs, `armeabi-v7a` and `x86`, containing
  `libBugly.so`, `libpingpp.so`, `librsjni.so`, `libRSSupport.so`,
  `libweibosdkcore.so`. No `arm64-v8a` directory exists. `[verified]` — enumerated
  `<local>/dependencies/lib/`.
- No `loadLibrary` call site names a Live2D/Cubism library; the indexed
  `native_loads` table contains only Bugly, Ping++, Alipay, Amap, multi-dex and
  patch-file names. `[verified]`
- The renderer binds `javax.microedition.khronos.opengles.GL10` (GLES 1.x) throughout
  `com/mimikko/live2d/view/b.smali`, and the engine does its own deform/rasterise in
  Java (`jp/live2d/b`, 1,842 lines / 1,663 instructions; `jp/live2d/ALive2DModel`,
  1,175 lines / 996 instructions). `[verified]` for the sizes and the GL binding.

Consequence: the "32-bit only" installability limit and the character renderer are
unrelated problems. Replacing a `.so` cannot change how the character draws, and there
is nothing Live2D-shaped to port to arm64 — the engine already runs on any ABI.
`[verified]` for the facts, `[inferred]` for the consequence.

## 2. Render path: pack → textures → GLES1 surface → frame loop

### 2.1 The object graph

```
com.mimikko.live2d.view.Live2dView      (GLSurfaceView subclass)   view/Live2dView
  ├─ def/auf  AccelHelper                accelerometer → body angles
  ├─ def/aul  TouchManager               touch → normalised drag
  ├─ framework/m  L2DTargetPoint         smoothed gaze target
  ├─ framework/n  L2DViewMatrix          camera (from the pack's viewMatrix)
  ├─ view/b   Live2dRenderer             GLSurfaceView.Renderer
  └─ view/a   Live2dManager (abstract)   per-frame update + model lifecycle
        └─ def/bkx ServantManager    ← the concrete subclass used by the app
              └─ def/aud Live2dModel  ← extends framework/c L2DBaseModel
                    ├─ def/aue PlatformManager   (IPlatformManager impl: open + decrypt + parse)
                    ├─ def/aui LoadUtil          (GL texture upload)
                    └─ def/btw                   ← extends jp.live2d.ALive2DModel (deform + draw)
```

`[verified]` — `Lcom/mimikko/live2d/view/Live2dView;` fields and
`archived/decoded/smali_classes3/def/bkx.smali:1-3`
(`.super Lcom/mimikko/live2d/view/a;`, `.source "ServantManager.java"`), and
`archived/decoded/smali_classes3/def/aud.smali:1-3`
(`.super Lcom/mimikko/live2d/framework/c;`, `.source "Live2dModel.java"`).

Note the naming trap for anyone reading the older documents: the class the app actually
instantiates as *manager* is `def/bkx` (`ServantManager`), and `def/aud`
(`Live2dModel`) is the *model*; `def/bkz` (`ServantViewPresenter`) is the view-side
factory. `[verified]`

### 2.2 Model load, step by step

The whole load happens on the GL thread, inside the frame callback — see §2.4. The
loading method is `def/aud.a(GL10, String)` (lines 390-1206, 815 instructions), and its
call order is readable from the indexed call sites `[verified]`:

| Source line | Call | Meaning |
|---|---|---|
| 93 | `String.lastIndexOf("/")` | keeps the model-setting's directory as the base for relative paths |
| 95 | `def/aue.d(GL10)` | `PlatformManager` GL-side setup before textures |
| 101 | `def/auh.open(path)` → `def/auc.D(InputStream)` | open `assets://`/`file://` and wrap in the **decrypting** stream |
| 102 | `new def/auk(InputStream)` | `ModelSettingJson` parses `<colourId>.model.json` |
| 110 | `def/auj.YC()` | the setting's `name` entry (the costume display name) — appended to the log tag, not used as a path |
| 115, 117 | `def/auj.YD()` | the setting's `model` entry: the `.moc` path, joined with the setting directory and probed with `auh.eT` |
| 119 | `def/auc.eQ("model")` | platform default for a missing model — the servant helper answers `null` for this key (see §4) |
| 121 | `def/aud.eM(path)` → `framework/c.eM` → `IPlatformManager.eL` | **load the `.moc`** into `jp.live2d.ALive2DModel` |
| 122-128 | `auj.YF()` → `aud.s(index, path)` → `framework/c.s(I,String)` | texture file list → **upload each texture** |
| 132-137 | `auj.YH()`, `auc.eQ("physics")`, `aud.eO(path)` | **load `.physics.json`** |
| 140-145 | `auj.YG()`, `auc.eQ("hit_areas")`, `aud.eP(path)` | **load `.hitarea.json`** |
| 149-154 | `auj.YI()`, `auc.eQ("pose")`, `aud.eN(path)` | **load pose** (optional, absent from the pack) |
| 158-191 | `new HashMap` → `auj.t(Map)` → read `width`/`height`/`x`/… → `L2DModelMatrix` | the `layout` block: `t` fills the map and returns whether one existed, then the values are pushed into the model matrix |

The engine entry points behind those calls (`com/mimikko/live2d/framework/c.smali`)
`[verified]`:

- `eM(String)` (source line 148): `platform.eL(path)` produces the `ALive2DModel`,
  then `aLf()`, then checks `Live2D.getError()` against `Live2D.dLG`; on success it
  builds the `L2DModelMatrix` from the canvas size.
- `s(int, String)` (source line 172): `platform.a(model, index, path)` → texture upload.
- `eO` (physics, source line 223) parses `framework/j` (`L2DPhysics`); `eP` (hit areas,
  source line 230) parses `framework/e` (`L2DHitAreas`); `eN` (pose, source line 210)
  parses `framework/k` (`L2DPose`); `S` (expression, source line 199) parses
  `framework/d` (`L2DExpressionMotion`).
- `R(String name, String path)` (source line 179): `platform.eJ(path)` → bytes →
  `jp.live2d.motion.b.ah([B)` (`Live2DMotion`), cached in the `motions` map.

Two negative findings from the same table, worth stating because the obvious guess is
wrong in both cases `[verified]`: the loader **does not preload any motion** — `R` has
exactly two call sites in the whole tree, both at play time (`aud.c` and `aud.eS`); and
the `t` at source line 159 is **not** a motion getter — the interface declares both
`t(String,int)I` and `t(Map)Z`, and the loader calls the latter, which fills a layout
map.

The platform abstraction is `framework/b` (`IPlatformManager.java`), implemented by
`def/aue` (`PlatformManager.java`, 260 lines) `[verified]`. Its three read methods are
the whole asset-access seam `[verified]` by call-site inspection:

| Method | Does |
|---|---|
| `eJ(String)` → `byte[]` | `def/auh.open(path)` → `def/auc.D(stream)` (decrypt) → `def/aum.w(stream)` (read fully) → bytes |
| `eK(String)` → `String` | same open/close cycle, text result |
| `eL(String)` → `ALive2DModel` | `eJ(path)` then `def/btw.ag([B)` — the app's own `ALive2DModel` subclass |
| `a(ALive2DModel, int, String)` | texture upload via `def/aui.a(GL10, InputStream, boolean)` |

`def/btw` (171 lines, extends `jp/live2d/ALive2DModel`, no `.source` attribute) is the
class that supplies the vendor model's abstract hooks: `ag([B)`/`F(InputStream)`/
`mL(String)` load, `aLg()` texture count, `aLl()` texture object, `aLi()` pre-draw,
`d(GL10)` draw, `aLh()` release `[verified]` from its method table. `def/aui` is
`LoadUtil.java` (325 lines): the GL-side loader. So the boundary between "vendor" and
"first-party" runs through `framework/b`, and the two classes that actually touch GL
for the model are `def/aui` (textures) and `def/btw` (draw) — not the vendor package
`[verified]` for the classes and their call relationships.

### 2.3 Decryption is a stream filter, not a preprocessing step

`def/aue.eJ/eK/eL` reach `def/auh.open(path)` (`FileManager.java`); the returned stream
is passed through `def/auc.D(InputStream)` (`Live2dHelper`), which forwards to the
registered `def/aua` (`ILive2dHelper`); the servant implementation
`def/bkw.D(...)` is a one-liner:

```
archived/decoded/smali_classes3/def/bkw.smali:36-45
  D(InputStream) -> com/mimikko/common/utils/a.v(InputStream)  // CipherInputStream
```

`[verified]`. So the engine and the JSON parsers never see ciphertext; the transform is
applied per stream. The cryptographic parameters (AES-128-CBC, zero IV, PKCS#7, one
key literal) are documented in `docs/architecture/rendering-live2d.md` §6 `[reported]`
and are consistent with what this pass observed: `servant-pack.py verify` decrypts the
pack with the first 16 bytes of the vendor literal and produces valid payload magics
(§5).

### 2.4 The frame loop

`com/mimikko/live2d/view/b.onDrawFrame(GL10)` is the single loop; there is no second
update thread `[verified]`:

```
b.smali:82-96    if (!running) return;                       // bQC flag, set by cJ(boolean)
b.smali:99-106   if (elapsed < 16 ms) Thread.sleep(16-elapsed)   // ~62 fps cap, manual pacing
b.smali:128      glClear(GL_COLOR_BUFFER_BIT)
b.smali:133      Live2dManager.f(GL10)                        // update + pending work
b.smali:138      glMatrixMode(GL_MODELVIEW); glLoadIdentity()
b.smali:146-156  glDisable(GL_DEPTH_TEST); glDisable(GL_CULL_FACE); glEnable(GL_BLEND)
b.smali:132-138  glPushMatrix + glMultMatrixf(viewMatrix.getArray())
b.smali:143      def/aud.update()
b.smali:144      def/aud.c(GL10)                             // draw the model
b.smali:147      glPopMatrix
```

And `Live2dManager.f(GL10)` (`view/a.smali:774-938`) does, in order `[verified]`:

1. `Live2dView.update()` — the per-frame input/pose step, described below.
2. if the reload flag `bQw` is set: `Zi()` (release the old model), `new def/aud()`,
   `aud.a(GL10, bQx)` (the full load of §2.2), `aud.Yu()`, and install
   `Zk()` (the 16-float view matrix) into `L2DViewMatrix`. The load therefore blocks
   one frame on the GL thread.
3. if a `ServantOrder` is pending (`bQz`): `a(order, true)` — sound + lip-sync + body
   motion — then clear it. This is how an order that arrived while the model was still
   loading is replayed.

`Live2dView.update()` (`Live2dView.smali:1392-1510`) `[verified]`:

```
L2DTargetPoint.update(); manager.s(targetX, targetY)        // gaze smoothing → bMV/bMW
AccelHelper.update();
if (AccelHelper.Yv() > 2.0f) { manager.cz(ctx); AccelHelper.Yw(); }   // shake event
manager.i(accelX, accelY, accelZ); renderer.i(...)
```

`def/aud.update()` (lines 1421-1740) then advances and applies the simulation
`[verified]` for the call targets, `[verified]` for the parameter writes:

- `framework/h.b(model)` — advance the body-motion queue;
- `framework/j.a(model)` — physics;
- `framework/k.a(model)` — pose;
- `jp.live2d.ALive2DModel.aLe()/aLf()/update()`;
- writes `PARAM_ANGLE_X/Y/Z`, `PARAM_BODY_ANGLE_X`, `PARAM_BREATH` (a `Math.sin`
  driven breath cycle), `PARAM_EYE_BALL_X/Y` (from the smoothed gaze value `bMV`/`bMW`),
  and `PARAM_MOUTH_OPEN_Y` (from `bMR`, weight `0.8f`) via
  `ALive2DModel.d(String,FF)` / `.c(String,FF)`.

### 2.5 Compositing into the launcher

The character is **not** an overlay window. `Live2dView` is a `GLSurfaceView` created by
`ServantManager.a(Context, a$a)` and inserted into the launcher's `CellLayout`
full-screen widget layer (`docs/architecture/rendering-live2d.md` §4 `[reported]`,
`archived/decoded/smali/def/azi.smali:574-600`). Two constructor facts decide how it
composites `[verified]`:

```
Live2dView.smali:88     setZOrderOnTop(false)              // participates in normal view order
Live2dView.smali:105    setEGLConfigChooser(8,8,8,8,16,0)  // RGBA8888 + 16-bit depth
Live2dView.smali:114    getHolder().setFormat(-3)          // PixelFormat.TRANSLUCENT
```

### 2.6 Lifecycle

| Event | What happens | Evidence |
|---|---|---|
| `Live2dView.onResume()` | renderer `cJ(true)` (un-pause the loop), `setVisibility(0)`, cancel pending callbacks, `postDelayed(accel-start, 200 ms)` | `Live2dView.smali:960-1012` `[verified]` |
| `Live2dView.onPause()` | cancel both runnables, `postDelayed(accel-stop, 200 ms)` | `Live2dView.smali:918-958` `[verified]` |
| `Live2dManager.onResume()/onPause()` | delegate to the view, then flip the touchable flag `bQt` | `view/a.smali:1030-1114` `[verified]` |
| `ServantManager.onPause()/onResume()` | override in the app subclass (849-966) | `def/bkx.smali` `[verified]` for the methods |
| Model release | `Live2dManager.Zi()` → `aud.release()` → `ALive2DModel.aLh()`, field nulled | `view/a.smali:98-134` `[verified]` |
| Stop the renderer | `Live2dView$2.run()` → `renderer.cJ(false)`, `setVisibility(4)`, `AccelHelper.stop()` | `Live2dView$2.smali:38-82` `[verified]` |

## 3. Interaction and state

### 3.1 The complete touch → action chain

This chain is now established end to end `[verified]` for every hop:

```
Live2dView.onTouchEvent(MotionEvent)                       Live2dView.smali:1014-1239
  ACTION_DOWN      -> C(x,y)   : z(FF) on TouchManager, then L2DTargetPoint.set()
  ACTION_MOVE      -> A(x,y)   : drag; if TouchManager.Zb() > 100.0f -> manager.b(ctx,x,y) = "flick"
  ACTION_MOVE(2pt) -> h(x1,y1,x2,y2) : pinch path
  ACTION_UP/CANCEL -> Zw()     : manager.Zs(), L2DTargetPoint.set(0,0)
  GestureDetector  -> Live2dView$3.onSingleTapConfirmed -> manager.a(ctx, x, y)  ["tap"]
                                   (Live2dView$3.smali:57-119)

Live2dManager.a(Context ctx, int gesture, float x, float y) view/a.smali:136-207
  if (model == null || !isTouchable()) return
  HitArea h = model.y(x, y)                       // aud.smali:1742-1793
  if (h != null && h.getAction() == gesture)       // HitArea.TAP = 1, flick = 2
      Live2dHelper.Yt().c(ctx, h.getActionName(), true)

def/auc.c -> def/aua.c -> def/bkw.c             // ILive2dHelper, the servant implementation
  -> ServantHelper.c(ctx, actionName, playVoice)  (servant_library/utils/b.smali:222-241)
  -> IServantService.doOrder(ctx, actionName, STREAM_MUSIC, playVoice, null)
  -> ServantServiceImpl.doOrder                    -> ServantUtils.doOrder
  -> Intent action "order" + ServantOrderSrc       (servant/utils/g.smali:2694-2736)

ServantControllerService.r(Intent)                ServantControllerService.smali:1706-2075
  "order" -> a(actionName, streamType, needPlay, src)  : "setupOrder"
              -> Rx: map(actionName -> catalogue rows by category, ak())
                 -> filter(non-empty) -> map(pick a ServantOrder for the level)
                 -> a(actionName, src, needPlay, order)  : play it
  -> IUpdateServantEvent.onUpdateNextOrder(order) on every registered view callback
     -> ServantManager.a(order)  -> Live2dManager.bQz = order   (view/a.smali:472-479)
     -> consumed on the next GL frame by Live2dManager.f()      (§2.4 step 3)
```

`ServantControllerService.a(String, I, Z, String)` (`:2090-2212`) is the "setupOrder"
method: it builds an Rx pipeline that resolves the action name to candidate catalogue
records, filters out empty results and finally calls
`a(String, String, boolean, ServantOrder)` (`:269-512`), which is the play step
`[verified]` for the pipeline shape and the call targets.

The hit test itself is a per-part bounding-box test over the part's vertex array:
`framework/c.a(String partName, float x, float y)` (line 311) resolves
`ALive2DModel.mK(partName)` to a part index, fetches its vertex array `qT(index)` and
forms an inclusive rectangle around those vertices, seeding minima at the canvas
dimensions and maxima at zero `[verified]`. This is not a polygon test and not a
clip to the canvas. `HitArea` carries an `int action` (`TAP = 1`, flick = `2`),
a `String actionName` and an area ID returned by `XX()`
(`framework/a.smali:7-45`) `[verified]`. The [descriptor reader](../../reference/source/com/mimikko/live2d/framework/e.java#L17)
keeps the order of the `hitareas` array. `aud.y` returns the first geometry hit in
that order. The manager checks the gesture **after** selecting that region;
an overlapping later region is not a fallback for a gesture mismatch.

[provisional] [ClassicHitAreas](../../app/src/main/java/org/mimikko/launcher/companion/ClassicHitAreas.java)
recovers that read-only decision for one immutable frame. A qualified backend
must take its ordered geometry and inverse transform from the same rendered
frame and convert before querying. This code does not recognize gestures,
choose a transform, attach to Home or request playback. Invalid geometry
is unavailable; non-finite points or unknown input gesture codes are ignored.
A containing region with an unrecognized action discriminator or no action
still masks later overlaps. No screen-space dimensions or gesture thresholds
are inferred.

[Host comparison](../../tests/ci/test_classic_hit_recovery.py) pins and runs
the L3 bounds and manager dispatch methods with synthetic vertices and a known
inverse transform. The intervening hit-order scan is ported against pinned
Smali, not executed as original DEX. C1–C9 / M127 hit regions, transform behavior,
gestures and timing on official L1 and candidate Android are NOT_RUN. The
paired tap/flick/overlap and workspace interception cases remain open under
[#11](https://github.com/Mustayot/Mimikko/issues/11).

### 3.2 Motions

- Selection is by **string**, and the strings are compiled constants in
  `def/aub` (`Live2dDefine.java`) `[verified]`: `"idle"` (`:59`),
  `"idle_prepare_sleep"` (`:61`), `"idle_sleep"` (`:63`), `"in_sleep"` (`:65`),
  `"pinch_in"` (`:67`), `"pinch_out"` (`:69`), `"shake"` (`:71`).
- `def/aud.c(String path, int fadeIn, int fadeOut)` (line 1219) loads the `.mtn` via
  `framework/c.R(null, path)`, sets the fade times (`rh`/`ri`) and enqueues it on the
  body-motion manager `bMH` (`L2DMotionManager.a(Live2DMotion, boolean)`) `[verified]`.
- The shake gesture is hard-wired: `Live2dManager.cz(Context)` dispatches the literal
  action name `"shake"` (`view/a.smali:712-742`) `[verified]`.
- The idle cycle is scheduled from Java, not by the engine: after a dialogue,
  `ServantUtils.d(Context, long)` broadcasts the action
  `"com.mimikko.servant.action.IDLE"` with an `idle_delay` extra
  (`servant/utils/g.smali:2658-2692`), and `ServantControllerService.r` turns it into a
  delayed handler post `[verified]`.

### 3.3 Lip-sync — implemented, in two halves

The older documents called the drive mechanism `[inferred]`; the code is explicit:

1. **Path derivation.** `def/auc.eR(String soundPath)` forwards to the helper; the
   servant helper `def/bkw.eR` always returns `null`, so the fallback always runs and
   rewrites the path: `"sounds"` → `"lipsync"`, `".ogg"` → `".mtn"`
   (`def/auc.smali:162-211`, string literals at `:191-205`) `[verified]`.
2. **Playback.** `def/aud.eS(String soundPath)` (line 1298) is the method that runs it;
   its log string is `"startLipSyncMotion: "` and it skips any path containing
   `"complete"`, then loads the `.mtn` through `framework/c.R(null, path)` and enqueues
   it on the **second** motion manager `bMI` `[verified]`.
3. **Amplitude.** `def/aud.aC(float)` (inherited `framework/c.aC`, line 459) stores the
   value that `aud.update()` writes to `PARAM_MOUTH_OPEN_Y` with weight `0.8f`
   `[verified]`. In this build the caller passes `Live2dManager.bMR`, which is only ever
   initialised to `0.0f` (`view/a.smali:47`) and reset to `0.0f` (`.line 93` of the
   release/reload path), so the amplitude channel is inert and the mouth shape comes
   from the `.mtn` clip `[verified]` for the writes, `[inferred]` for "inert".

Both halves are called from the same place: `Live2dManager.a(ServantOrder, boolean)`
(`view/a.smali:481-591`) calls `playSound(order)`, then
`aud.eS(order.getSoundPath())` when the order has a sound, then
`aud.c(order.getMotionPath(), fadeIn, fadeOut)`, then
`Live2dHelper.d(ctx, order.getDurMsec())` to schedule the idle broadcast
`[verified]`.

### 3.4 Expressions — present in the engine, dead in this build

`L2DExpressionMotion` (`framework/d`) is fully implemented (688 lines) and
`framework/c.S(String, String)` would load a `.exp.json` `[verified]`. **It has zero
call sites in the whole tree** `[verified]` — index query `callers
"Lcom/mimikko/live2d/framework/c;->S(Ljava/lang/String;Ljava/lang/String;)V"` returns
`0 call site(s)`. This is stronger than the earlier statement "no `.exp.json` ships in
the pack" `[reported]`: even if one did, nothing would load it. Facial variation is
entirely `.mtn`-driven.

### 3.5 Voice

`Live2dManager.playSound(ServantOrder)` is abstract (`view/a.smali:1180`) and
implemented by `ServantManager.playSound` (`def/bkx.smali:968-1011`) `[verified]`. The
audio path itself is `IServantService.playSound(Context, MediaInfo)` /
`IServantControllerService.playSound(ServantOrder)` as documented in
`docs/architecture/character-assets.md` §4.4 `[reported]`, reachable from the order
object which carries `soundPath`, `motionPath`, `fadeInMsec`, `fadeOutMsec`,
`durMsec`.

### 3.6 Skins, colours, and how a swap reaches the GPU

```
ServantControllerService.r(Intent)
  "com.mimikko.servant.action.APPEARANCE_COLOR" -> IUpdateServantEvent.onReload(appearanceId, colourId)
  "com.mimikko.servant.action.CHANGE_SERVANT"   -> onReload(saved appearanceId, saved colourId)
  "reset_pos"                                   -> onResetPos()
                                                 (ServantControllerService.smali:1903-2065)

ServantManager$2.onReload(appearanceId, colourId)  (def/bkx$2.smali:115-129)
  -> ServantManager.aj(appearanceId, colourId)     (def/bkx.smali:683-778)
       path = ServantUtils.e(defAppearanceId, appearanceId, colourId)   // resolve <colourId>.model.json
       if (FileUtils.isFileExist(path)) eW(path)                       // arm the reload
       else Toast(servant_change_failed)
  -> Live2dManager.eW(path): bQw = true; bQx = path                     (view/a.smali:744-772)
  -> next GL frame reloads the model (§2.4 step 2)
```

`[verified]` for every hop. Note the design consequence: a costume change is a **full
model reload on the GL thread** (new `.moc`, new textures, new physics), not a texture
swap. The colour level only changes which `<colourId>.model.json` is loaded; the `.moc`
geometry is shared at the skin level, which is exactly the pack layout
(`docs/architecture/character-assets.md` §3.1 `[reported]`, confirmed by
`servant-pack.py skins`: 9 appearances, one `.moc` each, 16 colour directories, and the
formula skin alone has 8 `[verified]`).

#### M127 installed outfit selection

**PROVISIONAL #11 / #33.** [AppearanceListActivity](../../reference/source/com/mimikko/servant/function/appearance/AppearanceListActivity.java)
uses the [common list](../../archived/decoded/res/layout/hx.xml) with
a three-column grid, 10dp spacing, Back, and explicit Save at the end of
the [native toolbar](../../archived/decoded/res/layout/db.xml). The
[original presenter](../../reference/source/com/mimikko/servant/function/appearance/b.java)
changes the checked entry separately from applying it; Save with the original
outfit finishes without applying a new choice.

In the existing qualified local My Assistant → Outfit route, the fixed
toolbar now holds Back and Save above the existing installed grid. A check
is tentative. Back, parent dismissal and unchanged Save start no trial. A
refused Save does not consume a still-visible draft. Accepted changed Save
still hands only the exact source-ordered first color of the selected outfit
to the existing Home owner and first-frame transaction; that transaction and
its rollback are unchanged. Native toolbar sizing supports larger labels.
No download/update control, substitute costume, asset acquisition or voice
change is introduced.

[Focused host controls](../../tests/ci/test_classic_outfit_chooser.py) exercise
the source-derived resource hierarchy and exact chooser, draft and Home
dialog methods against Android-signature peers. They cover qualified row
selection, Back, unchanged Save, refused Save with a retained draft, stale
display owner, current request and return focus. Installed rendering, input,
TalkBack, actual first-frame behavior and official 2.7.6 comparison are
**NOT_RUN** for this change.

### 3.7 Favour / energy state — where it lives, and where it does not

| Field | Owner | Type | Read by |
|---|---|---|---|
| `favorability`, `maxFavorability` | `com.mimikko.servant.beans.ServantItemModel` | `int` | `com.mimikko.servant.function.choose.ServantChooseActivity$a` (the character-chooser adapter) |
| `love`, `maxLove`, `energy`, `maxEnergy` | `com.mimikko.servant.beans.RewardInfo` | `int` | `com.mimikko.servant.function.myservant.b` (`getLove`/`getEnergy`) — the "my servant" page |
| `love` (`J`), `level`, `signCount`, `lastSignDate`, `lastRewardDate`, `lastShareDate` | `com.mimikko.servant.beans.ServantStatus` | mixed | its own accessors only |

`[verified]` — field lists and accessor call sites from the index. The three tables are
the complete set: there is no other reader of `favorability`, `maxFavorability`,
`RewardInfo.love` or `RewardInfo.energy` anywhere in the tree.

**No Live2D class and no servant-service class touches any of them** `[verified]` by
absence: neither the `field_refs` reverse index nor the call graph for these accessors
names `com/mimikko/live2d/**`, `def/aud`, `def/bkx`, `ServantControllerService` or
`ServantManager`. So favour and energy are purely server/UI numbers: they do not select
motions, gate the hit areas or change the render. The renderer evidence does not establish how the service awarded
or consumed points. Test any independent rules as [replacement behavior](recovery-status.md#how-to-update-a-row).

### 3.8 Inspect the only installed role from the dedicated page

**PROVISIONAL #11/#33; M128 → M122 → M124.** The archived
[Assistant tab](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java#L96)
opens My Assistant. In the Java reading aid, the
[Current Assistant row](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L229-L234)
routes to [M124](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L287-L290)
when the row can be clicked. Its [binding sets clickability](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L345-L350)
from `LocalResolver.Xq()` in the [presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L497-L505).
The [Java resolver](../../reference/source/com/mimikko/common/b.java#L107-L110)
reads the `is_login` value with a false default. The separate
[v19 L3 Smali](../../archived/decoded/smali/com/mimikko/common/b.smali#L164-L170)
is patched to return true. Neither path counts alternative roles; neither
proves the official L1 logged-out route or its roster loading. The read-only
[active status 1](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java#L226-L234)
is separate from the [status 0 switch action](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java#L67-L96)
in the archive.

The maintained offline route keeps its provisional, authentication-independent
**local admitted-binding** policy. It does not read, imitate or change the
vendor login result or claim parity for a logged-out official session. A
qualified dedicated Assistant previously made Current Assistant read-only
when that exact local roster contained one role. On the existing admitted
M128 path the row now opens that roster, even with no alternative. Its sole
named row shows the existing **In use** status and cannot start preparation.
Back returns to the same profile. A refused, not-yet-proved, replaced or
independently prepared display-only owner gains no new access. No new
loader, artwork, server request, account access, progress record,
placement capability or selection write is introduced. Ordinary Home and
the multi-role switch transaction are unchanged.

[Foreground owner checks](../../tests/ci/test_classic_foreground_page.py)
reproduced the disabled one-role entry on the parent commit, then verified
the exact roster, active/foreign clicks, current focus, Back and reopening
with zero writes or additional renderer creation. The same checks keep
an independently prepared profile with a valid first frame display-only,
with one or two installed roles. The [actual chooser host](../../tests/ci/test_classic_role_chooser.py) checks
the one labeled installed row and its inert action in the regular
preparation-capable dialog. The inputs are synthetic; installed Android
navigation and paired official 2.7.6 remain **NOT_RUN**.

## 4. Asset format of the shipped pack

Measured this pass with the retained tool (no asset extracted into the repository):

```
python tools/analysis/servant-pack.py list <local>/assets/servants/acfc5434-….zip
entries=779 raw=49508177 bytes
  .mtn 320 | .ogg 290 | .json 63 | .png 51 | .moc 9 | (no extension) 46

python tools/analysis/servant-pack.py skins  …
skins=9 ; every appearance directory satisfies the layout rules
  806f15b8-… moc=1 colors=8      (the formula/default skin)
  the other eight: moc=1 colors=1

python tools/analysis/servant-pack.py verify …   (key supplied at runtime via env var)
exit=0 ; decrypted=732, plaintext=1 ; payload ok=413 bad=0 not_checkable=320
```

`[verified]` — all three commands run this pass. The key was read from the vendor
literal in `archived/decoded/smali_classes3/def/ath.smali` (field `bIS`) inside the
process and passed through `MIMIKKO_MODEL_KEY`; it is not present in any file this
document produces. The tool requires a valid AES key length, so the 16-byte effective
key (the literal's first 16 bytes, which is what the app's own 16-byte buffer holds)
was supplied.

Format conclusions:

- The container is a **plain ZIP**; entry names and sizes are readable without a key,
  and every payload except the cover PNG is **AES-128-CBC, zero IV, PKCS#7**
  `[verified]` for the decrypt result, `[reported]` for the parameter set as documented
  in `docs/research/asset-format-and-encryption.md` §2.2 and consistent with
  `def/bkw` + `com.mimikko.common.utils.a`.
- Inner names are UUIDs with a `.mimikko` infix (`<uuid>.mimikko.ogg`,
  `<uuid>.mimikko.mtn`); the same UUID ties a voice line to its lip-sync clip and, for
  57 of 90 motions, to a body motion `[verified]` for the entry names and the
  `list`/`voice-map` machinery, `[reported]` for the 57/90 figure.
- `payload not_checkable=320` is exactly the `.mtn` count: the tool cannot magic-check
  text motions, not a decryption failure.
- The **default fallbacks for physics and hit areas live outside the pack**, at
  `assets://servants/servant_model.physics.json` and
  `assets://servants/servant_model.hitarea.json`, returned by
  `def/bkw.eQ(String)` for the keys `"physics"` and `"hit_areas"` respectively
  (`def/bkw.smali:174-182`); for the key `"model"` it logs `"can not found mode file"`
  and returns `null` (`:164-172`) `[verified]`. Both files are listed in
  `apktool.yml:65-66` `doNotCompress` `[verified]`.
- The `.model.json` schema is stock Cubism 2 — the engine's `ModelSettingJson`
  (`def/auk`, 1,540 lines) reads the standard keys (`model`, `textures`, `physics`,
  `hit_areas`) and the model setting is parsed straight from the decrypted stream
  `[verified]` for the parser and the call sites, `[reported]` for the decrypted
  payload text quoted in `docs/architecture/character-assets.md` §3.2.

## 5. Cubism 2.1 today: keep it, replace it, or migrate

The [product goal](../product/vision.md) is to restore the visible character experience. Keeping an engine, replacing it and obtaining usable content are separate decisions.

### 5.1 What the archive supplies

The archived rendering chain includes these Dalvik classes:
engine (`jp/live2d`, 25 classes), glue (`com/mimikko/live2d`, 26 classes), app layer
(`def/aud`, `def/aub`, `def/auc`, `def/auk`, `def/aul`, `def/auf`, `def/bkw`, `def/bkx`,
`def/bkz`, `def/aue`). Section 4 records the asset study. Verify legacy payloads with the
[staged comparison](../development/build-and-test.md#legacy-reproduction);
equivalence is not automatic. Keeping this renderer for comparison still
leaves runtime, compatibility and material-use questions:

1. **GLES 1.x only.** The renderer is written against `GL10` and calls
   `glEnableClientState`/`glTexParameterx`. GLES 1.1 is still present on modern Android,
   but it is legacy; a future platform that drops it drops this renderer. `[verified]`
   for the API usage, `[unverified]` for any specific Android release removing it — no
   device was available in this environment to test anything.
2. **ABI coverage belongs to the package.** The Java renderer does not
   account for the 32-bit libraries. Review every native dependency, not just
   payment or crash reporting ([ABI inventory](platform-compatibility-and-security.md) §6).
3. **Fidelity needs observation.** All motion, physics and hit-area data is data-driven
   (`.mtn`, `.physics.json`, `.hitarea.json`, `.model.json`), so behaviour follows the
   pack, not the code. The only compiled-in behavioural constants are the seven motion
   names and the `2.2f/0.6f/-1.0f/±8.0f` view constants in `def/aub`
   (`:43-71`) `[verified]`.

### 5.2 Upgrading to Cubism 3/4/5 is a different project, not a version bump

The formats are not interchangeable, and the code has no path between them:

| Concern | Legacy (this build) | Modern (Cubism 3+) | Evidence |
|---|---|---|---|
| Model container | `.moc` (Cubism 2) | `.moc3` (`MOC3` + version 3) | `[reported]` `docs/research/asset-format-and-encryption.md` §3.3 |
| Setting | `.model.json` | `.model3.json` (`{"Version":3,…`) | same |
| Physics | `.physics.json`, parsed by `framework/j` | `.physics3.json`, different schema | `[verified]` for the legacy parser, `[reported]` for the modern schema |
| Motion | `.mtn` (text: `# Live2D Animator`) | `.motion3.json` | `[reported]` |
| Runtime | Java deform + GLES1 draw in `jp/live2d` | native `Live2DCubismCore` + GLES2+ glue | `[reported]` for the modern side, `[verified]` for this build having no native renderer |
| Behaviour layer | flat `actions.json` + `action_categories.json` | protobuf `.mkai` node graphs | `[reported]` |

The concrete work items a migration implies, each traceable to a class in this tree:

1. Re-author or re-export **every skin** through Cubism Editor 3/4/5. The nine `.moc`
   models exist; the `.cmo3` project files that produced them do not exist anywhere in
   scope. `[verified]` for the absence of any editable project data.
2. Replace the model runtime: `framework/c` (853 lines) and the vendor
   `jp/live2d.ALive2DModel` + `jp/live2d.b` are what a new SDK replaces; the
   `IPlatformManager` seam (`framework/b`) is the natural cut line, since the app layer
   talks to `eJ/eK/eL/a/log` only. `[inferred]`, and it is the one genuinely good news in
   this section: the seam exists.
3. Rewrite the draw path for GLES 2+: `view/b` (388 lines) and the deform code inside
   the vendor package carry the GLES1 assumptions.
4. Port the interaction layer: `framework/a`/`e` (hit areas) and `framework/j`
   (physics) both take the Cubism 2 JSON schemas; `L2DPhysics` drives
   `jp.live2d.physics.PhysicsHair`, which does not exist in newer SDKs.
5. Port the behaviour layer: `actions.json`/`action_categories.json` (404 records,
   94 categories `[reported]`) → `.mkai` graphs.
6. Re-do the encrypted-pack writer: the current pack is AES-CBC over a plain ZIP with
   UUID filenames; a modern pack would carry `model3/physics3/motion3` and `.mkai`.
   `[verified]` for the current scheme, `[inferred]` for the target.

No effort estimate is given here on purpose: the dominant cost is item 1 (art assets
that must be re-authored by someone who has the originals), which cannot be measured
from a decompiled tree, and inventing a number would be worse than saying so.

### 5.3 Licence position

- **The engine is redistributed without any licence text.** There is no Live2D licence
  file, notice or URL anywhere in the frozen tree: `assets/` holds only
  `agreement.html`, `pingpp_web.html` and data files, no file name contains `live2d`,
  and no string constant in the whole dex matches `live2d.com`, `cubism.com` or
  `Live2D Inc`. `[verified]` by enumeration and string search.
- The SDK carries only vendor-internal error strings (`"Live2D version %s "`,
  `"@ALive2DModel#loadModel()"`, `"please override ALive2DModel#releaseModelTextureNo() "`)
  `[verified]`. Nothing in the tree states the grant under which the code was shipped.
- Live2D's SDK is proprietary, and the 2.x generation is a
  discontinued product line `[unverified]` — no authoritative statement could be
  reached from this environment (outbound search timed out), so treat the support
  status as an open question rather than a fact.
- What this means practically, for each option:
  - Reproducing the modified archive does not grant redistribution rights.
  - A replacement SDK needs its own terms checked separately from the artwork,
    voices, models and other content. See the [material policy](../development/third-party-material.md).

The original study favored the Java engine for direct comparison [inferred].
It did not establish that the engine is supported, licensed for a new use or
compatible with the target devices. The migration effort depends on the
available source material and the interaction fidelity demonstrated on device.

## 6. What is still open

| Item | Status |
|---|---|
| `jp/live2d.b` and `jp/live2d.a` internal roles | `[unverified]` — 1,900 combined lines of vendor bytecode (1,842 + 58), no `.source`, and no call site from app code that reveals the division of labour |
| `def/auj` (`ModelSetting`) accessors not yet traced: `YJ`–`YS`, `eU`, `jA`–`jH`, `jz`, `q`/`r`/`s` and the second `t(String,int)` | `[unverified]` — `YC` (display name), `YD` (model path), `YE` (texture count), `YF` (texture list), `YG`/`YH`/`YI` (hit areas / physics / pose) and `t(Map)Z` (layout) are pinned by their JSON key literals this pass; the rest were not traced to consumers |
| Whether the `.mtn` lip-sync clips actually move `PARAM_MOUTH_OPEN_Y` or another mouth parameter | `[unverified]` — the clips are text and were not parsed this pass |
| Behaviour of `ServantControllerService.ak(String,String)` (catalogue lookup, lines 574-1313) | `[inferred]` — treated as "resolve action name + level to catalogue rows" from its call position in the Rx chain |
| Any runtime behaviour whatsoever | `[unverified]` — no device, no build, no logcat in this environment |
| Live2D SDK 2.x support/licence status | `[unverified]` — outbound network unavailable |

## Sources

- `archived/decoded/smali_classes2/jp/live2d/Live2D.smali` (lines 52, 120-145, 164-186, 209)
- `archived/decoded/smali_classes2/jp/live2d/ALive2DModel.smali`, `b.smali`, `a.smali`, `motion/{a,b,c,d}.smali`, `physics/PhysicsHair*.smali` (sizes, method counts, string constants)
- `archived/decoded/smali/com/mimikko/live2d/framework/{a,b,c,d,e,f,g,h,i,j,k,l,m,n,o}.smali` (`.source` attributes; `c` lines 71-148, 152-206, 208-264, 311-457, 459-493, 495-599, 601-659, 661-719, 721-779, 781-815, 817-853; `a` lines 7-45; `l` lines 15-51)
- `archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali` (lines 41-117, 219-453, 916-1012, 1014-1239, 1241-1253, 1392-1510)
- `archived/decoded/smali/com/mimikko/live2d/view/Live2dView$2.smali`, `Live2dView$3.smali` (57-119)
- `archived/decoded/smali/com/mimikko/live2d/view/a.smali` (lines 47, 98-207, 472-591, 593-701, 712-772, 774-938, 940-970, 972-1114, 1180-1214)
- `archived/decoded/smali/com/mimikko/live2d/view/b.smali` (lines 78-157, 280-388)
- `archived/decoded/smali_classes3/def/aud.smali` (lines 1-30, 390-529, 1208-1296, 1298-1388, 1421-1740, 1742-1793)
- `archived/decoded/smali_classes3/def/aub.smali` (lines 15-71)
- `archived/decoded/smali_classes3/def/aua.smali`, `auc.smali` (lines 53-72, 87-116, 118-137, 139-211), `aue.smali` (method table and cross-calls), `auh.smali`, `auj.smali` (method table), `auk.smali` (lines 75-143, 145-217, 1322-1423 — the JSON key literals behind `YC`/`YD`/`YE`/`YF`/`t`), `aum.smali` (lines 44-57), `aui.smali` (`LoadUtil.java`)
- `archived/decoded/smali_classes3/def/btw.smali` (method table; the concrete `ALive2DModel` subclass)
- `archived/decoded/smali_classes3/def/aul.smali`, `auf.smali` (method tables)
- `archived/decoded/smali_classes3/def/bkw.smali` (lines 36-45, 47-58, 60-71, 73-198)
- `archived/decoded/smali_classes3/def/bkx.smali` (lines 1-3, 383-398, 683-778, 968-1011), `bkx$2.smali` (115-145)
- `archived/decoded/smali_classes3/def/bkz.smali` (lines 87-178)
- `archived/decoded/smali_classes3/def/ath.smali` (field `bIS`, read at runtime only)
- `archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali` (lines 1706-2075, 2090-2212)
- `archived/decoded/smali_classes2/com/mimikko/servant/service/ServantServiceImpl.smali` (lines 59-95)
- `archived/decoded/smali_classes2/com/mimikko/mimikkoui/servant_library/utils/b.smali` (lines 222-290)
- `archived/decoded/smali_classes2/com/mimikko/servant/utils/g.smali` (lines 2658-2736)
- `archived/decoded/smali_classes2/com/mimikko/servant/beans/{ServantItemModel,RewardInfo,ServantStatus,ServantColor,ServantAppearanceData}.smali` (field tables)
- `archived/decoded/smali/com/mimikko/servant/function/choose/ServantChooseActivity$a.smali` and `.../function/myservant/b.smali` (the two consumers of the favour/energy getters)
- `archived/decoded/apktool.yml` (lines 23-29, 65-66)
- `archived/decoded/assets/` (enumeration: no Live2D licence file)
- `<local>/dependencies/lib/` — `armeabi-v7a`, `x86`, five libraries, no `arm64-v8a`
- `<local>/assets/servants/acfc5434-a131-4cb9-855f-88d6ac07fe3a.zip` — `servant-pack.py list|skins|verify`
- `<local>/index/mimikko-index.sqlite` — `code-index.py` queries: `stats`, `sql` (classes/methods/fields/calls/field_refs/strings), `callers`
- `tools/analysis/code-index.py`, `tools/analysis/servant-pack.py` (CLI surface and exit codes)
- `docs/architecture/rendering-live2d.md` §1, §2, §4, §5, §6, §7
- `docs/architecture/character-assets.md` §1, §2, §3, §4.4, §5
- `docs/research/asset-format-and-encryption.md` §2, §3, §5
- `docs/architecture/overview.md` §1.2, §2, §5, §5.1
- `tools/README.md` (inventory rows for `code-index.py` and `servant-pack.py`)
