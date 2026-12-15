# Isolated Android legacy visual qualification

This source-only experiment can draw an independently authorized, readable
geometry set without the motion catalogue or a voice profile. It does not
construct `ClassicReadiness.Prepared`, write a receipt, register a catalog,
start Home, or run a motion/media session. The production path still requires
the same verified release/profile/rows and separately reviewed playback proof.

`ClassicVisualPack` takes the same bounded, immutable verified snapshot as
the production pack. `ClassicGeometry` resolves the descriptor's exact
parent MOC, ordered atlas slots and physics/hit metadata. Both routes use
`ClassicGles` to load model, PNG textures and geometry. A probe can render
without a witnessed tap; production still checks the exact tap and preserves
all readiness, wardrobe and input gates. This is a Cubism 2 implementation;
it does not add or assume a future renderer.

## Source-only check

```sh
sh experiments/classic-runtime/android-visual/compile.sh \
  "$ANDROID_HOME/platforms/android-35/android.jar" "$new_output"
```

This compiles the existing synthetic smoke source and the pinned Java 2.0.06
closure, then the isolated visual owner and runner. It performs no APK/device
operation. The plain JVM `VisualSurfaceLeaseHost` can be compiled and run
with `VisualSurfaceLease.java` to check both Update/return orders, early or
zero producer timestamps, and deferred exact-once release after destruction.

## Deliberate disposable Android procedure

Use only an already approved disposable instance and its exact selected serial.
A separate, self-instrumented test APK uses package
`org.mimikko.classicvisualprobe`, dedicated private process `:visual`, a
nonexported activity, and no requested permissions. It includes no character
assets or catalog. When there is a device on which to execute it, the
explicit `build.sh NEW_LOCAL_DIRECTORY` command can build a locally signed
test APK from an existing API/build-tools 35 SDK. Never package the private
asset folder or use this artifact against an installed Mimikko app.

Confirm that the standalone test package does not already exist, then use
only a **fresh-only** install on that disposable target. No auto-scan,
replace, uninstall, emulator reset, or automatic run is provided. Stage an
independently authorized ordinary loose outfit into the test package's own
`files/classic-verified-work/<release>/` using its existing app-private
test access (`run-as`). Never stage from the original installed app or an
archive. Model setting, parent MOC, PNG atlas order and named JSON geometry
must agree. Stage the fixed file `files/classic-visual-manifest.txt`:

```text
classic-visual-v1
release=<local identifier>
skin=<skin identifier>
color=<color identifier>
placement=<16 comma-separated finite floats in column-major order>
view=<scaleX,scaleY,offsetX,offsetY>
<exact logical name> <byte count> <lowercase SHA-256>
<one line per retained file>
```

Logical keys follow the [verified snapshot layout](../first-original-frame.md).
No URI, wildcard, guessed asset stem or automatic file discovery. Placement
and view are supplied explicitly; viewport fitting can support this
qualification experiment without becoming the reference setting. Only
after staging and checking the exact disposable context, run:

```sh
adb -s "$approved_serial" shell am instrument -w \
  org.mimikko.classicvisualprobe/org.mimikko.launcher.companion.VisualProbeRunner
```

The runner presents an actual hardware-accelerated, nonopaque TextureView
at fixed 400×560 pixels. The same dedicated worker owns exactly one
original GLES scene at a time; it queries and checks the actual EGL buffer
dimensions, reads the framebuffer, swaps, closes the native window, and
returns before a destroyed texture may be released. The UI requires a
producer Update after the exact swap began, current view/surface identity
and worker return. It separately calls `TextureView.getBitmap` and checks
for mixed transparent/visible pixels. The second phase uses a fresh view
and the same verified MOC and atlas files but uploads blank textures,
requiring zero visible pixels in **both** EGL and the updated TextureView.
This control never modifies the supplied files. Neither phase plays a
motion or voice, moves Home state or publishes a receipt.

Require both the explicit runner marker and a successful instrumentation
result. Use the reported private cache PNG for independent visual
inspection of the original readback, not a repository upload. A marker,
nonzero alpha or a successful swap is not evidence of official visual
parity. The archive, desktop readback and stock APK remain separate inputs.

## Evidence

- Exact API 35 source-only compilation **PASS** with the 69-descriptor,
  50 Java-source closure and the isolated Android owner. Three focused
  JVM lifetime groups **PASS**; they do not simulate Android rendering.
- The preceding work compiled the actual 2.0.06 Java decoder and loaded
  and updated the authorized 2480×3507 MOC on the host. The separate
  [Cubism JS/Mesa frame](../desktop-qualification/README.md) is not
  this Android probe's result.
- No device runner, APK build, actual EGL/TextureView readback, Android
  voice or paired official reference comparison were executed here.
  The environment had no already available adb/emulator/KVM. Next decisive
  operation is the two-phase probe above on an approved disposable Android
  target, followed by inspection of its actual readback. No normal
  provider or readiness registration was changed.
