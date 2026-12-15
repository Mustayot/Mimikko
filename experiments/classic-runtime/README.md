# Classic runtime recovery

Question: can the L3 2.0.06 Java/GLES1 runtime used by the launcher, not an unrelated
Cubism core, compile and issue draw commands without the rest of the APK? See
[#32](https://github.com/Mustayot/Mimikko/issues/32) and
[character qualification](../../docs/research/character-qualification.md).

## Reproduce

From the repository root in a disposable local workspace, with Python 3, JDK 17+
and the Android API 35 compile jar:

```sh
set -eu
out=$(mktemp -d)
sdk="$ANDROID_HOME/platforms/android-35/android.jar"
python3 experiments/classic-runtime/stage.py . "$out/src"
mkdir "$out/classes"
find "$out/src" -name '*.java' > "$out/sources"
javac -proc:none -source 8 -target 8 -encoding UTF-8 -cp "$sdk" -d "$out/classes" \
    @"$out/sources" experiments/classic-runtime/RuntimeSmoke.java
timeout 10 java -cp "$out/classes:$sdk" RuntimeSmoke
```

Keep the output local. Never add generated classes, staged reference copies or
character media to Git. The script refuses an existing destination or a different
reference source fingerprint. The two directory-lifecycle controls run with
`python3 -B -m unittest discover -s experiments/classic-runtime -p test_stage.py -v`.
No extraction, network access, or device needed.

## Result and limits

[verified, host only] Starting at `0f89c96a`, the transitive descriptor walk from
`def/btw`, MTN motion, queue, blink and hair covers 69 class descriptors and 50
top-level source files. No Android native library or operator component is in this
closure. Javac 21 targeting Java 8 with the API 35 jar succeeded after repair.
The test rejects a truncated input, loads a synthetic in-memory triangular mesh,
samples two body channels and an independent lip queue on three frames, checks
completion and records three indexed draws and texture release via a **GL10 proxy**.
That Java-only test does not by itself establish pixel output or Android playback.

## Offscreen pixel check

On Linux with Mesa and an EGL surfaceless display, replay the synthetic GL10
calls (including positions, UVs, culling, texture binding and index data) in
a 64 × 64 RGBA pbuffer. The script supplies a one-pixel solid test texture,
sets the viewport and projection, and checks color, alpha and coverage after
each draw. The default asks for GLES1. The second command tests a different
profile and will not silently substitute desktop GL for an unavailable GLES1
context.

```sh
python3 experiments/classic-runtime/gles_smoke.py "$out/classes" "$sdk"
python3 experiments/classic-runtime/gles_smoke.py "$out/classes" "$sdk" --desktop-compat
```

[verified, host software GL] This host reported EGL_BAD_ALLOC (0x3003) on
GLES1 context creation. The explicit OpenGL 4.5 compatibility run used
Mesa llvmpipe. The X curve moved the synthetic mesh edge through 60.8, 57.6
and 54.4 units. Pixel readback showed 1,830, 1,653 and 1,485 opaque pixels,
respectively, with the opposite corner transparent throughout. This exercises
the actual rasterizer using the captured calls, **not** a direct Android GLES1
session, original assets, Ogg decoding or device parity.

The experiment repairs the missing packed switches in `def/buu.rf`, the missing
end of draw walks in `jp/live2d/b`, the pivot walk in `def/bvb`, integer
interpolation, GLES blend modes, checked stream failures and decompiler constant
aliases. The broken MTN parser is replaced for this experiment with a bounded
line/curve implementation; queue removal and skipped alternate parameters are
repaired. This is not proof of every grammar, deformation, fade, physics or draw
case. Unsupported records and malformed data must not qualify a model.

[blocked, #41/#11] No complete readable original pair is present as loose files.
The L3 ZIP directory identifies a C1.1 lead, **not** an L1 default. Under
`skins/806f15b8-3783-4093-9fa4-20854e507a2b/` a readable matching
`<skin>.moc`, `<skin>.physics.json`, `<skin>.hitarea.json` and color
`0d941b2d-848e-4459-b572-e4a040768d2b/<color>.model.json` are needed.
Its textures directory lists PNG stems `6f07aa36-f6d6-4e9a-baf4-a1d7f94cc14b`,
`9ea17afd-bfc4-48fd-98e4-06babcf48c84`, `ab63aff6-3011-4959-bbfe-60600891dbac`;
directory order is not binding order. Also missing as readable matched inputs:
`meta.json`, `action_categories.json`, `actions.json` joining idle and tap to
`motions/*.mimikko.mtn`, `sounds/*.mimikko.ogg` and the corresponding
`lipsync/*.mimikko.mtn`. No inner payload was opened. Do not substitute the
probe for a real selection or count it as a reference replay.

Disposition: keep the repaired source local to experiments until the model,
textures and actions can be validated together. Original Android draw, sound,
return from another app, cold start and paired 2.7.6 replay are **NOT_RUN**.

## Historical Java geometry result

The [nine-outfit Java check](java-geometry.md) exercises the same staged
core on actual historical MOCs, all 29 atlas slots and model-space hits.
It runs on desktop compatibility GL only, not the Android playback path.

## What unlocks one real variant

See the [first-frame handoff](first-original-frame.md) for the precise
readable input, minimal comparison, and distinction from product readiness.

The next usable input is an **ordinary, unpacked, already readable export** with
a variant-level manifest for one matched release/character/skin/color. No
protected archive contents, unpublished source from another workspace or
guessed joins are part of this input. The C1.1 identifiers above are a lead
only. Qualify the set in an authorized disposable environment outside Git. The dormant
product provider would consume it only through the app-private, bounded handoff
documented in [wardrobe](wardrobe.md#explicit-original-export-handoff):

| Part | Required readable input |
| --- | --- |
| Identity and profile | A manifest tying release, servant ID, skin ID, color ID, language, level and salutation to this exact set. L1 provenance is required for an official 2.7.6 claim. |
| Geometry and rendering | Parent skin `.moc` (compatible Cubism 2), matching physics and hit-area JSON, or the same-release [fixed original geometry defaults](first-original-frame.md) only for bindings omitted by the descriptor; color-local `.model.json` whose `model`, `physics` and `hit_areas` reference that parent and whose `textures` array names every readable atlas in slot order. Preserve atlas dimensions and alpha. |
| View and hits | The eligible variant's original view × model placement and separate unprojected view scale/translation for [gaze](gaze.md), zoom/placement defaults and an expected idle frame and hit/miss from the same release, not values inferred from a patched preview. |
| Idle and one voiced tap | `meta.json`, `action_categories.json` and `actions.json`, with matching IDs/priority, profile, duration and fade values and real hit-to-tap mapping. Resolve idle and tap `motionPath` to readable `motions/*.mimikko.mtn`; tap `soundPath` to readable `sounds/<name>.mimikko.ogg` and its matching `lipsync/<name>.mimikko.mtn`. Record any intentional optional absence separately. |
| Independent proof | Reconcile exact file digests and paths outside Git; parse both settings and tracks; load/draw through the same EGL adapter and hear the selected tap; check body and lips, return to idle, return from another app, and cold reopen at the same persisted selection. |

A synthetic Android fixture is separately documented in
[device-smoke](device-smoke/README.md). It is not an eligible input to this
table and cannot set readiness.

## Optional Android bridge

The integration profile may apply [classic-runtime.gradle](../../app/classic-runtime.gradle)
**after** selecting the separate `build/private-classic-runtime` output, only
with `-PlocalClassic=true -PlocalClassicRuntime=true` on the guarded offline
debug build. Neither flag by itself authorizes this bridge. Python 3 and a full
reference checkout are required; no runtime payload is downloaded. Only the
freshly staged source closure and the authored Android adapter join debug. The
host test, generated sample and archived character files are not app inputs.

[verified, source compile] `ClassicGles` compiled against the repaired closure,
API 35 and the companion source set. The adapter maps L3 `def/aud` update order
and idle parameters, `def/aui` texture slots, framework `e` hit records and
`j` hair dynamics, and the `Live2dView.setupView` aspect ratio into one model
per EGL window. The caller supplies the **qualified** view × model transform
and time bands, not a guessed layout. Home consumes `PreparedSurface` through
the existing underlay and media owner. GL commands, publications, window
failure callbacks and release remain associated with their original presentation.
87 host companion tests passed with the API 35 jar and Launcher3/service/resource
stand-ins. These cover validity after the first successful swap; a failed window
between graphics and deferred Home delivery; first-draw body/lip restore against
the original elapsed timestamps; and stale gestures, speech, and timers on loss
and pause. Same-presentation window recreation can re-seek an admitted,
unexpired voice after a swap if policy still permits it. This is provisional,
not evidence of 2.7.6 behavior. A real Home pause cancels rather than restarts
the old order.

[verified, debug build only] The integration checkout at `6798441c` used
`03ac3908` to build the opt-in profile offline both from an empty output and
on repeat. The repeat staged all 50 Java files in a new `src`, and the
signature-valid APK had the same SHA-256 on both runs. The recovered classes
appeared only in the opt-in runtime APK; no original character media or native
library was added. These checks do not exercise the rendering lifecycle on Android.

[blocked] No qualified original pack or known L1 transform exists in this
checkout. Consequently `ClassicRuntime.load` intentionally publishes no binding
even in this profile. The [wardrobe handoff](wardrobe.md#explicit-original-export-handoff)
connects immutable, scoped files to `ClassicExport.catalog` and
`ClassicGles.exportBackend` only with a pinned independent replay receipt for
the exact digests, transform, profile and selected original rows. This handoff
does **not** award qualification itself. No automatic file discovery, external model
selection or synthetic ready state. Android execution, image capture, audio-focus
playback and actual pixel/hit alignment require separate checks.
