# One-finger Classic companion tracking

**PROVISIONAL L3 / #11 / C1–C9.** The [archived Live2dView](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali)
uses `C` (DOWN) and `A` (MOVE) to set a target in the unprojected view;
`Zw` (UP/CANCEL) sets it back to zero. `setupView`, `aT` and `aU` compose
the [matrix operations](../../archived/decoded/smali/com/mimikko/live2d/framework/f.smali)
using the device width on both axes. The archived Y path is unusual: it
translates by +half-height and scales by **positive** 2/width. This checkpoint
keeps that literal static behavior instead of substituting a model hit
coordinate or a conventional Y-up clip position. Verify both drag directions
in official L1 rather than treating the L3 result as the oracle.

The [target point](../../archived/decoded/smali/com/mimikko/live2d/framework/m.smali)
moves toward the point with elapsed-time acceleration, speed and braking
limits, and per-window position and velocity. The archived
[model update](../../archived/decoded/smali_classes3/def/aud.smali) adds the
smoothed point to head, body and eye parameters after saving the motion/lip
pose, before idle/breath/physics effects. Tracking requests no action row,
session timer, or voice.

Only an admitted one-pointer DOWN/MOVE in the current window supplies a point.
UI publishes its latest finite sample to that window's existing GL loop, with
no separate draw queue. UP, cancellation, disabled touch, lost ownership and
long-press editing clear the sample. A recreated surface starts neutral;
it does not resurrect a finger from an older window. Pager interception still
wins. The passive Workspace observer remains unregistered; pinch and gesture
ownership are unchanged.

Playback proof V2 pins the unprojected view scale and translation in addition
to model placement and the byte/profile/row identity. An image projection
matrix alone cannot establish original input calibration. No provider,
original model or reviewed receipt is registered.

**Evidence:** 28 scoped JVM cases passed with platform signature stubs,
including first elapsed step, literal portrait mapping, damped release,
fresh-window neutrality, invalid samples, stale gesture lease and mutation
of the pinned gaze view. Official API 35 source compile, paired Android
movement and native gesture interception were **NOT_RUN**. The next paired
check needs one qualified readable original set: compare both drag axes and
release-to-center, then repeat with pager capture, touch disabled, editing,
and window recreation; verify an audible original tap without an extra action.
