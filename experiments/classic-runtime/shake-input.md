# Classic foreground tilt, shake and M123 voice

**PROVISIONAL #11 / #33.** The L3 [AccelHelper](../../archived/decoded/smali_classes3/def/auf.smali)
pairs accelerometer samples with a fresh magnetic-field sample. The
[listener](../../archived/decoded/smali_classes3/def/auf%24b.smali)
normalizes axis values by Earth gravity, permutes signs/axes by display
rotation and updates a weighted sum of axis deltas (0.7 prior + 0.3 current).
The rotation matrix it computed does not feed the shake decision.
[Live2dView.update](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
checks strictly above 2.0 under its normal configuration, clears the score
(not the preceding axis sample), and dispatches the named `shake` action.

The [M123 settings builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java)
has a normal-default-on shake-voice row, separate from touch voice.
[ServantManager.Zp](../../archived/decoded/smali_classes3/def/bkx.smali)
passes `key_servant_gravity_notice` as the request's speech preference. It
does not disable the body motion or lip queue. Master mute disables editing
the shake-voice choice without changing its value. The same preference is
checked before starting the media player and when settings change. A canceled
voice is not restarted when the preference is re-enabled or a TextureView is
recreated. The original sensitivity slider is hidden by `cSU` in the archived
ordinary build and the threshold override is separately gated by `afV/cST`;
neither is exposed as an ordinary volume or sensitivity control.

Only an explicit, qualified L3 binding can arm this input. The original
[Home bind service](../../reference/source/com/mimikko/servant/service/ServantBindViewService.java)
resumes the same presenter and Live2D view as the Assistant page. After 200 ms
of uptime from native resume, the first actual visible TextureView update
can install one UI-owned sensor pair tied to
the current presentation/window. Home greeting, charging and connectivity do
not wait on this motion-only deadline. The 199/200 ms Home boundary is
covered by the host return-order probe; Android and paired-reference timing
are **NOT_RUN**. Leaving the page, pausing, losing the native
window or replacing the model drops the registration and all samples. Missing
sensors and registration errors leave the figure usable. Each displayed
update can consume at most one threshold crossing; there is no guessed
shake-specific time debounce. Daytime shakes enter the current catalog and
ordinary time/priority rules; asleep they map to sleep-idle, not awake.
Existing body/lip/voice timestamps and focus/interruption rules still apply.

## A fresh magnetic callback admits the latest acceleration

In L3, the [sensor constructor](../../archived/decoded/smali_classes3/def/auf.smali#L66-L85)
starts with two zero arrays. The [listener](../../archived/decoded/smali_classes3/def/auf%24b.smali#L55-L135)
consumes one magnetic notification at arrival, even when acceleration still
holds that default. A subsequent accelerometer callback updates the cached
axes but does not complete the pair. The next magnetic callback uses those
axes and the current display rotation. After the first real acceleration,
even a magnetic-only repeat with unchanged axes advances score decay.

A new admitted Home or M128 subscription no longer saves its first magnetic
callback for a later accelerometer event. It keeps the last painted roll
during a supported resize until a real acceleration is sampled by a fresh
magnetic callback. A zero placeholder does not replace that held roll.
The 200 ms resume gate, existing sensor registration/refusal handling,
current-window ownership, thresholds and mute rules are unchanged.

The [raw listener host](../../tests/ci/test_classic_shake_cadence.py) runs
the original listener, score and roll methods against the maintained
detector. With a magnetic callback before the first acceleration, the old
code already requested tilt and could trigger a synthetic shake. The
candidate matches the original zero roll/no shake until a new magnetic
callback, including both startup orders and single-sensor repeats. The
staged resize probe checks that the same step preserves prior paint and
that the next real pair takes over. These are host and staged checks;
installed sensors, physical shake thresholds, audio and paired 2.7.6
are **NOT_RUN**.

## Device roll on a qualified window

[AccelHelper.update](../../archived/decoded/smali_classes3/def/auf.smali)
also filters the paired axes each draw. The X returned by `Yx` reaches
[the manager](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali)
and [the model](../../archived/decoded/smali_classes3/def/aud.smali)
as the first argument of `i(FFF)`. The recovered path follows the displayed
X only: cap each step at ±0.04, then blend with the previous output at
`min(0.5, elapsedMs × 0.2 × 60 / 1000)`. The GL owner adds 90 times this
value to `PARAM_ANGLE_Z` with weight 0.5 after breath and before hair
physics. It does not replace motion or gaze, or depend on the shake-voice
setting or score. No new camera transform, sensor or action is inferred.

Unlike a process-global sensor history, each visible L3 subscription has a
fresh filter. The first draw uses the saturated mix; retirement drops its
effect even if listener removal fails. Physical sensor startup latency and
the settings row's placement remain provisional. No default catalog is added.

[ClassicShakeTest](../../app/src/test/java/org/mimikko/launcher/companion/ClassicShakeTest.java)
covers the four display rotations, limits, elapsed-time blending, score
consumption and retirement. The API 35 visual source profile and the Home
playback bridge compiled separately. Host sensor and model doubles exercised
subscription replacement and additive roll order, not a device or paired
comparison. On a qualified device, compare gentle opposite tilts before and
after returning Home, a shake while muted and a window replacement. Check
neutral re-entry, independent motion, hair response and no duplicate action.

### Keep the painted roll through a resize

[Live2dManager.onSurfaceChanged](../../archived/decoded/smali/com/mimikko/live2d/view/a.smali#L1116)
calls the existing view's [setupView](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali#L1335),
which only updates the viewport and transforms. The same view continues to
advance its AccelHelper and use the filtered X for the model's roll.

On a qualified Home or M128 TextureView size change, the replacement scene
uses the draw filter from the predecessor's last successful visible swap. Its
first shown frame keeps that paint. The old sensor registration and shake
score are still retired. While the same native view is being resized, the filter keeps advancing
toward the target used by the last successful draw rather than drifting
toward neutral before the new sensor pair arrives. The original
[AccelHelper’s X filter](../../reference/source/def/AccelHelper.java)
keeps that target across `setupView`. A fresh pair from the replacement
takes over without resetting the painted roll. If the replacement’s
first eligible input check cannot obtain sensors, the filter eases back
to neutral. The old target is draw-only; it cannot seed the shake score
or provide sensor authority. Masked, covered, failed or
unqualified predecessors, a different surface, and a new presentation
confer no continuity. Consecutive native size callbacks can carry that
same proven paint before an intermediate scene draws or publishes its own
window; they still require the exact live activity/presentation and native
texture. The final viewport still has to provide its own unmasked frame.
This does not change admission, sensor registration, role selection, action
scheduling or sound.

The [staged renderer host probe](test_motion_enqueue.py) runs the actual
resize callback, scene and render-loop swap path with synthetic sensors and
a parameter sink. The old first replacement draw was 0.0° after 39.52489°;
the corrected draw preserves 39.52489°. An executable comparison against the original `AccelHelper.k` and `update`
checks the roll trajectory across a gap of more than 300 ms without another paired sample,
then through fresh opposite input. The controls also verify neutral recovery
on refused input and reject failed, retired and covered paint.
It also reproduces the two 0.0° coalescing cases (before a swap and before
its UI receipt) and verifies 39.52489° in each and across repeated native
sizes. Cover, failure, retirement, ordinary open or a newer neutral swap
cannot revive previously displayed roll.
The affected Android visual-source compile uses the public API 35 signatures.
Installed callback timing, sensor readings, displayed pixels and paired
official 2.7.6 remain **NOT_RUN**.

## Blank-space Workspace gate before enabling a real catalog

The [optional Home registration](../../docs/research/classic-playback.md#workspace-input)
makes a managed TextureView yield direct touch and accepts a passive observer
only for a separately qualified window. Its WorkspaceInput.observe and cancel
callbacks belong to that selection, attachment and window, not just the
Home container. There is no Launcher registration on this donor alone.
The combined adapter must observe only the
actual unoccupied Companion-cell stream in the bound underlay's local
coordinates; it must not consume, intercept, or suppress launcher menus or
notes. It passes an eligible DOWN and MOVEs, and either uncancelled
post-dispatch UP or terminal CANCEL. Cancel on icon/widget ownership
(including a foreign DOWN after UP), paging, Overview, drawer, pointer changes,
native long press, detachment or exact model-window loss. Passive B does not
schedule its own long press, and never runs a second simultaneous listener.
Raw terminal events must match the current stroke or pending tap by DOWN
time; a genuine launcher owner revoke uses the explicit, unconditional
`WorkspaceInput.cancel()` callback. An ignored stale cancel or pointer
change must not erase the later stroke or delayed confirmation. On that target, compare blank tap, blank menu hold, horizontal
page switch, app/icon open, drag and accessibility focus; then repeat
with a moving model hit appearing at an initially blank origin, including a
canceled stream and one real flick. Require unchanged launcher effects and
no phantom companion sound or motion. C owns the separate launcher connector. Its
[dormant owner API at 2c1ad720](https://github.com/Mustayot/Mimikko/blob/2c1ad7208925591e6d0fcd3544df36809521b909/app/src/main/java/com/android/launcher3/WorkspaceCompanionTouch.java)
proves a mounted Home underlay, not a qualified, actually displayed original
renderer. An integrated adapter must additionally capture the exact B renderer
attachment, readiness snapshot and current published window, and recheck that
identity and ordinary focus/display/touch/workspace gates before each
observation. A wardrobe trial is not this owner. Keep the default unregistered;
enable passive input only after the matching launcher registration succeeds.
On loss, cancel and remove that exact observer; do not fall back to direct
capture while a qualified gesture is being handed off.

Preserve the distinction between raw epoch-addressed terminal events and hard
owner revocation across both layers: if Workspace receives an older raw
CANCEL or multi-pointer event, it must not turn it into a hard cancel of a
newer stroke or queued confirmation. Actual pager capture, hidden/removed
owner, native long press and focus transitions still revoke without relying
on a synthetic event's DOWN time. Test both cases in the combined owner path
before any paired device claim. No fake DOWN hit is added.

See the [readable variant checklist](README.md#what-unlocks-one-real-variant).
Focused host checks passed for magnetic pairing, strict score threshold,
rotation, invalid samples, independent mute/touch/shake policies, expired
voice and nighttime routing. The companion and synthetic fixture sources
compiled against API 35 and AAPT2 compiled the localized row and layout.
Actual sensors, Android settings and first-party character playback, paired L1
behavior and device input ownership are **NOT_RUN**.
