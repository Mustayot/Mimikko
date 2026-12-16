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

Only an explicit, qualified L3 binding can arm this input. After an actual
visible TextureView update, Home installs one UI-owned sensor pair tied to
the current presentation/window. Leaving the page, pausing, losing the native
window or replacing the model drops the registration and all samples. Missing
sensors and registration errors leave the figure usable. Each displayed
update can consume at most one threshold crossing; there is no guessed
shake-specific time debounce. Daytime shakes enter the current catalog and
ordinary time/priority rules; asleep they map to sleep-idle, not awake.
Existing body/lip/voice timestamps and focus/interruption rules still apply.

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

## Blank-space Workspace gate before enabling a real catalog

The full-size qualified TextureView still has to observe a blank DOWN today
to allow a hit area to animate into the original flick origin. This still
needs an ownership check on a paired disposable device; there is no current
qualified binding and no change to Workspace/CellLayout or #171.

The B-side opt-in `setClassicWorkspaceTouchObserved(true)` makes direct
TextureView touch handling yield. A launcher-owned adapter can then send
`observeClassicWorkspaceTouch(homeLocal)` events and revoke them with
`cancelClassicWorkspaceTouch()`. No B code registers that adapter, and there
is no effect without qualified content. The connector must observe only the
actual unoccupied Companion-cell stream in the bound underlay's local
coordinates; it must not consume, intercept, or suppress launcher menus or
notes. It passes an eligible DOWN and MOVEs, and either uncancelled
post-dispatch UP or terminal CANCEL. Cancel on icon/widget ownership
(including a foreign DOWN after UP), paging, Overview, drawer, pointer changes,
native long press, detachment or exact model-window loss. Passive B does not
schedule its own long press, and never runs a second simultaneous listener.
Raw terminal events must match the current stroke or pending tap by DOWN
time; a genuine launcher owner revoke uses the explicit, unconditional
`cancelClassicWorkspaceTouch()` callback. An ignored stale cancel or pointer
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
