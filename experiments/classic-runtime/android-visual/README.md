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
with `VisualSurfaceLease.java` and `VisualTrialPair.java` to check both
Update/return orders, delayed timestamp latching and stale ownership, copy
failure (including partial copies), deferred exact-once release and shared
worker/snapshot semantics across trial and owner changes.

## Self-contained synthetic pose and atlas check

The same standalone test APK can run the real Cubism 2, GLES producer,
TextureView latch and two-phase atlas control **without any staged media**.
Explicitly select its synthetic mode on an already approved disposable
installation. The probe writes its own tiny, source-authored MOC and two
rectangular colored PNGs to a unique temporary test cache directory.
It reads that manifest through the same pinned geometry path, then
deletes the cache inputs before creating the view. Nothing is copied
from another app, and there is no production role, voice or receipt.

The fixture has two separated triangles with distinct atlas slots. Its
declared pose selects the first. The latched image must show the authored
blue color in the first triangle, zero alpha in the second, and zero
alpha outside both. The unchanged second phase additionally insists on
zero visible pixels in both EGL and TextureView. This is an engineering
test of the real rendering path, **not** original art, pixel or 2.7.6
parity. No synthetic screenshot is saved by the runner.

After the same separately approved fresh test-only APK installation,
the explicit command is:

    adb -s "$approved_serial" shell am instrument -w -e classic_visual_mode synthetic \
      org.mimikko.classicvisualprobe/org.mimikko.launcher.companion.VisualProbeRunner

Require both a successful instrumentation result and
`CLASSIC_ANDROID_VISUAL_SYNTHETIC=PASS`. No fixture staging is needed. The
default mode remains the separate private-original procedure below and
does not fall back to synthetic after an error.

The manual **Synthetic Cubism 2 Android render** GitHub Actions workflow on
`main` runs this pair on a disposable API 28 x86 SwiftShader emulator in
the existing loopback-only namespace, using only the standalone APK. It
does not run as part of `all`, pull requests or ordinary CI. A passing
receipt is synthetic emulator evidence only. A blocked setup, incomplete
receipt or timeout is not an observed render defect. No screenshots,
APKs, donor assets or physical-device outcomes are delivered by this job.

To verify the generated input, real staged Cubism part selection and the
pixel predicates without Android, first run the source-only compile above:

    mkdir "$new_output/host-check"
    java -m jdk.compiler/com.sun.tools.javac.Main -proc:none \
      -cp "$new_output/classes:$ANDROID_HOME/platforms/android-35/android.jar" \
      -d "$new_output/host-check" \
      experiments/classic-runtime/android-visual/VisualSyntheticFixtureHost.java
    java -cp "$new_output/host-check:$new_output/classes:$ANDROID_HOME/platforms/android-35/android.jar" \
      org.mimikko.launcher.companion.VisualSyntheticFixtureHost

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
returns before a destroyed texture may be released. Before launch the runner reads one manifest, verifies its files, and retains
one immutable geometry/transform snapshot for both phases. A single serial
worker for the test process prevents recreated owners from overlapping in
the legacy core. An Update is only a hint: after swap and worker return,
the UI posts a bounded check for a new latched timestamp on the same live
surface. Outside the listener it calls `TextureView.getBitmap` into two
distinct opaque sentinel states and requires identical pixels from the same
timestamp, so a failed copy that leaves its destination unchanged cannot
pass ([Android 15 TextureView source](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/view/TextureView.java)).
It then checks
for mixed transparent/visible pixels. The second phase uses a fresh view
and the same in-memory geometry but uploads blank textures,
requiring zero visible pixels in **both** EGL and the updated TextureView.
This control never modifies the supplied files. Neither phase plays a
motion or voice, moves Home state or publishes a receipt.

Require both the explicit runner marker and a successful instrumentation
result. Use the reported private cache PNG for independent visual
inspection of the original readback, not a repository upload. A marker,
nonzero alpha or a successful swap is not evidence of official visual
parity. The archive, desktop readback and stock APK remain separate inputs.

## Evidence

- The previous isolated owner at `fdbd68de` compiled against API 35 with
  the 69-descriptor, 50 Java-source closure. This correction passed five
  focused JVM control groups, five disposable Activity controls with host
  doubles, and shell syntax checking. It was not compiled
  against API 35 in the reset workspace; the SDK jar was not available.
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
