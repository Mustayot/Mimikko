# Dedicated Assistant foreground page (M128)

**PROVISIONAL #11/#33; M266 floating control → M128 Assistant page.** This extends the existing [native four-destination page](floating-motion.md#m266-assistant-page), not Home rendering or model installation.

## Readable source

- [ServantPageActivity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java) mounts its own view into [bl](../../archived/decoded/res/layout/bl.xml), sets view type 1 and owns its resume, pause and release. The existing Assistant, Bangumi, Roster and Exit actions stay outside and above that scene. The four activity animations resolve to [open enter](../../archived/decoded/res/anim/am.xml), [open exit](../../archived/decoded/res/anim/an.xml), [close enter](../../archived/decoded/res/anim/ak.xml) and [close exit](../../archived/decoded/res/anim/al.xml). They are 280 ms fades with cubic deceleration on the top opening scene and cubic acceleration on its top leaving scene.
- [Live2dManager.Zl](../../reference/source/com/mimikko/live2d/view/a.java) maps view type 1 to the distinct matrix index 1. [ServantManager.Zk](../../reference/source/def/ServantManager.java) passes that index into [ServantResolver.B](../../reference/source/com/mimikko/mimikkoui/servant_library/utils/c.java); [ServantProvider](../../reference/source/com/mimikko/servant/provider/ServantProvider.java) reads `getViewMatrix1`, not the Home matrix. When no slot-1 matrix is present, [ServantKeys.cOs](../../reference/source/def/ServantKeys.java) is scale 1.5 on both axes and translation (0, −0.75).

## Maintained ownership

The hot floating-button path still requires a previously presented, already qualified original Home binding and an opaque process-local token. A separate cold path is described below. The page never looks up an asset by path, borrows the Home view, writes Home placement, touches system overlays, or substitutes a fixture. Its scoped role and voice actions use the same qualified selection transaction as Home. A current token grants a separate view under the four tabs; only its own held window proof retires the unavailable message. The renderer requires attached, started, resumed, focused and still-current ownership. Pause, background, finish or detach retires action and frame authority, hides the view, pauses/releases playback, then removes it. Returning from a child on the same current visit creates a fresh surface. A stale readiness snapshot, unsupported provider, missing frame or backend failure never promotes or invalidates the Home attachment.

The isolated qualified adapter derives the foreground matrix as `pageView × inverse(homeView) × admittedViewTimesModel`, preserving the admitted model factor and keeping rendering/hit/gaze coordinates on the same view basis. It uses the source fallback for a type-1 role without a saved local placement. It does not import stored historical `viewMatrix1` data. The ordinary provider still has no qualified original binding by default, so normal builds continue to show the existing unavailable notice and offer the same four functional routes. Voice follows the existing exact original action policy when a binding is present; Power and return events belong to Home; [view-owned motion input](#motion-on-the-dedicated-page) follows the qualified foreground view.

### Replacing the foreground surface during one visit

A previously drawn surface can be lost without leaving M128. When its proof expires, the page shows the fallback again, removes the old character accessibility target, and gives the new native window the same bounded first-frame wait as the initial window. Repeated draws do not extend that wait. A fresh proof restores the character in the existing page; timeout releases only this page's renderer, leaving Home and the page navigation alone. A timeout from a recovered or covered window cannot retire a later window. This is local presentation recovery, not a timing claim about the original.

The [foreground owner probe](../../tests/analysis/ClassicForegroundPageProbe.java.in) exercises loss after acceptance, a valid replacement, a second loss with no frame, and leaving/returning during the wait. These are synthetic lifecycle callbacks; installed Android surface loss, accessibility and paired 2.7.6 remain **NOT_RUN**.

## Desktop display and the dedicated Assistant

The original M123 Desktop display preference is read by the Home
[ServantViewProxy](../../reference/source/def/ServantViewProxy.java#L115-L176).
The separate [M128 Activity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java#L61-L69)
mounts type 1 and does not use that Home display setting.

In this port, hiding the desktop character still stops Home input, graphics
and role preparation. The normal floating Assistant entry can use an
already admitted current original attachment from the same live Home
owner. The dedicated viewport must prove its own frame on each owned
window, whether the desktop is shown or hidden; the shared touch and
voice gates and focus/background/retirement checks are unchanged. An unproved Home attachment, debug omission, a missing original, a closed
renderer or an obsolete selection cannot supply the hot foreground offer.
The separate cold visit does not make prepared-only defaults or fixture
data eligible.

The host driver composes the real Home offer with the dedicated owner and
checks hide → open → cover/return → exit/reopen, along with the negative
owners. Installed Android display/audio and official 2.7.6 parity are
**NOT_RUN**.

### Cold entry with the desktop character already hidden

**PROVISIONAL #11/#33; M266 → M128.** The original
[dedicated activity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java#L61)
creates its own type-1 view independently of the desktop display switch.
The maintained app keeps the existing hot handoff for previously presented
Home roles. A deliberate floating Assistant tap can also open a cold
dedicated visit while Home is hidden, for the explicitly configured local
debug provider only. The existing catalog/receipt checks still prepare the
selected role privately; an off-UI comparison with its unchanged private
selection record rejects the catalog default and stale, missing or malformed
records. No cold result publishes shared Home/Setup readiness, even on
success. Cold preparation cannot change the role behind Home settings or
overwrite a concurrently prepared Home binding.

The dedicated view retains its fallback and exposes no cold role, touch
or speech until its own held first-window proof and the second off-UI
exact record check both remain current. Cover, detachment, Back and
timeouts retire only this visit. A proved cold visit keeps its profile
read-only and has no role/outfit/voice chooser or role position-reset
authority. Existing hot visits still have their normal controls. The
four routes remain available without an eligible saved original.

The [native entry and owner probe](../../tests/ci/test_classic_foreground_page.py)
uses the actual floating launch method and foreground owner with Android
signatures. The [reviewed roster probe](../../tests/ci/test_reviewed_classic_catalog.py)
runs the actual private store and preparation state with authored fixtures,
including missing/default, stale, malformed and canceled input. Installed
Android window behavior, original render and audio output, and paired
official 2.7.6 remain **NOT_RUN**.

## My Assistant profile and Settings return

The original [ServantPageActivity.aE](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
opens `/servant/my` from My Assistant; the
[original M122 presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java)
reads the selected role. This local route now shows the exact previously admitted
Home role's committed name, level and known appearance/voice labels when opened
from M128. Opening the profile retires foreground drawing on focus loss, not
the admitted role projection. Back from Settings returns to the same profile.
An absent, revoked, replaced or hidden source cannot supply labels. The
projection does not prepare a source or expose unqualified changes.
Home's wardrobe and tint controls are unchanged.

With a proved window and another qualified roster role, **Current assistant**
opens the same M124 status chooser used from Home. Only an enabled action in
that chooser's own focused window stages the exact role. Its My Assistant
parent remains open during load. Successful staging can dismiss only that
parent; a focused type-1 replacement must draw and swap its held first frame
before the shared existing selection record can be written. Back, missed or
retired frames and refused persistence leave the previous committed role. The
foreground offer then follows the newly committed role; an old reset action
cannot follow it. Unlike the original service-driven reload, this local
provisional flow returns to the type-1 page at Apply rather than updating a
covered view. No source, original roster data or media is added.

The same proved M122 origin offers **Voice language**, **Voice level** and
**Form of address** only when the exact committed look has another qualified
package on that axis. A named salutation retains the original locks for
language and level. The focused picker previews a row until OK; Back and
covered or stale button callbacks cannot apply it. OK stages a voice package
without changing the selected character, outfit or color. The same held
first-frame commit applies the profile and announces the voice change.
Host checks inspect the native dialog controls and shared foreground owner;
installed Android sound, mouth output and paired 2.7.6 remain **NOT_RUN**.

Host controls exercise the actual foreground action wiring, qualified snapshot
lifetime and profile/Settings navigation with signature doubles, including both
missing and stale projections. Android focus and installed paired 2.7.6 behavior
remain **NOT_RUN**. No profile content is bundled or downloaded.

With at least two qualified outfits in the exact current role and voice
package, **Outfit** opens the same donor-ordered M127 grid as Home. Checking
a card is a preview; Back and an unchanged Save do not stage a load. Changed
Save selects the first approved color in that outfit, without changing the
role or voice package. The child may return to the type-1 page only after
successful staging, and only that replacement's own held swap can commit.
Failed, expired, covered and retired attempts retain the old selection.
This is an explicit appearance change, not an automatic dressup cue. The
host tests check the actual profile row and the same owned frame handoff;
rendered original outfits and the official 2.7.6 comparison are **NOT_RUN**.


For the exact current outfit and voice package, **Outfit color** opens the
same donor-backed Color sheet as Home. The focused sheet's explicit row
stages its approved color, even if the row is already checked. Nothing
writes until its own type-1 held frame commits; Back, a stale/covered
request, failed preparation or store refusal keep the old selection. The
role, outfit and voice package do not change. No automatic reaction,
new colors or media are supplied. The existing native sheet and foreground
host paths cover the scoped checks; installed pixels, accessibility and
paired 2.7.6 remain **NOT_RUN**.

## Verification and limits

The synthetic foreground probe exercises present/missing/revoked/mismatched bindings, noncommuting affine composition and nonfinite inverse refusal, Start/Resume/actual focus gating, first-frame proof, separate window lifetimes, background/re-entry, timeout, stale frame/failure callbacks, preference changes and release in hide/pause/release/remove order. Existing ordinary navigation tests still exercise tabs, return, repeat entry and Exit; transition-resource checks verify both Android API paths. A scoped real SDK 35 check links the layout, four animations and English/Chinese resources with AAPT2 and compiles the six actual activity/owner/playback and transform classes against Android APIs with companion-side seams. The isolated GLES adapter’s new composition wiring is checked in source; its device output is not tested. None of these checks execute a model or read an owner file.

Actual device EGL/first frame, motion, voice, window scheduling and paired 2.7.6 comparison are **NOT_RUN**. A qualified runtime binding is **unavailable by default**, not a tested failure or an original-rendering pass.

## One-finger input on the dedicated page

[L3 Live2dView.A, Zw and tap listener](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
and [TouchManager.Zb–Ze](../../reference/source/def/TouchManager.java) separate pointer tracking from
a one-shot flick. The first sampled MOVE strictly over 100 physical pixels tests the original
DOWN position against the current drawn hit regions. A miss consumes the crossing too.
The [manager](../../reference/source/com/mimikko/live2d/view/a.java) gates the hit order on the
touch setting, not the look target. The page has no launcher long-press edit action.

On an admitted M128 page, a matching flick now reaches the existing qualified action policy on
that MOVE, not on finger lift. Subsequent MOVE/UP cannot submit it again. A hold leaves the
look target active; the normal Android detector suppresses a long-held tap. A touch-disabled
DOWN can look without arming an action. Losing the window still retires the stream. Home
continues to wait for an uncancelled UP so a Workspace swipe cannot trigger a reaction.

The [foreground input probe](../../tests/ci/test_classic_foreground_input.py) drives these
production sample and dispatch methods with synthetic Android events, drawn hit results and a
recording action sink. It checks the detector configuration, not Android's recognition timing.
No actual character, emitted sound, EGL frame or official 2.7.6 result was measured.

## Separate type-1 position and size

**PROVISIONAL M128/#11.** The original
[Live2dView](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
moves and resizes the model on an eligible two-finger stream, then
[ServantManager.Zq](../../reference/source/def/ServantManager.java) saves the
view on the two-to-one lift. The [view index](../../reference/source/com/mimikko/live2d/view/a.java)
and [ServantProvider](../../reference/source/com/mimikko/servant/provider/ServantProvider.java)
select `ViewMatrix1` on the active role rather than its Home matrix. The
position-lock setting is shared; disabling touch reactions alone does not lock placement.

The qualified legacy foreground adapter now uses the existing bounded placement
controller with a separate per-role slot. Preview and hit/gaze use the same
transform; only an eligible lift saves all fields. The slot follows the same
role across views, not outfit or voice, and a new role starts from the original
type-1 default (scale 1.5, offset 0/−0.75). Canceled or retired streams cannot
persist a preview. Ordinary Home placement remains separate.

Host verification drives the actual input/placement methods with pointer,
preferences and renderer seams. It checks direct focus-owned input, the lock,
coincident ownership of touch and placement, one committed save, a canceled
lift, role isolation, Home isolation and three separate cold fixture processes.
Installed Android gesture/GL behavior, original media and the paired official
2.7.6 comparison are **NOT_RUN**. No provider or asset was added.

## Reset from the foreground's My Assistant

The [M123 control](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java)
sends the original reset command. The
[controller service](../../reference/source/com/mimikko/servant/service/ServantControllerService.java)
broadcasts it to registered renderers. The
[covered M128 manager](../../reference/source/def/ServantManager.java)
notifies the service of pause without unregistering; it unregisters on
release. On reset, `ayo` reads the selected role's original
[meta.json view matrix](../../reference/source/com/mimikko/servant/utils/g.java),
then saves it into the current view's own slot. That original metadata
matrix can differ from the first-open type-1 fallback or the user's adjusted
Home matrix.

The existing M128 → My Assistant → Settings → Reset control now retains the
exact admitted original foreground role's reset action while the child covers
the surface. A reset saves its supported original metadata view in that role's
separate type-1 slot, even when position is locked; only a missing metadata matrix
uses the original fallback. Unsupported matrices, unproved views and replaced
or retired roles do not receive a foreground write. The Home-origin reset
keeps its existing scope, and the foreground never transfers an appearance
chooser or renderer. Host controls verify the actual callback path, covered and
stale owners, authored numeric-matrix controls and cold readback. Installed
Android windows, frame output and official 2.7.6 parity remain **NOT_RUN**.

## Motion on the dedicated page

**PROVISIONAL M128 / #11.** [ServantPageActivity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java) resumes its type-1 manager. The [manager](../../reference/source/com/mimikko/live2d/view/a.java) creates and updates a normal [Live2dView](../../reference/source/com/mimikko/live2d/view/Live2dView.java): it consumes the shake score, sends the named action and passes filtered motion to the character. This is view input, not a Home return or power broadcast.

An already qualified original page now opens its own existing [motion input](../../experiments/classic-runtime/shake-input.md) on the first unmasked, current frame. Tilt feeds that page's renderer; a threshold crossing asks its existing action scheduler for the matching order. It does not grant an action, a track or an audio lease. The same M123 shake-voice choice and master mute still govern sound. A covered/retired page stops the subscription and discards its pose; a new surface starts fresh. Neither missing sensors nor an unsupported page binding enables a substitute. Home battery and return cues do not enter this path. Activation on the proven frame and immediate retirement are lifecycle adaptations, not a reproduction of the donor's 200 ms sensor callback delay.

The [host frame test](../../tests/ci/test_classic_home_return_order.py) uses a synthetic sensor subscription, actual shake-score/roll calculations and the actual action scheduler. It distinguishes an admitted shake from idle, checks masked and covered windows, and checks the no-capability case. Integrated Android sensor delivery, visible model roll, original action/audio and paired official 2.7.6 comparison are **NOT_RUN**.
