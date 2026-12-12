# Rendering stack and Live2D

This document establishes, with evidence, which Live2D engine generation is embedded,
whether any native Live2D library exists, what the on-disk model formats are, how the
character is composited into the launcher window, and how the physics / hit-area /
motion pipeline is wired.

It also closes the open question carried by the prior pass: **what is the relationship
between the 32-bit-only native libraries and the Live2D engine?** Answer in §5.3.

## 1. Engine generation: Live2D Cubism 2 SDK, version 2.0.06

Two package roots implement the engine `[verified]`:

| Package | Classes | What it is |
|---|---|---|
| `jp.live2d` | 25 | The vendor SDK core: `Live2D`, `ALive2DModel`, `ALive2DModel$ModelDrawMethodVersion`, `motion/*`, `physics/PhysicsHair` |
| `com.mimikko.live2d` | 26 | Mimikko's layer: `framework/*` (16 classes + inner) and `view/*` (4 classes + inner) |

The version is a literal field in the SDK:

```
smali_classes2/jp/live2d/Live2D.smali
  .field public static final dLt:Ljava/lang/String; = "2.0.06"
```

`2.0.06` is the Live2D **Cubism 2** SDK for Java (`jp.live2d`). The prior research
called it "Cubism 2.1" `[reported]` (`<local>/historical/research/rendering/live2d-format-research.md` §1).
The precise reading is: **SDK version 2.0.06, which is the SDK that consumes Cubism 2.1
`.moc` models** `[verified]` for the version string, `[inferred]` for the
"2.1 model / 2.0.06 SDK" pairing, which is the normal naming in that generation.

Note also that **`jp.live2d` classes carry no `.source` attribute** — they were compiled
without `-keepattributes SourceFile`, unlike the app's own code. That is why this
package is the only part of the tree where you get `.source`-based class-name recovery
for `com.mimikko.live2d.*` but not for `jp.live2d.*` `[verified]`.

### 1.1 Class-name recovery for the Mimikko layer

The `com.mimikko.live2d` classes are obfuscated to single letters but every one has a
`.source` attribute, so their identities are recoverable `[verified]`:

| Obfuscated | `.source` | Role |
|---|---|---|
| `framework/a` | `HitArea.java` | A named hit area (name + shape) |
| `framework/b` | `IPlatformManager.java` | Platform abstraction |
| `framework/c` | `L2DBaseModel.java` | **The model:** loads moc/settings/motions/physics, drives the update loop |
| `framework/d`, `d$a` | `L2DExpressionMotion.java` | Expression (`.exp.json`) playback |
| `framework/e` | `L2DHitAreas.java` | Hit-area collection + hit test |
| `framework/f` | `L2DMatrix44.java` | 4×4 matrix |
| `framework/g` | `L2DModelMatrix.java` | Model transform |
| `framework/h` | `L2DMotionManager.java` | Motion queue manager |
| `framework/i` | `L2DPose.java` | Pose / part-opacity groups |
| `framework/j` | `L2DPhysics.java` | **Physics** (parses `.physics.json`) |
| `framework/k` | `L2DPose.java` | Pose part-group runtime |
| `framework/l` | `L2DStandardID.java` | Standard parameter IDs (`PARAM_*`) |
| `framework/m` | `L2DTargetPoint.java` | Gaze/head target curve |
| `framework/n` | `L2DViewMatrix.java` | Camera/view matrix |
| `framework/o` | `Live2DFramework.java` | Framework entry |
| `framework/L2DEyeBlink` | `L2DEyeBlink.java` | Blink state machine |
| `view/a` | `Live2dManager.java` | Abstract manager: view creation, touch, resume/pause |
| `view/b` | `Live2dRenderer.java` | `GLSurfaceView.Renderer` |
| `view/Live2dView` | `Live2dView.java` | `GLSurfaceView` subclass |

Plus the app-side pieces in `def/` `[verified]`:

| Obfuscated | `.source` | Role |
|---|---|---|
| `def/aud` | `Live2dModel.java` | Concrete manager; `extends com.mimikko.live2d.framework.c` (`L2DBaseModel`) |
| `def/auf` | `AccelHelper.java` | Accelerometer → head/body angle |
| `def/aul` | `TouchManager.java` | Touch → drag distance / normalised coordinates |
| `def/aua` | `ILive2dHelper.java` | Platform interface: file open + **stream transform hook** |
| `def/aub` | `Live2dDefine.java` | Constants: `"servants"`, `"skins"`, `".model.json"`, `".mtn"`, `".ogg"`, `"sounds"`, `"lipsync"`, `"actions"`, `"cover"`, motion names (`"idle"`, `"idle_prepare_sleep"`, `"idle_sleep"`, `"in_sleep"`, `"pinch_in"`, `"pinch_out"`, `"shake"`) |
| `def/auc` | `Live2dHelper.java` | Singleton registry holding one `ILive2dHelper` |
| `def/bkw` | `ServantLive2dHelper.java` | The `ILive2dHelper` used by the servant module: resolves asset paths and decrypts streams |
| `def/auk` | `ModelSettingJson.java` | Parses `<name>.model.json` |
| `def/auj` | `ModelSetting.java` | Model setting model |
| `def/auh` | `FileManager.java` | Opens `assets://` / `file://` streams |

## 2. No native Live2D library exists — verified

This was a prior claim; it is now proven by direct binary inspection rather than
inference.

Method: read every `.so` in `<local>/dependencies/lib/` as raw bytes and search the ASCII
ranges for `Live2D`, `live2d`, `Cubism`, `cubism`, plus the expected SDK markers for
each library `[verified]`:

| File | `Live2D`/`Cubism` hits | SDK marker found | Belongs to |
|---|---|---|---|
| `armeabi-v7a/libBugly.so` | **0** | `Bugly` | Tencent Bugly |
| `armeabi-v7a/libpingpp.so` | **0** | `pingpp` | Ping++ |
| `armeabi-v7a/librsjni.so` | **0** | `RenderScript`, `rsjni` | RenderScript |
| `armeabi-v7a/libRSSupport.so` | **0** | `RenderScript` | RenderScript |
| `armeabi-v7a/libweibosdkcore.so` | **0** | `weibo` | Sina Weibo |
| `x86/*` (same five) | **0** | same | same |

**Zero occurrences of `Live2D` or `Cubism` in any native library** `[verified]`.

Corroborating evidence:

- The only `System.loadLibrary` call sites in the whole tree are
  `com.pingplusplus.android.crypto.Crypt` (`pingpp`),
  `com.tencent.bugly.crashreport.crash.jni.NativeCrashHandler`, and Bugly's
  `Beta`/`TinkerManager` loader paths `[verified]`. There is **no**
  `loadLibrary` for anything Live2D-shaped.
- The renderer is GLES **1.x**: `Live2dView extends android.opengl.GLSurfaceView`
  (`Live2dView.smali:2`) and the renderer uses
  `javax.microedition.khronos.opengles.GL10` throughout
  (`view/b.smali:78,128,138,141,146,151,156,163,168,173,178,185,190,195,210,233,262,266,280,311,316,321,324,358,364,367,372,377`)
  `[verified]`. A Cubism **Core**-based renderer would be GLES 2+ and would require a
  native `libLive2DCubismCore.so`.
- `jp.live2d.ALive2DModel` (1,175 lines) and `jp.live2d.b` (1,842 lines) are substantial
  Dalvik bytecode — the deform/rasteriser is implemented in Java, not delegated `[verified]`
  for size, `[inferred]` for the internal division of labour.

## 3. Model, texture and motion formats actually present

### 3.1 Legacy line (the archived build)

Formats present in the shipped asset, established by listing the archive (not by
extracting it — see `character-assets.md`) `[verified]`:

| Extension | Meaning in Cubism 2 | Count in the built-in pack |
|---|---|---|
| `.moc` | Cubism 2 model binary | 9 |
| `.model.json` | Model setting: which moc, which textures, which physics/hitarea | 16 |
| `.physics.json` | Physics rig (input/output `Param*`, `PhysicsHair` chain) | 9 |
| `.hitarea.json` | Named hit areas | 9 |
| `.mtn` | Cubism 2 motion | 320 |
| `.png` | Texture atlas | 51 |
| `.ogg` | Voice | 290 |
| `.json` | Metadata (`meta.json`, `actions.json`, `action_categories.json`, `skin_default.json`, `index.json`) | 63 |

Path conventions are compiled into `def/aub` (`Live2dDefine.java`) `[verified]`:
`"servants"`, `"skins"`, `".model.json"`, `"sounds"`, `".ogg"`, `"lipsync"`, `".mtn"`,
`"actions"`, `"cover"`.

There is **no** `.moc3`, no `.model3.json`, no `.physics3.json`, no `.motion3.json`
anywhere in the archived build `[verified]`. Model files are AES-encrypted at rest
(§6).

### 3.2 Modern line (4.4.2), for contrast

The modern line is not present as an APK in this repository, only as extracted
material `[verified]` (`<local>/historical/research/rendering/modern-builtin-extracted/`,
`<local>/historical/research/rendering/新版_live2d类.txt`, `<local>/historical/research/network/modern/**`). It is a
different engine and a different format `[reported]`, corroborated by the class list
`[verified]`:

| Aspect | Legacy (archived) | Modern (4.4.2) |
|---|---|---|
| Engine | `jp.live2d` (Cubism 2 SDK 2.0.06, pure Java) | `com.live2d.sdk.cubism.core.*` — `Live2DCubismCore`, `Live2DCubismCoreJNI`, `CubismMoc`, `CubismModel`, `MocVersion` (Cubism 4/5, native Core) |
| App glue | `com.mimikko.live2d.framework.*` | `com.mimikko.app.lib.actor.cubism.LAppDelegate`, `com.mimikko.app.lib.bundle.CubismJson`, `com.mimikko.app.lib.stage.client.plugin.cubism.*` |
| Model | `.moc` | `.moc3` (e.g. `pomodoro-miruku2.moc3`, 3.87 MB; `miruku2_default.moc3`, 1.19 MB) |
| Setting | `.model.json` | `.model3.json` |
| Physics | `.physics.json` | `.physics3.json` (15,958 B for `miruku2_default`) |
| Motion | `.mtn` | `motion3.json` (`[unverified]` — no `.motion3.json` was found in the extracted set; only `motions/` `.mtn`-era files in the legacy pack) |
| Behaviour scripting | `actions.json` (data-driven voice lines) | **`.mkai`** — 11 protobuf node-graph modules (`alarm`, `battery`, `dressup`, `idle`, `lifecycle`, `network`, `shake`, `tap`, `tsukkomi`, `userevent`, `weather`) |
| Pack metadata | `meta.json` | `meta.mko` (protobuf) |

The `.mkai` format is worth recording because it is the modern line's extension point:
the files are **protobuf-encoded behaviour graphs** — node records named `Event`,
`Wake`, `Tsukkomi`, `Branch`, `Action`, `ActionGroup`, with edges keyed `out`/`in`,
`next`/`prev`, `true`, and payloads of type
`type.googleapis.com/google.protobuf.StringValue` `[verified]` by reading
`voice_miruku2_chinese_lv1/modules/tsukkomi.mkai` and `.../dressup.mkai` as text.

**Formats are not interchangeable between lines.** A `.moc3` cannot be loaded by
`jp.live2d`; the engine has no code path for it. This matches the prior conclusion
`[reported]` and is consistent with the class inventory `[verified]`.

## 4. How the character view is composited into the launcher

There is **no overlay window**. The character is a `GLSurfaceView` inserted as a child
of a launcher `CellLayout`'s full-screen widget layer.

```
MimikkoLauncher
  └─ ServantViewProxy (def/azi)                       [launcher side]
       j(CellLayout) :574
         svc.getServantView(context, callback) :586-600
         cellLayout.getFullScreenWidgetLayer()
                   .removeAllViews()               :~592
         cellLayout.getFullScreenWidgetLayer()
                   .addView(servantView)           :~600

  IServantBindViewService (ServiceLoader)
  └─ com.mimikko.servant.service.ServantBindViewService
       getServantView() :29-33
         -> def/bkz (ServantViewPresenter).a(callback) :32
              -> Live2dView  (field dib)

  Live2dView extends android.opengl.GLSurfaceView  (Live2dView.smali:2)
       constructor :45  super(context)
       setZOrderOnTop(false)  :59                 <- renders inside the window, not on top
       setRenderer(Live2dRenderer)  :1257
```

Verified details `[verified]`:

- `Live2dView.smali:59` calls `setZOrderOnTop(false)`. With `true` the surface would
  punch through everything in the window; with `false` it participates in normal
  composition. This is the single line that makes the character sit *behind* the
  launcher's own UI elements rather than above them.
- `def/azi.smali:78-84` returns early and logs `"can't create servant widget view by
  invoke."` when `getServantView` returns null — the failure mode when the servant
  plugin is absent.
- The `CellLayout` full-screen widget layer is an AOSP Launcher3 concept; the character
  therefore occupies exactly one workspace "cell layer", which is why the launcher can
  page away from it and why `ShadowLayerView`
  (`com.mimikko.mimikkoui.launcher3.customization.shadowlayer.ShadowLayerView`) is a
  sibling view rather than part of the GL surface `[inferred]` from the class layout.

Compositing summary: the character is an in-window GLES1 surface inside the Launcher
activity's `CellLayout`, drawn behind the icon layer and above the wallpaper.

## 5. The physics / hit-area / motion pipeline

### 5.1 Per-frame path

```
Live2dRenderer.onDrawFrame(GL10)                 view/b.smali:78
  glClear                                        :128
  Live2dManager.f(GL10)                          :133   -> updates model, then draws
     ...
  glMatrixMode / glLoadIdentity / glMultMatrixf  :138-233
  def/aud.c(GL10)                                :262   -> L2DBaseModel draw
  glPopMatrix                                    :266
onSurfaceChanged(GL10,int,int)                   :280
  manager.onSurfaceChanged -> glViewport, glOrthof (orthographic camera)
```

`Live2dManager.f(GL10)` is the per-frame update+draw entry
(`com/mimikko/live2d/view/a.smali:774`) `[verified]`. Note the update and the draw are
the same call: there is no separate `update()` in the `Renderer` contract, so physics
and motion advance at the surface frame rate `[inferred]`.

### 5.2 Motion

- Motion files are Cubism 2 `.mtn`, one file per motion, named by a UUID plus the
  `.mimikko.mtn` suffix inside the pack (§ `character-assets.md`).
- `L2DMotionManager` (`framework/h`) owns the motion queue; `Live2dManager` drives it
  and `ServantViewPresenter` selects motions by **name string**, which is why the
  motion names are hard-coded constants in `def/aub`: `"idle"`,
  `"idle_prepare_sleep"`, `"idle_sleep"`, `"in_sleep"`, `"pinch_in"`, `"pinch_out"`,
  `"shake"` `[verified]`.
- The same `.mtn` naming is reused for **lip-sync**: `def/aub` declares
  `bOO = "lipsync"`, `bOP = "sounds"`, `bOQ = ".mtn"` `[verified]`, and the pack
  contains a parallel `lipsync/` tree with one `.mtn` per voice line (§
  `character-assets.md`). Lip-sync is therefore implemented as a mouth-parameter motion
  clip played alongside the `.ogg`, not as runtime audio analysis `[inferred]` from the
  file pairing.
- Expression playback uses `L2DExpressionMotion` (`framework/d`) parsing `.exp.json`
  `[verified]` for the class; no `.exp.json` exists in the shipped pack `[verified]`.

### 5.3 Physics and hit areas

- **Physics:** `L2DPhysics` (`framework/j`) parses the `.physics.json` and drives a set
  of `jp.live2d.physics.PhysicsHair` chains (`PhysicsHair`, `$Src`, `$Target`, `$a`–`$e`
  inner classes, 8 classes) `[verified]`. Each skin directory in the pack carries its own
  `<skinId>.physics.json` (2,944 B for one measured sample) `[verified]`. Two global
  defaults also ship at `assets/servants/servant_model.physics.json` (5,136 B) and
  `assets/servants/servant_model.hitarea.json` (976 B), resolved by
  `ServantLive2dHelper` (`def/bkw`) when a model has no per-skin file:

  ```
  def/bkw.smali:175  "assets://servants/servant_model.hitarea.json"
  def/bkw.smali:180  "assets://servants/servant_model.physics.json"
  ```

  Both are listed in `apktool.yml`'s `doNotCompress` — they are read as uncompressed
  assets `[verified]`. Prior notes correctly flag that adding resources of this kind
  requires updating `doNotCompress` `[reported]` (`<local>/historical/research/architecture/14_链路_皮肤包与商店.md` §3).

- **Hit areas:** `HitArea` (`framework/a`) + `L2DHitAreas` (`framework/e`) parse
  `<skinId>.hitarea.json`, giving named regions. Touch input flows
  `TouchManager` (`def/aul`) → `Live2dManager.a(Context,float,float)` /
  `b(Context,float,float)` / `s(float,float)` → hit test → `ServantOrder` posted to the
  servant control plane (`IServantControllerService.playSound(ServantOrder)`)
  `[verified]` for the interfaces and manager methods; `[inferred]` for the exact
  call that turns a hit into an order.

- **Gaze / head tracking:** `L2DTargetPoint` (`framework/m`) supplies the smoothed
  target that the view matrix uses to turn the head toward the touch point;
  `AccelHelper` (`def/auf`) is an alternative input source from the accelerometer
  `[verified]` for both classes' existence, `[inferred]` for the arbitration between
  them.

### 5.4 Matrices and camera

`L2DMatrix44` (`framework/f`), `L2DModelMatrix` (`framework/g`) and `L2DViewMatrix`
(`framework/n`) are the three matrix types. `Live2dManager.getViewMatrix()`
(`view/a.smali:940`) returns the `L2DViewMatrix`, and `getViewType()`
(`:963`) reports the current camera mode `[verified]`. Scaling constants for the
default view are compiled into `def/aub`: `bOX = 2.2f`, `bOY = 0.6f`, `bOZ = -1.0f`,
`bPa = 1.0f`, `bPb..bPe = ±8.0f` `[verified]`.

## 6. Encryption of model data at rest

Model data is wrapped in AES before it reaches the engine. The transform is applied as
a stream filter, so the engine never sees ciphertext:

```
def/aud (Live2dModel)  :483  def/auh.open(path) -> InputStream
                       :487  def/auc.D(InputStream) -> InputStream
def/auc (Live2dHelper) :53-68  forwards D() to the registered ILive2dHelper
def/bkw (ServantLive2dHelper)
                       :36-44  D(in) = com.mimikko.common.utils.a.v(in)  -> CipherInputStream
                       :40
com.mimikko.common.utils.a (AESUtils)
                       :11     key literal (19 chars, redacted: mimikk… )
                       :15     "AES/CBC/PKCS5Padding"
                       :17     0x10  (bLN = 16, block/key size)
                       :570    key literal again, inside jp(int)
                       :574-586 copies the key bytes into a 16-byte buffer,
                                zero-filling beyond the key length
                       :588-600 SecretKeySpec(key16,"AES"), IvParameterSpec(new byte[16])
```

Verified cryptographic parameters `[verified]`:

| Parameter | Value |
|---|---|
| Algorithm | AES |
| Mode / padding | CBC / PKCS5Padding |
| Key length used | 128 bit (a 16-byte buffer is filled from the ASCII literal and zero-padded) |
| IV | 16 zero bytes |
| Key material | one ASCII constant, first 6 characters `mimikk`, remainder withheld (SPEC §8) |

This resolves a standing confusion in the prior material. `<local>/historical/docs-planning/工程现状报告_给高级模型.md`
§6.1 item 3 lists "the division of labour between two AES keys" (translated), and
`<local>/historical/research/rendering/live2d-format-research.md` §3 quotes a 19-character reading of the
literal while `<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` §5 quotes a 16-byte one
`[reported]`. Both are redacted to `mikkoui…` here per SPEC §8.

**There is exactly one key literal, and only two occurrences of it, both in code that
is part of the same derivation** — `def/ath.smali:9` (`Keys.java`, a public constant)
and `com/mimikko/common/utils/a.smali:11` and `:570` (`AESUtils.java`) `[verified]`.
The 19-character literal is copied into a 16-byte buffer, so the *effective* AES-128
key is its first 16 characters — the same bytes both documents are describing. Both
documents are describing the same key at different lengths. **There are not two keys.**
The "division of labour" question is void. The literal itself is only redacted here, not
in the tracked smali, because the decompiled record must not be falsified.

The modern line uses a different scheme (AES/CTR/NoPadding) `[reported]`
(`<local>/historical/research/architecture/14_链路_皮肤包与商店.md` §6); it is a different key material
and is out of scope for the archived build.

## 7. The 32-bit native library question — resolved

Prior material carried two separate worries and merged them:

1. "native libraries are 32-bit only" — the app cannot install on 64-bit-only devices (§2 of
   `<local>/historical/docs-planning/工程现状报告_给高级模型.md` constraint C5).
2. "zero Live2D native libraries under `lib/`" — the Live2D engine is pure Java (constraint C8).

Both are true and they are **unrelated**. The open question in SPEC §6.3 asked
whether any `.so` belongs to Live2D. Verified answer:

### 7.1 ABI coverage, measured from the actual APKs

| APK | zip entries | `lib/` ABIs | libraries |
|---|---|---|---|
| `<local>/baseline/archived.apk` | 2,393 | `armeabi-v7a`, `x86` | 5 (`Bugly`, `pingpp`, `rsjni`, `RSSupport`, `weibosdkcore`) |
| `<local>/upstream/official-2.7.6/兽耳桌面_官方原版_2.7.6.apk` | 2,423 | `armeabi-v7a`, `x86` | same 5 |
| `<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk` | 1,645 | `armeabi` | 1 (`libBugly.so`) |

All three enumerated directly `[verified]`. **No `arm64-v8a` directory exists in any
of them** `[verified]`. The pure launcher is even narrower: one ARMv5 library.

The official 2.7.6 build has the same limitation as the archived build, so
"32-bit only" is not damage introduced by repackaging — it is how the app shipped.

### 7.2 The answer

**No `.so` in this application is part of the Live2D stack. All five are unrelated
third-party SDKs.** The Live2D engine is 100 % Dalvik bytecode (`jp.live2d` 25 classes
+ `com.mimikko.live2d` 26 classes). Consequences:

- The 32-bit constraint has **nothing to do with rendering**. Removing or replacing
  a native library will not change how the character draws, and porting Live2D to
  arm64 is not a build-flag exercise — there is nothing to port.
- The 32-bit constraint *is* a hard installability limit, because ABI filtering is
  per-APK: a device with no 32-bit compatibility layer cannot install a package that
  only ships `armeabi-v7a`/`x86`.
- The two RenderScript libraries (`librsjni.so`, `libRSSupport.so`) are dead weight:
  there is **no `android.support.v8.renderscript` package in the dex** (0 classes)
  `[verified]`, and no `loadLibrary` call for them `[verified]`. Dropping them would
  remove ~2.1 MB per ABI with no code path affected `[inferred]` — a cheap experiment
  for anyone attacking the size or the ABI story.
- One of the two "real" native dependencies would remain either way: `libBugly.so`
  (crash/hotfix) and `libpingpp.so` (payment) are both loaded from Java
  (`System.loadLibrary` at `com/pingplusplus/android/crypto/Crypt.smali:13` and
  `com/tencent/bugly/crashreport/crash/jni/NativeCrashHandler.smali:448`) `[verified]`.
  Removing Bugly and Ping++ removes the last native code and with it the 32-bit
  constraint — at the cost of crash reporting and in-app payment `[inferred]`.

### 7.3 Cross-line note

The modern 4.4.2 line *does* ship ABI-specific native code: one extracted sample in the
research tree, `<local>/historical/research/security/asset-encryption-modern/native-samples/libEncryptorP-arm64.so`,
is an ELF64 AArch64 object (`e_machine = 0xB7`) `[verified]`, contains the string
`Encryptor`, and contains **zero** `Live2D`/`Cubism` strings `[verified]`. So even in
the modern line the arm64 native code is an *asset encryptor*, not the renderer — the
renderer there is the separate Cubism Core native library
(`com.live2d.sdk.cubism.core.Live2DCubismCoreJNI`), which is not in this repository
`[verified]` for the class, `[unverified]` for the library file.

## 8. Corrections to prior material

1. "Cubism 2.1" `[reported]` → the SDK identifies itself as **2.0.06**, and the model
   container is the Cubism 2.1-era `.moc` `[verified]`. Both statements are usable but
   they are not the same claim; prefer "SDK 2.0.06, `.moc` models".
2. "zero Live2D native libraries under `lib/`" `[reported]` (translated) → confirmed and generalised: **no `.so`
   in the APK is Live2D-related** `[verified]`. The prior phrasing implied the absence
   was specific to Live2D among a set of otherwise-related libraries; in fact all five
   libraries are unrelated to rendering.
3. "two AES keys, division of labour unverified" `[reported]` → **one key literal, truncated to 16 bytes**
   `[verified]`. See §6.
4. "assistant appearance swap: the character floats over the desktop as an overlay" `[reported]` → it is a child view inside
   the launcher's `CellLayout` full-screen widget layer, with
   `setZOrderOnTop(false)` `[verified]`. See §4.

## Sources

- `archived/decoded/smali_classes2/jp/live2d/Live2D.smali` (version field `dLt`)
- `archived/decoded/smali_classes2/jp/live2d/ALive2DModel.smali`, `b.smali`, `motion/*`, `physics/PhysicsHair*.smali` (enumerated)
- `archived/decoded/smali/com/mimikko/live2d/framework/*.smali` (17 files, `.source` mapped)
- `archived/decoded/smali/com/mimikko/live2d/view/a.smali` (lines 43-1183), `b.smali` (lines 78-377), `Live2dView.smali` (lines 2, 45, 59, 1257)
- `archived/decoded/smali_classes3/def/aud.smali` (lines 1-30, 483-499), `auf.smali`, `aul.smali`, `aua.smali`, `aub.smali`, `auc.smali` (lines 53-68), `auk.smali`, `auj.smali`, `auh.smali`
- `archived/decoded/smali_classes3/def/bkw.smali` (lines 36-44, 140-200)
- `archived/decoded/smali/com/mimikko/common/utils/a.smali` (`AESUtils.java`, lines 11, 15, 17, 570-600)
- `archived/decoded/smali_classes3/def/ath.smali:9`
- `archived/decoded/smali/def/azi.smali` (lines 78-100, 555-620)
- `<local>/dependencies/lib/armeabi-v7a/*.so`, `<local>/dependencies/lib/x86/*.so` — byte scan
- `archived/decoded/apktool.yml` (`doNotCompress` entries)
- `<local>/baseline/archived.apk`, `<local>/upstream/official-2.7.6/兽耳桌面_官方原版_2.7.6.apk`, `<local>/upstream/official-launcher-1.0.1/MimikkoUI纯净版_官方原版_1.0.1-962.apk` — zip/lib enumeration
- `<local>/historical/research/rendering/live2d-format-research.md`
- `<local>/historical/research/rendering/新版_live2d类.txt`
- `<local>/historical/research/rendering/modern-builtin-extracted/**` (file listing, `.mkai` and `meta.mko` inspection)
- `<local>/historical/research/security/asset-encryption-modern/native-samples/libEncryptorP-arm64.so` (ELF header + string scan)
- `<local>/historical/research/architecture/14_链路_皮肤包与商店.md` §3, §6
- `<local>/historical/docs-diagnostics/联网失效根因与助手页诊断.md` §4, §5
- `<local>/historical/docs-planning/工程现状报告_给高级模型.md` §2 (C5, C8), §6.1
