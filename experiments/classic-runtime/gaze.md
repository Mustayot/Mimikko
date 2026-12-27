# One-finger Classic companion tracking

**PROVISIONAL L3 / #11 / C1–C9.** The [archived Live2dView](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali)
uses `C` (DOWN) and `A` (MOVE) to set a target in the unprojected view;
`Zw` (UP/CANCEL) sets it back to zero. `setupView`, `aT` and `aU` compose
the [matrix operations](../../archived/decoded/smali/com/mimikko/live2d/framework/f.smali)
using the device width on both axes. Before that transform,
[TouchManager.z and A](../../archived/decoded/smali_classes3/def/aul.smali)
store the local point as `(x, -y)`. The positive half-height translation and
positive scale therefore give `(height - 2*y) / width` before removing view
translation and scale. For example, local (30, 30) on a 100 × 100 identity
view targets (−0.4, 0.4), not (−0.4, 1.6). Only the gaze copy changes sign.
Tap, hold and flick still use Android coordinates in the displayed frame.

The [target point](../../archived/decoded/smali/com/mimikko/live2d/framework/m.smali)
moves toward the point with elapsed-time acceleration, speed and braking
limits, and per-window position and velocity. The archived
[model update](../../archived/decoded/smali_classes3/def/aud.smali) adds the
smoothed point to head, body and eye parameters after saving the motion/lip
pose, before idle/breath/physics effects. Tracking requests no action row,
session timer, or voice.

Only an admitted one-pointer DOWN/MOVE in the current window supplies a point.
UI publishes its latest finite sample to that window's existing GL loop, with
no separate draw queue. UP, cancellation, a change to Touch, lost ownership
and long-press editing clear the sample. In a prepared L3 Home, a new stroke
with [reactions off](m123-display.md#touch-reactions) still drives gaze. A
native replacement cannot resurrect a finger from an older window. Pager
interception still wins. The integrated Home requires the passive Workspace observer; the
standalone surface test is not evidence of that registration.
[Pair handoff](m123-display.md#home-position) retains the last signed
target until the first admitted two-finger MOVE.

## Keep the displayed look through a same-view native replacement

**PROVISIONAL L3 / #11.** [Live2dView.setLive2DManager](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
creates one target-point integrator on the view.
[Live2dRenderer.onSurfaceChanged](../../reference/source/com/mimikko/live2d/view/b.java)
and [Live2dManager.onSurfaceChanged](../../reference/source/com/mimikko/live2d/view/a.java)
change the viewport transform without replacing that object. The L3
surface-created callback also does not create a new target point; this
does not establish that the original recovered every EGL error.

The maintained TextureView rebuilds its model on a valid native resize
or supported EGL recovery. It now carries the last successfully swapped,
unmasked gaze position and velocity into the same presentation's new
model rather than snapping the head and eyes to neutral. The old target,
pointer, hit area, touch permission and wall time are not restored. The
new texture's first frame starts from that last pose, then the gaze
settles toward center unless a fresh input arrives. This time boundary is
a local recovery adaptation. Failure during draw, a masked trial or a
retired window cannot seed the new pose. Pause or a new presentation
starts neutral. Model/appearance selection, body/lip/audio clocks and
new-window input admission remain separate.

[The staged native control](test_motion_enqueue.py) observed normalized
look `(0.5990721, 0.7987626)` snap to `(0, 0)` on the old resize. The
new same-presentation frame retains both coordinates exactly, then matches
the running center-return solver. Controls include a changed viewport,
failed and replaced draws, a masked frame and a fresh presentation.
[The actual EGL lifecycle probe](../../tests/ci/test_classic_context_return.py)
checks same-owner recovery and verifies that pause and reentrant
replacement cannot carry that state into another presentation. These
are host paths, not installed original media or compositor evidence.

Playback proof V2 pins the unprojected view scale and translation in addition
to model placement and the byte/profile/row identity. An image projection
matrix alone cannot establish original input calibration. No provider,
original model or reviewed receipt is registered.

**Host evidence:** Run `ClassicGestureTest` and `ClassicGazeTest` for the
screen-to-view mapping, positive tap coordinates, velocity and release.
A host probe with synthetic events exercised the surface through
`Scene.draw` and `ClassicGles.look`, stopping before a GL draw. It reproduced
the identity example above and a restored 120 × 210 view (scale 1.25,
offset 0.25, −0.5): (90, 165) targeted (0.2, −0.4). Revocation, resize and
a stale MOVE did not transfer the target to the next window.

Android rendering and paired official 2.7.6 comparison are **NOT_RUN**.
Compare both drag axes and release-to-center, then repeat with pager
capture, touch disabled, editing and window recreation. Check the original
tap response without an extra action.
