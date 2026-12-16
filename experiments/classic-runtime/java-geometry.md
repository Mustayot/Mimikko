# Recovered Java core: nine historical outfit checks

**Host only.** All nine [historical pairs](historical-geometry-joins.md)
produced recognizable, distinct Mengmengnai frames from their actual MOCs
and ordered PNGs. This checks the staged Java 2.0.06 core rather than the
[earlier JS core](desktop-qualification/README.md). It is not an Android
surface, a playable pack or a 2.7.6 acceptance result.

## Reproduce locally

Use the [staging and compilation steps](README.md#reproduce) first,
including the synthetic smoke. Use a private, disposable Linux environment
with JDK 17+, Python 3, Pillow, EGL and Mesa desktop compatibility GL.
Only run this on reviewed, authorized, already-readable copies outside
the checkout. Keep the parent skin and color directory names and the
descriptor's relative paths intact. The input is the color setting, not
an archive. Do not use untrusted files or publish the pipe, paths, output
or source material. No downloading, unpacking, conversion or registration
is part of this test.

```sh
probe=experiments/classic-runtime
app=app/src/main/java/org/mimikko/launcher/companion
javac -proc:none -source 8 -target 8 -encoding UTF-8 \
    -cp "$out/classes:$sdk" -d "$out/classes" "$probe/ClassicGeometryTrace.java" \
    "$probe/ClassicPhysicsTimeline.java" "$app/ClassicFrame.java" "$app/ClassicHitAreas.java"
python3 -B "$probe/geometry_render.py" "$out/classes" "$sdk" \
    "$private_color_setting" "$new_private_frame"
```

Repeat with a new output for each pair. Verify skin and color against the
historical register separately. The script checks relative names, not
provenance, entitlement or official selection. Inspect the resulting
neutral frame; a nonempty buffer does not validate UVs or identity.

## What ran

The [Java probe](ClassicGeometryTrace.java) loads each MOC, binds each
slot, updates the model, resolves the sidecar's ordered mesh IDs and
runs the maintained ClassicFrame and ClassicHitAreas on current vertices.
The 640×900 diagnostic stretches the entire canvas to the viewport.
The neutral face point (300.5, 200.5) selects `tap_face` for TAP but not
FLICK; the top-left corner misses. The [replay](geometry_render.py)
checks alpha above 127 at that face pixel and zero in the corner. The
grid samples every fourth pixel in both directions, starting at (0.5, 0.5).

A GL10 proxy records state and snapshots indexed geometry at each draw,
before the shared vertex and UV buffers are reused. The host replays
the commands on a fresh OpenGL compatibility pbuffer using premultiplied
RGBA in descriptor order, original row order, linear filtering and edge
clamping. It checks slot bindings, release, GL errors, mixed coverage and
a second fresh replay of the same calls with fully zeroed atlas data.
The diagnostic pose is a separate load with `PARAM_ANGLE_X` set to 20,
not an authored motion or transition. Both poses require zero RGBA
throughout their clear controls.

## Observed host results

Base `df39bebc`, Java 21 targeting 8, staged closure 69 descriptors / 50
source files, Mesa 25.0.7 llvmpipe OpenGL 4.5 compatibility, Pillow 13.
GLES1 context creation failed on this host. The existing desktop synthetic
triangle test still produced 1,830 / 1,653 / 1,485 opaque pixels. Both
staging controls passed. All nine neutral frames were visually inspected.

| Pair | Bound slots | Draws per pose | Neutral nonzero alpha | Pose nonzero alpha | RGB pixels changed |
| --- | ---: | ---: | ---: | ---: | ---: |
| C1.2 | 3 | 105 | 152044 | 151435 | 56733 |
| C2.1 | 3 | 124 | 156935 | 156328 | 59828 |
| C3.1 | 3 | 138 | 154897 | 154436 | 62328 |
| C4.1 | 4 | 119 | 159110 | 158019 | 62950 |
| C5.1 | 3 | 141 | 154014 | 153567 | 60628 |
| C6.1 | 4 | 180 | 192477 | 192045 | 67396 |
| C7.1 | 3 | 120 | 164403 | 162647 | 67829 |
| C8.1 | 3 | 158 | 151804 | 151188 | 62655 |
| C9.1 | 3 | 126 | 156485 | 155839 | 57793 |

All 18 model loads produced 2480×3507 canvases; all 18 clear controls
were zero. Every pose resolved 8/8 hit rows. Each neutral frame returned
520 face samples of 36,000 and each diagnostic pose returned 540. In
separate in-memory C4.1 negative controls, wrong parent MOC and hit file,
duplicate or non-local atlas references, omitted fourth slot and a
nonexistent hit mesh all failed. No original was modified.

The [per-draw backing diagnostic](atlas-backing.md) subsequently traced
two of the faint samples in C1.2 and C4.1 to retained low-alpha atlas
texels from the `tap_head` and `tap_leg` meshes. These counts include
even minimally nonzero alpha; do not compare raw coverage to the JS
test, which also uses different placement. Official alpha parity is open.
This experiment does not run Android's bitmap uploader, GL11 mipmaps,
physics, TextureView, gesture delivery, first-run/Home, or a selected
[authored action and voice](first-original-action.md). Those checks and
official paired parity remain **NOT_RUN** here.

The [authored physics experiment](physics-timeline.md) uses the same replay
to compare sampled frames after a controlled head/body pulse.
