# M123 companion display and touch

**PROVISIONAL L3 / #11 / M123.** The [original settings builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java)
puts Show and Touch in category 2, **Other settings**, after the voice
section. Its mute check only disables category 1 rows. The source string
IDs resolve through [public.xml](../../archived/decoded/res/values/public.xml)
to the archived [Chinese strings](../../archived/decoded/res/values/strings.xml):
voice section `0x7f120551/a_6` 助手语音提醒, other settings
`0x7f12054e/a_3` 助手其他设置, Show `0x7f120549/a9y` 是否展示角色,
and Touch `0x7f120553/a_8` 触碰开关. The three existing candidates match
the Chinese source. The new `classic_companion_voice_section` label matches
the archived Chinese voice heading; its English wording is a translation,
not a recovered official English label. The candidate already
has both display switches in Home's companion controls. The same private
preference keys now drive both those controls and an optional M123 dialog
owner, without requiring Home to own the currently focused window.

Turning Show off cancels Home's preparation and any uncommitted wardrobe
trial, retires visible playback and hides the underlay. It does not erase
the last valid appearance or change touch/voice preferences. Turning it on
uses normal Home eligibility, settled presentation and readiness; it cannot
enable missing original content. Touch off blocks new taps or flicks
without changing master or touch-voice settings.
Leaving a dialog or rebinding Home does not read from stale view state or
replay a previously canceled gesture. Changes from a detached dialog are
ignored. No new service, permission, event authority or replacement content.

## Editing the desktop

**PROVISIONAL #11, P2/P3 → C1–C9.** In L3,
[MimikkoLauncher](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.java#L635)
sends the hide event on [Overview](../../reference/source/com/android/launcher3/Launcher.java#L2138)
and [spring-loaded drag](../../reference/source/com/android/launcher3/Launcher.java#L2210).
A changed return to Workspace sends show outside the quick-menu exception.
[ServantViewProxy](../../reference/source/def/ServantViewProxy.java) moves
the layer down by the [real display height](../../reference/source/def/ScreenInfoUtil.java)
and hides it at the end. Its [300 ms translation](../../archived/decoded/smali/def/azi.smali#L238)
runs in either direction when animated. [Hide cancels a pending show](../../archived/decoded/smali/def/azi.smali#L427);
the [500 ms show delay](../../archived/decoded/smali/def/azi.smali#L564)
applies even without animation.

Home observes the first pre-draw in each Workspace state, not the legacy
event bus. A running Workspace transition selects motion. Only a previously
active, accepted L3 character takes this path. Departure freezes the last
texture and stops input, GL work and voice immediately, rather than pausing
after the slide. The travel distance uses the larger of the layer and root
window heights, not a physical screen outside the current window. Return
waits for both 500 ms and the settled companion page. While returning the
model can draw, but a translated layer cannot accept input or activities.
Leaving again cancels the return. Page scrolling alone never requests this
transition. Focus loss, hiding the character or replacing the owner cancels
the current motion. This does not change the ordinary figure or provide
an original package.

Run `python3 -B experiments/classic-runtime/foreground-events/travel-host.py`
and `python3 -B experiments/classic-runtime/startup-host/cold_start.py`.
The first drives the real Home pre-draw and attachment methods against
synthetic Workspace, view, animator, clock and playback boundaries. The
second checks the non-edit startup path. Android and paired L1 are NOT_RUN.
Compare exit and return frames, partial reversals, a drop onto another
page, reduced motion, focus interruptions, insets and the first reactive
frame on the device. The legacy quick-menu exception is not modeled.

## Touch reactions

**PROVISIONAL L3, M123 → P2.** The description of Touch (a_9, 0x7f120554)
refers to responses to touch. [ServantManager](../../reference/source/def/ServantManager.java#L242)
reads cNQ for reactions and cNR for position lock. The [hit handler](../../reference/source/com/mimikko/live2d/view/a.java#L247)
checks the former for both taps and flicks. [Live2dView](../../reference/source/com/mimikko/live2d/view/Live2dView.java#L109)
uses the resumed view for gaze and checks only the lock for two-pointer
adjustment. The [original event branches](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali#L1025)
show the same split. These are L3 inputs, not an official observation.

In a prepared L3 Home, a new stroke with reactions off can still move
the eyes and head. Two fingers can still move and scale the view unless
locked. That stroke cannot arm a hold, tap or flick, so it requests no
action, lip track or voice. Changing Touch either way retires the existing
stroke and any pending tap. Native pager or child takeover cancels a drag
without saving it. The live window and blank-cell requirements still apply.
Non-L3 input and the test figure keep their previous behavior.

Run `python3 -B experiments/classic-runtime/foreground-events/workspace-host.py`
and `ClassicGestureTest`. Host doubles also exercised the combined Workspace
and Home owners: switching during a gesture, one accepted position save,
rollback on pager takeover, lock and stale-window rejection. Android and
paired L1 are NOT_RUN. On target compare gaze, tap and flick reactions,
long press and persisted placement with Touch and Lock in all four states.

## P9 and wardrobe integration boundary

The current [P9 My Assistant route](../../app/src/main/java/org/mimikko/launcher/assistant/MyAssistantRoute.java)
mounts only its existing voice rows. When C owns the downstream M123 mount,
use the localized `classic_companion_voice_section` heading before the
existing voice controls, then add the separate **Other settings** group with the existing
`companion_show_character` and `companion_touch_character` labels. Bind
`new CompanionDisplayControls(CompanionVoiceControls.preferences(context),
showView, touchView, currentDialogOwner)`. Attach only after that dialog
shows; detach before dismissal, detach of Service, or route disposal.
Keep the previous voice binder and existing Back transition. Do not make
Show or Touch subordinate to mute and do not put this group in the
launcher-skin or fixture entry. The launcher-owned route is not modified here.

Wardrobe is a distinct My Assistant apparel entry, not **Other settings** or
P9's launcher-skin tile. Keep it dormant until an explicit P9 owner handoff
and a [qualified readable pair](README.md#what-unlocks-one-real-variant) with
the independent digest/profile/placement/gaze/idle/tap/Ogg proof V2. Never
pass a nested M123 dialog button to `HomeCompanion.openClassicWardrobeFromSettings`:
it has a different Window token. Dismiss the settings/menu through their
own lifecycle, recheck that the owning Service page is attached, resumed
and focused, and pass its same-window entry. Cancel must not reopen an
old dialog or force a different Home/Service page. Real renderer qualification,
operator input, Workspace observation and paired playback remain gated.
See [Home position](#home-position) for the separate placement controls.

## Evidence

`sh experiments/classic-runtime/display-controls-host.sh` ran six focused
host cases against the actual binder and signature stubs: default-on without
writes, changes applied from an exact current M123 owner under mute, duplicate
callback rejection, retired-dialog rejection, detached/Home-reopen behavior,
and independent touch re-enable. Official API 35 compilation, Android
presentation/focus, the downstream P9 route, and official L1 replay are
**NOT_RUN** for this change. No original model, device, provider, APK or CI
was used.

The reproducible host probe also launches three separate JVMs: toggle both
choices while muted, leave the dialog and check the Home owner; cold-read
both choices in a new process and enable only Touch; then cold-read again
and check Show remains off and mute remains unchanged. The persisted file
is a disposable host test adapter, **not** Android SharedPreferences or a
native device restart. P9 layout and actual Back/reopen remain the downstream
C donor's Android acceptance scenarios.

## Home position

**PROVISIONAL #11/M123, L3 static.** My Assistant → Assistant settings →
Lock position blocks two-finger adjustment, not single-finger reactions.
Reset assistant position works even while locked; both settings remain
available when muted. The [builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L83)
and archived string keys a_0 and a_4 give the order and Chinese labels.
The [donor reset](../../reference/source/def/ServantManager.java) reads the
role's `meta.json` view through [ServantUtils.ka](../../reference/source/com/mimikko/servant/utils/g.java#L289)
and saves that view through `Zq` into this client's own type slot. A missing
matrix uses the donor's shared fallback. That is not necessarily the same
view as the candidate's admitted starting viewport.

The ordinary Home Settings action records the reset in the existing role's
placement flag. Unset keeps the admitted starting viewport; an explicit
false (including an earlier user reset) uses the verified pack's supported
reset matrix. This also works when the view returns after Settings or a
cold reopen. The preference stores no matrix or readiness. A later drag
takes precedence until another reset; an identical reset does not write again. Stock/unowned or unsupported placement still
uses its previous fallback, and M128's separate placement, other roles,
lock, mute and the existing Settings acknowledgment are unchanged.

The [host journey](display-controls-host.sh) uses distinct synthetic
initial and authored matrices and drives the actual Settings reset,
Home placement and private preference peer. It reproduces the old
1.5/−0.75 starting view after reset and verifies the restored 1.25/−0.34
view across focus retirement and a separate JVM. It also tests another
role, the type-1 view, lock/mute, stale Settings, a newer placement, an
unsupported matrix and repeated Reset. Installed Android pixels, actual
role assets and the paired official 2.7.6 comparison are **NOT_RUN**.

[Live2dView](../../reference/source/com/mimikko/live2d/view/Live2dView.java#L90)
ignores POINTER_DOWN, changes view during unlocked two-pointer MOVE and
saves on POINTER_UP. The first MOVE seeds [TouchManager](../../reference/source/def/TouchManager.java#L64).
Later moves use the separation ratio to the power 0.75 and the smaller
same-direction travel on each axis, inverted vertically. Scale about the
origin, translate by 2/width units per pixel and constrain the ±8 rectangle.
The [Smali branches](../../archived/decoded/smali/com/mimikko/live2d/framework/n.smali)
in j(FFF) preserve the 0.6 and 2.2 bounds lost in decompiled Java.

[ClassicPositionInput](../../app/src/main/java/org/mimikko/launcher/companion/ClassicPositionInput.java)
stages the current uniform view in memory. A matching pair release under
the same live owner saves one private Home setting. Losing ownership,
unexpected pointer changes, lock or cancellation restore the last saved view.
On modern Android this includes a POINTER_UP marked FLAG_CANCELED (for
example, palm rejection), even without a separate ACTION_CANCEL. This
modern input correction is not an assertion about the archived build.

[Live2dView.h](../../reference/source/com/mimikko/live2d/view/Live2dView.java#L276)
sets the look target after changing the view. Preserve the previous look
on an admitted second DOWN, then send the pair midpoint with inverted Y
through the adjusted view on each MOVE. A normal first lift saves without
centering; final UP or lost ownership clears the target. No new tap, hold
or flick is armed. A one-finger MOVE by the surviving pointer follows
that finger again. As in [TouchManager.A and h](../../reference/source/def/TouchManager.java#L57),
this resets the previous separation. A new second finger may then join the
same stream: keep the look point, seed the next distance on MOVE and
adjust from the saved view. A pair that rejoins before that single-finger
MOVE instead [retains the previous pair's samples](#replacing-one-finger-during-a-pinch). A cancelled second adjustment returns to
the first saved pose.

The [managed Workspace observer](../../app/src/main/java/com/android/launcher3/WorkspaceCompanionTouch.java)
now supplies the same placement path without changing native dispatch.
A pair can start or regrip only when the same settled Companion cell handles
the event and both points map to unoccupied native cells. Pointer IDs and
timestamps must match the native receipt; only the actual surviving finger
may continue after a lift. A child or pager capture, covered page, lock,
cancellation or replacement retires the stream without saving a new preview.
Geometry previews and the stock configuration still do not gain placement.
The path does not require the inactive separate Companion topology, and
never installs a role, turns on a runtime or admits a new asset.

An accepted pair retires the pending long press of that exact blank native
cell after the role has actually taken the first two-finger sample. This
avoids opening Overview when the first finger stays still and the second
moves. It neither cancels icon/widget timers nor revokes a one-finger hold
or a denied, covered, locked or unavailable pair. No interception or
dispatch return value changes.

### Keep a moving Home role on its current page

**PROVISIONAL P1 / #11.** The original
[Live2dView.h and Zw](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali#L424)
send starts and stops of paired movement through
[ServantManager.Zr/Zs](../../archived/decoded/smali_classes3/def/bkx.smali#L488).
The [bind service](../../archived/decoded/smali/com/mimikko/servant/service/ServantBindViewService.smali#L49)
and [ServantViewProxy callback](../../archived/decoded/smali_classes3/def/azi%243.smali#L38)
route that exact overlay lock to
[MimikkoWorkspace.onInterceptTouchEvent](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.smali#L1900).
It starts on the first accepted paired MOVE, not on pointer down; the
first lift saves the view but the final release clears the lock.

The maintained native pager now declines to start horizontal paging only
during MOVE on that exact already-moving, still-qualified blank-cell
stream. The pager can still win before the first accepted MOVE. The surviving
finger stays on the role until final release; the native pager still gets
its own pointer-up and cancellation bookkeeping. Pager/parent takeover,
settings or focus loss, invalid pointers, an occupied regrip, and owner
replacement do not grant or transfer the lock. Ordinary one-finger paging,
the existing long-press handling and the dedicated M128 placement stay
unchanged.

The [native source probe](../../tests/analysis/run-companion-workspace-touch-probe.py)
executes the pinned Workspace and PagedView direction/slop branches, actual
touch observer and actual placement with Android dispatch peers. The same
pair used to start paging and leave scale at 1; it now stays on the role,
reaches scale 1.0383929 and translates 0.5 in view units, then saves once
on lift. The native first chance, ordinary paging after release and
interruption paths are controlled separately. This tests source behavior
with synthetic positions, not installed Android input, visible model pixels
or paired official 2.7.6.

[ClassicGles](android/org/mimikko/launcher/companion/ClassicGles.java)
replaces only the view term before projection; hits use that frame's matrix,
and gaze uses the same adjustment. This path still requires an accepted
L3-enabled local export. The [native dispatch host probe](../../tests/analysis/run-companion-workspace-touch-probe.py)
runs the pinned Launcher3 dispatch/settled screening, registration and
observer against host peers, including occupied/foreign targets, RTL,
stale or canceled inputs, regrip, native declines and page/panel loss.
It does not simulate the Android touch dispatcher or qualify an export.

Run ClassicPositionTest, ClassicFrameTest and ClassicGestureTest in the
app unit tests and python3 -B tests/ci/test_my_assistant_entry.py for the
settings owner. Run sh experiments/classic-runtime/display-controls-host.sh
for synthetic two-finger movement, gaze, lift flags, repeated adjustments
and cold store readback.
Check the source closure with android-visual/compile.sh.
These do not exercise Android. On a matched install compare pinch bounds,
opposite and common motion, canceled drags, pager and overview contention,
cold reopen, lock during drag, reset under lock and after an outfit change.
Check gaze and taps at the new position and confirm the old target misses.
Device input, first-frame alignment, native persistence and the official
2.7.6 comparison are NOT_RUN.

## Replacing one finger during a pinch

**Provisional #11/#33, qualified Home and foreground role placement.**
The [original view](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
does not send a pointer lift or a new pointer down to its
[TouchManager](../../reference/source/def/TouchManager.java). The next two-finger
MOVE therefore compares with the preceding pair's positions and separation. By
contrast, an intervening single-finger MOVE resets the distance: the first MOVE
of the new pair then establishes a fresh baseline without changing placement.

Previously the immediate regrip canceled the entire candidate stroke. The
current input owner retains the pair history only for the same live window,
surviving finger and uninterrupted gesture. A final UP, cancellation, changed
lock or retired window still discards it. The display-controls host runner
compares the first new MOVE with the original TouchManager across both lifted
fingers, both new-pointer slots, unchanged and reordered MOVE slots, and
with/without the single-finger MOVE. It sends the same MOVE slots to both
implementations and also checks ordinary placement without a regrip.
Pointer IDs validate ownership, but only the current event's indexed slots
enter the original placement math. This is a source/host input comparison,
not Android touch or official 2.7.6 pixel, audio or original-role playback evidence.


## M128 locked placement still permits the surviving finger's reaction

**PROVISIONAL #11, direct Assistant only.** The original
[Live2dView dispatch](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
checks position lock for a two-finger placement MOVE, not for a later
solo MOVE. The [original input state](../../reference/source/def/TouchManager.java)
keeps the first DOWN and tests the first strict crossing beyond 100
physical pixels. A locked placement does not turn off the companion's
look target or ordinary touch responses.

A qualified, directly owned M128 page now keeps a valid locked pair for
tracking only. The pair neither moves the viewport nor writes its
placement. After a valid lift, the exact surviving finger can resume
gaze and test the original one-shot flick. No pair motion, lift or
completed multi-finger gesture can submit a tap or hold. A lock change,
canceled pointer, stale stream or lost renderer window retires the
continuation. The existing touch-reaction switch still gates hits; Home's
native pair arbitration and unlocked placement saves are unchanged.

The [direct-input host test](../../tests/ci/test_classic_foreground_input.py)
checks the literal donor distance and candidate dispatch. On the prior
code a locked pair swallowed the admitted post-lift flick. The corrected
path covers either surviving pointer, the 100/101-pixel boundary, no
placement writes, touch-off gaze, lock changes, palm cancellation and
window loss. Installed pointer delivery, model motion/audio, and paired
official 2.7.6 remain **NOT_RUN**.

## Reframe the dedicated role on the first paired MOVE

**PROVISIONAL #11/#33, M128.** [Live2dView.h](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
submits the first two-finger MOVE to the [original view matrix](../../reference/source/com/mimikko/live2d/framework/n.java)
even when the [touch manager](../../reference/source/def/TouchManager.java)
reports a neutral scale of 1 and no pan. The view checks its current width-normalized
edges on that sample; the two-to-one lift saves the result.

A position that fitted a wider viewport could remain visibly beyond the current
edge until a second MOVE. A short pinch followed by lift could leave the old
placement untouched. On the qualified M128 surface, the first eligible paired MOVE
now previews the same corrected position and gaze, without moving on pointer-down.
Only the existing owned lift commits it; cancel restores the prior saved position.
The donor checks the lower vertical edge first and the upper one last when the
narrow viewport cannot fit both; the maintained save range remains bounded.
Ordinary Home and the direct position lock and input policy are unchanged.

The [host placement probe](display-controls-host.sh) executes the actual donor
TouchManager and view-matrix methods beside the maintained placement route. A
100×240 portrait sample previously retained Y=3.2 where the donor moved it to
2.4; the negative edge, interior no-op, very tall overlap, canceled preview,
committed lift and reopening are covered. Installed Android input, displayed
pixels, original assets and paired official 2.7.6 remain **NOT_RUN**.

## A short Home pinch after the viewport changes

The [Home bind service](../../reference/source/com/mimikko/servant/service/ServantBindViewService.java)
returns its [presenter's actual Live2dView](../../archived/decoded/smali_classes3/def/bkz.smali#L125-L146).
It uses the same two-finger MOVE and viewport-edge adjustment described above; the adjustment
is not specific to the type-1 Assistant page. Previously, if an old Home placement no longer
fit the viewport, releasing immediately after the first paired MOVE left it outside the edge.

**PROVISIONAL P1 / #11.** After the workspace actually admits the pair on the companion
desktop, that first MOVE now previews the bounded pose without waiting for another MOVE.
The existing two-to-one lift commits a changed position once; cancellation discards it.
Pointer-down, an already fitting role, and ordinary workspace gestures do not move or save it.

The [donor comparison](display-controls-host.sh) reproduces Y=3.2 on the previous Home
implementation where the original matrix gives 2.4 at 100×240. Both Home and M128 now match
the positive and negative edges, an unchanged interior point and the overlapping edges of a
tall viewport. The [Home observer replay](../../tests/ci/test_classic_foreground_input.py)
also drives the production placement handoff through a single MOVE, lift or cancellation,
and reopen with touch reactions disabled. These are host checks, not installed touch,
visible original role pixels or a paired official 2.7.6 comparison (all **NOT_RUN**).
