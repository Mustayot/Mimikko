# Offline legacy frame qualification

**One rendered original export, not Android playback or 2.7.6 parity.**
This standalone probe uses a separately authorized, already-readable Cubism 2
model and its ordered atlas files. It does not contain, fetch, convert or
register character assets or a vendor SDK. The inspected historical
JavaScript core was Live2D **2.1.00_1**; this is not proof of the candidate's
recovered Java/GL10 2.0.06 path.

Run on an isolated Linux host with Node, Python 3, Pillow, EGL and Mesa GLES.
Use only an already authorized, inspected legacy JS core. Node's VM is not
a security boundary for untrusted code. Keep the selected outfit's documented
relative paths intact and all files, intermediary traces and output outside
Git. This is not a general importer. Never feed replay with an untrusted
trace, protected archive or a URL.

```sh
node experiments/classic-runtime/desktop-qualification/trace.cjs \
  "$reviewed_core" "$color_setting" "$private_trace"
LIBGL_ALWAYS_SOFTWARE=1 python3 experiments/classic-runtime/desktop-qualification/replay.py \
  "$outfit_root" "$private_trace" "$private_frame"
```

An optional final `20` on the Node command selects a test-only head-angle
parameter. It isn't a recorded motion. Use new output paths for each run.
The Node probe loads the MOC through the legacy SDK and records its own
shader, geometry, texture and draw calls. The Mesa runner compiles and links
those shaders, binds the checked GLES buffers, and uploads real PNGs in the
descriptor order. It requires nonempty original output and zero visible
pixels on a second, otherwise identical draw sequence with empty atlases.
The legacy shader/transport needs vertically corrected atlas upload and
premultiplied alpha. The diagnostic without vertical correction was visibly
scrambled; that diagnostic is not a successful frame.

## Observed result

One authorized Mengmengnai official-outfit export contained an ordinary
legacy MOC, color setting, separate valid JSON physics and hits, and three
1024×1024 PNG atlases in descriptor order. The MOC parsed into a 2480×3507
legacy canvas. This was not the repository's static preview image. On
llvmpipe / OpenGL ES 3.2 (Mesa 25.0.7), the SDK's 105 indexed draws yielded
a coherent 640×900 first image with 122,419 visible pixels and zero in the
clear-atlas control; the test head angle changed 44,530 RGB pixels. The
visually inspected frame retains a subtle translucent backing region that
has not been reconciled with official alpha behavior. No authorship or
official L1 selection is inferred from an outfit label.

The exact outfit settings did not specify motions, and no matching legacy
motion package was found under the supplied matching skin/color folders.
A separately labeled 4.0.1 Mengmengnai sample decoded as non-silent
stereo 44.1 kHz Vorbis, duration 3.042 s; it was not synchronized or treated
as 2.7.6. No Android, authored body/lip timing, actual speaker, launch
role, integration or official paired parity claim follows here.

The stock tracked archive and APK exist. The two loose stock geometry
entries in the repository returned HTTP 400/non-UTF-8 on ordinary text reads.
This does not explain how their stock app reads them and does not establish
absence. The isolated environment had no approved Android runtime; launch
with its nominal Chromium wrapper also failed before loading assets due
to a missing Chromium binary. The successful path above used exactly the
separately authorized ordinary outfit and the inspected legacy core, with
no ZIP member access and no production provider changes.
