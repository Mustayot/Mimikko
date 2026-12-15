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

This compiles the existing standalone smoke source and the pinned 2.0.06
Java closure before compiling the experiment. It does not assemble, sign,
install or start an APK. The experiment method is not registered in any
normal application or smoke manifest.

For a separately approved disposable device run, an instrumentation owner
supplies its own attached `TextureView` and calls
`ClassicAndroidVisualProbe.render` on one worker with that exact
`SurfaceTexture`. The owner must retain and size the buffer/window until
return. Use that test app's private files area and pin the selected ordinary
readable files by digest and byte size before the run. Supply the placement
and unprojected view as explicit calibration; a guessed test placement
cannot establish an original screen match. The probe loads geometry, draws,
checks nonempty output with transparency in the actual EGL color buffer,
swaps and releases. A passed swap would still need an independent displayed
frame check on the owner window. Do not run against another app's surface,
commit evidence bytes, or treat method availability as device success.

## Evidence and limit

- API 35 source-only compile: **PASS**, 69 descriptors / 50 restored Java
  sources plus the Android visual probe and unchanged synthetic smoke route.
  API 35 exposed an outdated checked exception around
  `MediaPlayer.setDataSource(MediaDataSource)`; the synthetic probe and
  production voice source now compile with the actual signature.
- Scoped host tests: **13 PASS**, covering visual-only geometry, the
  unchanged full-variant requirement, ordered atlases, omissions and bad
  bindings, and fixed snapshot validation.
- Using the same separately authorized readable MOC as the
  [desktop comparison](../desktop-qualification/README.md), the actual
  recovered Java Cubism **2.0.06** decoder opened the genuine **2480×3507**
  model and completed a CPU model update with no Live2D error. This did not
  create an Android or GLES context; desktop software GLES evidence uses
  the separate JS core and is not this probe's result.
- Android installation, EGL/TextureView frame, Android sound, original
  authored motion and paired official 2.7.6 comparison: **NOT_RUN**.
  The selected set remains an unactivated visual input with no matched
  action/lip/voice proof.
