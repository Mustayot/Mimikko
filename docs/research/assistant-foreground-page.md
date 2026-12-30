# Dedicated Assistant foreground page (M128)

**PROVISIONAL #11/#33; M266 floating control → M128 Assistant page.** This extends the existing [native four-destination page](floating-motion.md#m266-assistant-page), not Home rendering or model installation.

## Readable source

- [ServantPageActivity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java) mounts its own view into [bl](../../archived/decoded/res/layout/bl.xml), sets view type 1 and owns its resume, pause and release. The existing Assistant, Bangumi, Roster and Exit actions stay outside and above that scene. The four activity animations resolve to [open enter](../../archived/decoded/res/anim/am.xml), [open exit](../../archived/decoded/res/anim/an.xml), [close enter](../../archived/decoded/res/anim/ak.xml) and [close exit](../../archived/decoded/res/anim/al.xml). They are 280 ms fades with cubic deceleration on the top opening scene and cubic acceleration on its top leaving scene.
- [Live2dManager.Zl](../../reference/source/com/mimikko/live2d/view/a.java) maps view type 1 to the distinct matrix index 1. [ServantManager.Zk](../../reference/source/def/ServantManager.java) passes that index into [ServantResolver.B](../../reference/source/com/mimikko/mimikkoui/servant_library/utils/c.java); [ServantProvider](../../reference/source/com/mimikko/servant/provider/ServantProvider.java) reads `getViewMatrix1`, not the Home matrix. When no slot-1 matrix is present, [ServantKeys.cOs](../../reference/source/def/ServantKeys.java) is scale 1.5 on both axes and translation (0, −0.75).

## System wallpaper behind the Assistant stage

**PROVISIONAL #11/#33, M266 → M128.** The [L3 manifest](../../archived/decoded/AndroidManifest.xml)
assigns `ServantPageActivity` the [theme `ht`](../../archived/decoded/res/values/styles.xml),
which requests the system wallpaper behind a transparent window background.
The existing open/close animations and tab layering remain unchanged.
This establishes the L3 window request, not the wallpaper that appeared
on an official 2.7.6 device.

The ordinary M128 window now asks Android to composite the current system
wallpaper behind its transparent stage on API 34 and later. The
[Android window flag](https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_SHOW_WALLPAPER)
can also send touches to an installed live wallpaper. This page sets and
checks the [public input opt-out](https://developer.android.com/reference/android/view/WindowManager.LayoutParams#setWallpaperTouchEventsEnabled(boolean))
before publishing the wallpaper flag in the same window attributes.
Earlier releases have no public input opt-out; the existing opaque page
and all four controls remain there. The same fallback applies if the window
or local input setting is unavailable. The app does not query the wallpaper
provider, read pixels or identifiers, set a wallpaper, add permissions, or
send any touch event to a separate window itself.

Wallpaper composition does not qualify a figure. The same unavailable hint
remains when no current role draws, with a light backing that keeps it
readable over the wallpaper. Showing that hint or a real held frame does not
change input eligibility, and the four existing routes are unaffected.

[Host controls](../../tests/ci/test_floating_assistant_entry.py) run the actual
native Activity against window doubles and compare the donor theme. They check
the API boundary, attribute ordering, input opt-out refusal, no-window
fallback, missing renderer, and ordinary routes. Actual wallpaper pixels,
wallpaper-engine input isolation, navigation transitions and paired official
2.7.6 remain **NOT_RUN**.

## Dedicated portrait presentation

The [L3 M128 declaration](../../archived/decoded/AndroidManifest.xml#L128)
requests portrait for the dedicated role page. The maintained Activity
now makes the same request, independently of Home and whether the original
role is ready. It retains its non-exported same-task entry and existing
configuration return; it does not copy the donor's process, task affinity
or private permission. Home, the floating control and the child Activities
keep their existing orientation policies.

The [manifest control](../../tests/ci/test_floating_assistant_entry.py)
checks the original declaration, the maintained request and unchanged
ownership. An API 35 AAPT2 resource-only link of the exact maintained
Activity declaration confirms the platform portrait enum in its binary
manifest. Installed rotation, OEM/window-mode handling and the paired
official 2.7.6 comparison remain **NOT_RUN**.

## Full stage behind the visible system bars

**PROVISIONAL #11/#33; M128.** The original Activity calls
[bhm.ac and ad](../../archived/decoded/smali_classes3/def/bhm.smali#L283-L362).
The [navigation method](../../archived/decoded/smali_classes3/def/bhm.smali#L839-L895)
and the status method request transparent bars and arrange the original
match-parent role view behind both while leaving the bars visible.
Previously the maintained viewport fit the insets on the whole root,
shrinking the type-1 model coordinate space with the bars.

The Activity now requests the full stage on both Android API paths.
The same bounds drive the existing model, gaze, placement and hit test.
Only the four native tabs move inward when their margins would overlap
the platform's bars, safe cutout, or mandatory gesture area. The
donor's 24 dp bottom gap stays when it already clears that area;
returning to zero insets restores the original anchor. The list remains
scrollable on a short window. This inset routing is a modern Android
adaptation; the OS retains navigation and its contrast protections
(including the [Android 15 three-button scrim](https://developer.android.com/about/versions/15/behavior-changes-15#edge-to-edge)). No backdrop, wallpaper
input permission, renderer admission, or other Activity changes.

On [Android 8.1](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-8.1.0_r1/core/java/com/android/internal/policy/DecorView.java#1176),
[9](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-9.0.0_r1/core/java/com/android/internal/policy/DecorView.java#1166)
and [10](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-10.0.0_r1/core/java/com/android/internal/policy/DecorView.java#1246),
DecorView consumes stable insets before dispatch to content. Active system
window insets can still describe visible bars when the Activity lays out
behind them. The legacy path takes the greater of the two values on each
edge before applying the existing cutout, gesture, and 24 dp bounds.
The modern typed-insets path is unchanged.

The [actual Activity host](../../tests/ci/test_floating_assistant_entry.py)
checks both API branches and repeated small, zero, side and tall inset
changes without applying margins to the role view. The separate legacy
channels reproduce an overlaid Exit in the old path and keep all four
tabs clear when the stable channel has been consumed. It includes the
existing wallpaper refusal and all four native tab controls. Installed
system bar/pixel behavior, model hit geometry and the paired official
2.7.6 result are **NOT_RUN**.

### Blank space between tabs is not a touch target when the rail fits

**PROVISIONAL #11/#33; M128.** The [L3 layout](../../archived/decoded/res/layout/bl.xml)
puts a plain vertical LinearLayout over the role's full stage. Its four
buttons take their own touches, but the gaps between them are not controls.
A stock [Android 9 ScrollView](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-9.0.0_r1/core/java/android/widget/ScrollView.java#L566)
and [Android 15 ScrollView](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/widget/ScrollView.java#L719)
take an otherwise unhandled DOWN as long as their content child exists, even
when the full tab list fits. In the maintained stage that blocked ordinary
character input behind the rail's blank space.

The native rail now takes its own touch input only when its content overflows.
The decision is made on DOWN and stays with that framework stream through
layout changes. Its buttons and their native action routes are unchanged.
In a short window the stock scroll behavior keeps the entire list usable.
When the rail fits, ordinary sibling dispatch can reach the existing role
surface through a blank area. No event is forwarded, and the role still
requires its current presentation, pose and touch policy. No Home, wallpaper,
gesture, media or renderer capability changes.

The [focused host check](../../tests/ci/test_m128_tab_touch_rail.py) selects
the actual maintained rail from the layout and tests zero scroll range,
small overflow and a size change during an existing stream. The platform
DOWN behavior was checked with the pinned Android 9 and 15 source, not by
an installed Android run. Device touch routing, actual original role
reactions and paired official 2.7.6 remain **NOT_RUN**.

## Maintained ownership

The existing explicit floating-button path can offer the already qualified original Home binding through an opaque process-local token. A cold, hidden Home instead offers permission for [its own focused page to prepare the reviewed selection](#desktop-display-and-the-dedicated-assistant). Neither route looks up an asset by path independently, borrows the Home view, writes Home placement, touches system overlays, or substitutes a fixture. Its scoped role and voice actions use the same qualified selection transaction as Home. A current token grants a separate view under the four tabs; only its own held window proof retires the unavailable message. The renderer requires attached, started, resumed, focused and still-current ownership. Pause, background, finish or detach retires action and frame authority, hides the view, pauses/releases playback, then removes it. Returning from a child on the same current visit creates a fresh surface. A stale readiness snapshot, unsupported provider, missing frame or backend failure never promotes or invalidates the Home attachment.

The isolated qualified adapter derives the foreground matrix as `pageView × inverse(homeView) × admittedViewTimesModel`, preserving the admitted model factor and keeping rendering/hit/gaze coordinates on the same view basis. It uses the source fallback for a type-1 role without a saved local placement. It does not import stored historical `viewMatrix1` data. The ordinary provider still has no qualified original binding by default, so normal builds continue to show the existing unavailable notice and offer the same four functional routes. Voice follows the existing exact original action policy when a binding is present; Home return and app-launch cues still belong to Home. The qualified foreground view owns its [motion input](#motion-on-the-dedicated-page) and [battery and network reactions](companion-audio-settings.md#system-notices-on-the-dedicated-assistant).

### Replacing the foreground surface during one visit

A previously drawn surface can be lost without leaving M128. When its proof expires, the page shows the fallback again, removes the old character accessibility target, and gives the new native window the same bounded first-frame wait as the initial window. Repeated draws do not extend that wait. A fresh proof restores the character in the existing page; timeout releases only this page's renderer, leaving Home and the page navigation alone. A timeout from a recovered or covered window cannot retire a later window. This is local presentation recovery, not a timing claim about the original.

The [foreground owner probe](../../tests/analysis/ClassicForegroundPageProbe.java.in) exercises loss after acceptance, a valid replacement, a second loss with no frame, and leaving/returning during the wait. These are synthetic lifecycle callbacks; installed Android surface loss, accessibility and paired 2.7.6 remain **NOT_RUN**.

## Desktop display and the dedicated Assistant

The original M123 Desktop display preference is read by the Home
[ServantViewProxy](../../reference/source/def/ServantViewProxy.java#L115-L176).
The separate [M128 Activity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java#L61-L69)
mounts type 1 and does not use that Home display setting.

Hiding the desktop character still stops Home input, graphics and automatic
role preparation. Opening the floating Assistant can use the original
attachment if Home already presented it. On a cold start with Desktop display
off, the explicit launch from the attached, resumed, focused Home can instead
offer a one-visit capability for the existing pinned reviewed provider. The
qualified M128 binding uses its own type-1 view, following
[ServantPageActivity.onCreate and onStart](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
rather than temporarily showing the desktop character.

On first focus, the attached and resumed M128 page must find the exact
originating Home view still attached in the same task and generation. Home
can be paused and unfocused; that is expected while M128 takes foreground.
An unbound, detached or replaced origin cannot start the read. A duplicate
launch from that same Home keeps the pending token. Later Activity replacement
requires the one-use, same-task object delivered through Android's
nonconfiguration handoff; a saved Intent or Bundle is not sufficient.

The page uses the same pinned provider, serial worker and cancelable load
machinery as Home, but with a separate per-request readiness state. Neither
a returned package nor a successful page frame publishes Home or Guide
readiness. An independently authorized Home/Guide readiness change retires
an obsolete page-local result rather than transferring its authority.
Focus loss, detach, stop and destruction cancel only the page's outstanding
ticket. A ten-second preparation deadline is distinct from the first-window
deadline. A terminal preparation failure leaves the unavailable stage even
when Android recreates the same visit. Only a fresh explicit launch can retry.
A canceled preparation can resume on a valid return. The current type-1 held
frame unlocks the
drawing, input and read-only profile of the locally opened role, not shared
role, voice or wardrobe changes. Entry writes neither selection nor placement.
The standard build still has no provider. Debug omission and an unproved
visible Home do not open this route. This is a local lifecycle adaptation,
not the donor service or a claim about original timing.

The [host driver](../../tests/ci/test_classic_foreground_page.py) composes the
real Home offer, dedicated owner and startup state methods with controllable
worker/frame boundaries. It covers a retired or rebound Home, valid focus
handoff, stale or cross-task restore, exact retained configuration ownership,
focus-only cover before Android delivers its callback, a completion at
timeout, a successful isolated render and subsequent independent global
readiness. Installed Android display/audio and official 2.7.6 parity are
**NOT_RUN**.

## Passive role behind a focus-only cover

**PROVISIONAL #11/#33, M128.** The original
[page lifecycle](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java#L125)
owns the role through Activity Start/Stop, not each focus change. The old port
removed the shown role and displayed an unavailable card on focus loss even
while the same Activity was visibly attached and resumed.

Retain only the already displayed, unmasked native layer from the same
qualified view while focus alone is lost. Stop must atomically revoke its
serial render owner without an in-flight native draw or command. Then retire
the Session, input, audio and sensors as usual. The still-attached view grants
no accessibility or playback authority. No pixel readback, capture, copy or
external window is used. A changed texture, size callback, true pause,
hidden or detached page, failed/held frame, or currently drawing window
uses the existing unavailable/cleanup path. Focus return removes any old
passive view and mounts a new renderer under the existing held-frame gate.

[Host checks](../../tests/ci/test_classic_context_return.py) run the actual
adapter and render loop against a controllable EGL peer, including revoked
leases, already acquired work and stale/recreated native textures. The
[foreground owner checks](../../tests/ci/test_classic_foreground_page.py)
verify fallback/retirement and fresh proof. The retained TextureView is not
proof Android composited its last buffer: installed OS behavior, original
role rendering and paired 2.7.6 remain **NOT_RUN**.

### Settled authored parameters and an ordinary same-Activity cover

**PROVISIONAL #11/#32/#33, M128; verification pending.** In L3
[ServantPageActivity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
creates one view presenter in onCreate. Its existing presenter starts and pauses
the same bound manager; [the manager](../../reference/source/def/ServantManager.java)
sends the same client resume and pause notifications, not a model reload.
[Live2dView](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
retains the manager while it is merely shown or hidden, but an actual
detach and reattach requests a reload. [Live2dModel.update](../../reference/source/def/Live2dModel.java)
restores, updates and saves the authored parameter buffer every draw; a
settled value not changed by the next motion can therefore survive an
ordinary cover of that same original bound model.

The maintained page retires all native playback when covered and requires a
fresh held frame. The proposed recovery keeps only the last fully settled,
unmasked scalar snapshot from an atomically quiescent old producer, under the
same attached Activity, exact committed binding and visual identity. The
shared original type-1 factory must explicitly enable L3 draw orders; its
separate foreground capability never changes the Home-only
`usesL3Activities()` policy. The receipt holds no view, model, file provider,
order, audio, input or sensor lease. The old texture/version/attachment epoch
must still match synchronously after release; a deliberate visibility hide
before release does not count as detach. A reentrant replacement or changed
cover generation cannot publish the old receipt. The new held frame must
qualify independently; only its first subsequent unmasked draw may consume
the receipt once. Pending choices, active or undrawn motion, stale or hidden
views, failed native proof, changed source or pack, detach and recreation
cannot transfer it. The independent hidden-Home visit and non-L3 page keep
their existing isolation. No installed visual parity or active-blend
continuity is claimed.

The proposed [staged body/mouth](../../experiments/classic-runtime/test_motion_enqueue.py)
with fresh real session/performer, [foreground owner](../../tests/ci/test_classic_foreground_page.py)
with reentrant release and native loss, and the [actual playback factory
policy](../../tests/ci/test_classic_home_return_order.py) tests are
**NOT_RUN** until the exact candidate executes. The generated
fixtures contain no original art, voice or motion. Android installation,
actual original media and paired official 2.7.6 remain **NOT_RUN**.

## My Assistant profile and Settings return

The original [ServantPageActivity.aE](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
opens `/servant/my` from My Assistant; the
[original M122 presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java)
reads the selected role. This local route now shows the exact admitted
role's committed name, level and known appearance/voice labels when opened
from M128. Opening the profile retires foreground drawing on focus loss, not
the admitted role projection. An already displayed layer may remain only
as the [same native passive backdrop](#passive-role-behind-a-focus-only-cover). Back from Settings returns to the same profile.
An absent, revoked, replaced or hidden source cannot supply labels. The
projection does not prepare a source or expose unqualified changes.
Home's wardrobe and tint controls are unchanged.

With the already globally qualified role, a proved window and another qualified roster role, **Current assistant**
opens the same M124 status chooser used from Home. Only an enabled action in
that chooser's own focused window stages the exact role. Its My Assistant
parent remains open during load. Successful staging can dismiss only that
parent; a focused type-1 replacement must draw and swap its held first frame
before the shared existing selection record can be written. Back, missed or
retired frames and refused persistence leave the previous committed role. The
foreground offer then follows the newly committed role; an old reset action
cannot follow it. The [L3 installed-choice presenter](../../reference/source/com/mimikko/servant/function/choose/b.java#L172)
keeps its M124 roster open, refreshing the old and new active status without
finishing the chooser. The local held-frame trip now returns to that exact
M122 → M124 visit using the committed role's fresh roster. It restores each
visit's own scroll after layout; the former role is selectable only if the
committed roster permits it. Native Back closes the chooser to the same
refreshed profile and starts no load. Failed, covered, stale or refused
selections cannot reopen it. This is an owned continuation after a protected
draw, not the original service flow. No source, roster data or media is added.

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

The [L3 M122 presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java)
makes Outfit actionable when the current appearance descriptor exists,
even if only the selected outfit is available. In M128, **Outfit** now
opens the donor-ordered M127 grid on a qualified, already admitted role
with one or more outfits in the exact role and voice package. Inspecting
the sole outfit and using Back or keeping it on Save never starts a
model read, reload or selection write.
The [L3 Outfit activity](../../reference/source/com/mimikko/servant/function/appearance/AppearanceListActivity.java)
binds grid selection separately from the toolbar Save; its
[presenter](../../reference/source/com/mimikko/servant/function/appearance/b.java)
closes an unchanged outfit without applying it. Checking a card remains a
preview; Back and an unchanged Save do not stage a load.

For a changed Save in M128, the native grid keeps the exact checked outfit
visible while preparing its first approved color, without changing the role
or voice. Save reports Preparing while the grid is temporarily disabled.
Back retires only that request during the chooser's native stop, before a
queued worker can open the outfit, and leaves the same My Assistant profile.
An already-started local read may finish, but its result cannot leave or
commit after cancellation. The successful handoff preserves its own held
trial when the grid closes. A failure or deadline restores the checked card and Save for explicit retry;
a covered or retired result cannot close the profile or commit. Only a valid
result from that focused chooser can return to the type-1 page, and only the
replacement's held swap can commit. Returning from a failed swap still keeps
the previous saved selection. Home retains its existing Save behavior.
Keeping the grid during this local staging is an adaptation for the
reviewed-package loader, not a re-creation of donor downloads or timing.
The [shared presenter](../../reference/source/com/mimikko/servant/function/appearance/b.java#L110-L119)
requests `dressup` after a changed outfit is successfully applied with its
preference enabled. M128 now gives the same action its opportunity on
the newly committed outfit's first live, unmasked frame, before automatic
idle. Cancellation, declined/failed writes, a replaced window, unchanged
Save, color, character and voice choices do not trigger it. The current
preference and exact presented owner must still permit the request.
No action row, speech, provider, reward, background service or old
cover-time routing is added. Does not establish donor callback ownership
or audible timing when the donor picker covered the scene.

The [host native chooser](../../tests/ci/test_classic_outfit_chooser.py) and
[foreground owner](../../tests/ci/test_classic_foreground_page.py) probes
exercise the real button controls and exact staging with Android and
package-worker doubles: frozen check, duplicate Save, Back before late
completion, covered result, focused timeout, explicit retry and held-frame
commit. Actual original outfits, installed focus/accessibility and paired
official 2.7.6 are **NOT_RUN**.

### Fresh outfit grids start in catalog order

The [M127 activity](../../reference/source/com/mimikko/servant/function/appearance/AppearanceListActivity.java)
attaches a three-column list without requesting a position. Its
[presenter](../../reference/source/com/mimikko/servant/function/appearance/b.java)
keeps the supplied order and marks the selected outfit separately. The maintained grid once
used [Android's explicit grid selection](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/widget/GridView.java#L1599-L1616)
to position the checked card on opening. With a late committed outfit, that could leave
earlier rows out of sight.

Fresh Home and dedicated Assistant outfit grids now leave the initial viewport and keyboard
focus to the native grid. The committed card keeps its checked and accessible state, even
when it is farther down. A row activation still changes the draft only; Back cancels it and
Save keeps its existing trial ownership. The [focused JVM probe](../../tests/ci/test_classic_outfit_chooser.py)
runs the exact grid setup for first and late committed cards and exercises ordering, card
accessibility state, explicit activation, stale input and reopening. Installed Android scroll,
keyboard and accessibility behavior, and paired 2.7.6 are **NOT_RUN**.

The same grid retains the original square cover rectangle when an approved cover
resource is absent or fails resolution. [gu](../../archived/decoded/res/layout/gu.xml)
specifies a 1:1 StaticRatioImageView and a 13dp bottom/end check mark inset 7dp;
[StaticRatioImageView.onMeasure](../../reference/source/com/mimikko/mimikkoui/toolkit/widget/StaticRatioImageView.java)
takes its measured height from the width, independently of image content.
The maintained card leaves absent artwork invisible (not GONE), never fabricates
a cover or shifts the marker to the center. This preserves the row pitch and
selection affordance for both art-bearing and art-free local outfits.
The executed synthetic card regression covers 12 recycling cases, unknown and
absent resource IDs, two measurement widths at each of three densities, exact
marker positioning and checked/accessibility identity. Android layout measurement,
pixels and paired official 2.7.6 remain **NOT_RUN**.

### Keep a passive outfit check and reading position through a cover

**PROVISIONAL #11/#33, M128 → M122 → M127.** The
[L3 outfit Activity](../../reference/source/com/mimikko/servant/function/appearance/AppearanceListActivity.java)
creates its three-column RecyclerView once and keeps card activation separate from
toolbar Save. Its [presenter](../../reference/source/com/mimikko/servant/function/appearance/b.java)
holds the checked installed `dfT` until `axu`; the ordinary Activity cover does
not reinitialize that grid or presenter. This is static evidence about the
existing Activity, not an observed official resume or an automatic candidate
chooser reopen.

On the maintained M128 route a covered, unconfirmed native outfit chooser
previously lost both its checked card and its grid reading position. An ordinary
cover can now retain only the passive checked source card and first visible
card/top offset, in memory. The same M128 Activity must re-prove its current
presentation through the existing foreground frame wait before the same
restored M122 visit can offer the explicit Outfit row again. The new chooser
accepts the bookmark once, only for the exact committed snapshot, visit,
installed card objects and source order. The checked-card index and reading
anchor remain independent. The
[Android 14 GridView](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-14.0.0_r1/core/java/android/widget/GridView.java)
and [Android 15 GridView](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-15.0.0_r1/core/java/android/widget/GridView.java)
show why setting a specific top on an unattached touch-mode grid is insufficient:
the inherited path updates the resurrection position but `fillSpecific`
uses the invalid selected position, rounding it to row zero. The maintained
grid instead uses native `setSelection` on the reading anchor; its
`LAYOUT_SET_SELECTION` path reconciles the resurrection position.
The [Android 15 ViewRootImpl](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-15.0.0_r1/core/java/android/view/ViewRootImpl.java)
applies the window's actual touch mode after attaching the tree and before
initial layout. A new view that recorded resurrection in default detached
touch mode can therefore first lay out keyboard selection at row zero.
After a completed, attached, focused and current layout, a missing anchor
or a differing actual non-touch selected position permits exactly one
native reselect in that now-current mode. The intermediate draw is skipped;
the correction waits for the next completed layout. The exact visible
anchor receives one residual `scrollListBy`, allowing the native list to
enforce viewport and edge bounds. No focus or touch mode is forced. Native
grid/dialog input, accessibility actions, detach, Back, Save, preparation
and changed ownership discard pending app correction, including between
layouts. An already-issued native layout can complete, but no deferred
application selection or residual survives those events. A permanently
missing anchor retires without another attempt. A second ordinary cover
before correction preserves the original pending anchor rather than reading
the transient layout.
Unmeasured fresh rows retain their original default.
No old grid, renderer, trial, input, focus, media or apply capability is retained.
An unopened passive bookmark can survive another ordinary cover of the same
currently admitted restored profile. No picker automatically opens.

Explicit Cancel/Back, a pending preparation, another row or tab, a new visit,
detachment, configuration recreation, failed current proof, changed role or
package, and a changed, missing or reordered installed card list discard the
bookmark. Stale native clicks cannot alter the non-current draft or submit Save.
A fresh explicit Save still owns the ordinary qualified preparation and
held-frame commit; no passive return writes, requests a trial or triggers a
dress-up reaction. Home's independent passive chooser and fresh-grid viewport,
the dedicated voice and roster returns, and existing accepted/failed outfit
return paths remain separate.

The [actual foreground owner fixture](../../tests/ci/test_classic_foreground_page.py)
reproduced the checked-card/reading-anchor loss (index 1, anchor 1/top −37
became 0/0/0 with no writes). Nine candidate owner cases pass, including a
stale frame, changed role, missing card and fresh explicit Save. The
[native outfit grid](../../tests/ci/test_classic_outfit_chooser.py),
[profile/workspace](../../tests/ci/test_my_assistant_entry.py) (12 additional
cases) and [Activity](../../tests/ci/test_floating_assistant_entry.py) (four
return modes) host controls also pass. A separate source-derived platform
layout regression reproduced the initial touch grid's checked index 14 but
first row 0/top −37 (expected row 9/top −37). The corrected native chooser
and grid extraction preserves row 9/top −37 without setting touch-mode
selection, and passes 19 additional keyboard, touch, RTL, positive/negative
residual, partial bottom row, cover-before-correction and ownership retirement
controls. The source-modeled attaching keyboard window exposed another actual
initial layout mismatch (selected/next 0, resurrection 9, checked 14,
first row 0/top 0). The forward bounded reselect reaches native selection 9,
first row 9/top −37, checked 14, with one residual and 12 additional
initial-mode/between-pass controls. Scoped Java 8 signature compilation against Google's verified
Android 35 ext15 platform (64,492,044-byte archive, published SHA-1
`ce757091f933b7ac646bf197ce8957cc73b95614`) passed for both actual native
classes and the draft extraction with app-owned resource/binding peers.
This is a source-modeled layout and API compile, not installed pixels.
Actual Android GridView layout/input, qualified original role/outfit playback
and paired 2.7.6 are **NOT_RUN**.

### Return to My Assistant after a quiet outfit change

**PROVISIONAL #11/#33; M128 → M122 → M127.** The
[L3 Save branch](../../archived/decoded/smali_classes2/com/mimikko/servant/function/appearance/b.smali#L390-L527)
finishes its child; the `dressup` request is conditional on its setting.
On the maintained route a successfully committed outfit returns to that
same My Assistant profile when the first current unmasked frame finds
dress-up off or the enabled request is not admitted. Missing action rows
and an occupied higher-priority order do not strand the user on the stage.
It shows the newly committed outfit, retains its
reading position and receives only the new frame's position-reset action.
Held, covered, lost, replaced or superseded frames cannot reopen it. No
additional preference write, callback from a retired profile or substitute
reaction is introduced. The enabled cue and its existing first-live-frame
opportunity are unchanged; a malformed preference does not authorize the
new return. The choice is made once on the current unmasked frame, not at
Save time or on a later Back.

The existing foreground and profile host drivers check a changed Save,
one accepted write, quiet return with both toggle directions at first
live frame, an admitted cue, a declined cue with a live or later lost
frame, the profile's updated outfit label and its own reset capability.
The L3
archive includes a separately annotated local-save patch; this result
does not promote its persistence to L1 or establish installed Android,
audible or official 2.7.6 behavior. All remain **NOT_RUN**.

### Return after an accepted foreground dress-up cue

The [original Save](../../reference/source/com/mimikko/servant/function/appearance/b.java)
request conditionally submits dress-up, then always finishes the outfit child.
The maintained dedicated route previously left the user on the Assistant stage
when that request was accepted. It now returns to the same M122 profile after
the exact admitted foreground order's existing natural idle deadline. This delay
is provisional: the archive finishes the picker immediately; the local renderer
and audio are foreground-owned, so the route preserves the cue's opportunity
without transferring playback authority to a covered window.

No-cue and refused requests still return on the first current unmasked frame.
An accepted cue waits for its ordinary drawn-order deadline, not a fabricated
timer or substitute action. An explicit accepted action, lost native window,
pause, release, stale/replaced role or invalid profile owner cannot deliver
the old return. The synthetic exact-session probe checks current/muted cue
completion, no completion before frame or deadline, refusal, a lower rejected
request, a higher explicit replacement, loss, inactive owner, pause and release.
The foreground route fixture checks one durable write and one profile return
after natural end, including late cover, stale binding and lost proof denials.

#### Return after a live automatic successor

The [original controller](../../reference/source/com/mimikko/servant/service/ServantControllerService.java)
allows a higher-priority category before the current order's elapsed cutoff.
The [battery](../../reference/source/com/mimikko/servant/receivers/BatteryReceiver.java)
and [network](../../reference/source/com/mimikko/servant/receivers/NetworkReceiver.java)
receivers submit ordinary character orders. In the maintained foreground path,
a genuinely admitted automatic successor could cancel the only navigation
continuation and strand a user whose changed outfit had already committed.
The original outfit child always finishes independently of this controller.
The exact original category priorities are not available; this correction
applies only when the existing qualified scheduler actually admits such an
order, not to hypothetical or fabricated battery/network events.

A navigation-only intent for that committed M128 outfit/current profile visit
now has a fresh ticket for each admitted battery/network successor. The
ordinary session's existing exact completion ownership is inspected read-only;
the old ticket is not reused. An acknowledged predecessor is transferable only
strictly before its existing natural timer deadline, even if the main looper
has not yet executed the callback. This does not expire a not-yet-shown
ordinary order against its provisional admission cutoff, and without an
admitted successor the existing queued completion may still execute normally.
Only the latest successor's own successful
current draw receipt and ordinary natural deadline may deliver that same
still-owned profile once. Rejecting an automatic order leaves the previous
valid deadline alone. Multiple admitted automatic successors do not replay
old audio, consume an older frame, reapply the outfit or request a new cue.
A failed/invalidated receipt, non-draw fallback, canceled or expired
completion, explicit accepted action, lost presentation, pause/release,
replaced role/snapshot or invalid visit cannot deliver or transfer the old
intent. No change to the scheduler's priority, duration, idle, source,
mute, motion or speech policy, and no additional write or renderer authority.

The [actual performer/session tests](../../tests/ci/test_classic_dressup_return.py)
reproduced both admitted battery and network successors, two requests and two
synthetic speaker starts but zero returns. The fixed cases return once after
the new exact deadline, with unchanged request/speech counts. The 26
automatic-successor cases and ten prior natural-end controls cover mute,
silent/repeated/delayed successors, missing/refused orders, unshown and
invalidated receipts, fallback and queue failure, expiry, accepted explicit
actions, lost ownership and old callbacks. Nine additional queued-main-deadline
controls reproduce and fence both the acknowledged dressup and an acknowledged
automatic predecessor at and after the cutoff while their callbacks remain
queued, preserve both just-before-cutoff transfers, and preserve delayed natural
completion with no admitted successor, and a valid successor across an
unacknowledged predecessor's provisional cutoff. The [connected system-input probe](../../tests/ci/test_classic_home_return_order.py)
runs the real first-unmasked-frame activity method and live battery/network
subscriptions with synthetic native receipts (including disabled notices
and cover). The actual EGL context extraction and complete foreground
owner/profile return tests retain their prior retirement fences.
Actual audible/outfit playback, Android navigation timing, original category
priorities and paired official 2.7.6 remain **NOT_RUN**.

### Return to the original profile when a handed-off outfit cannot apply

**PROVISIONAL #11/#33, M128 → M122 → M127.** The donor
[My Assistant presenter starts the outfit Activity](../../reference/source/com/mimikko/servant/function/myservant/b.java).
Its [outfit presenter](../../reference/source/com/mimikko/servant/function/appearance/b.java)
finishes that child after Save, even when the local apply check returns false.
The parent profile remains underneath and reads the current choice on resume.

The maintained M128 hands a changed Save back to its role viewport to verify
the staged outfit before publishing it. A failed held-frame deadline or
durable write after that handoff used to strand the user on the Assistant
stage. Now it returns the same My Assistant visit once, only after the
previous committed role proves a fresh frame. The reopened profile reads
the unchanged outfit and its own prior reading position; the rejected trial
is not retained and no dress-up cue or extra write is issued. Back before
handoff and retry within the preparing chooser still act there. A covered,
retired, replaced or subsequently invalidated source cannot reopen an old
profile or lend its reset action. The enabled outfit cue timing remains provisional as described above.

The [foreground owner](../../tests/ci/test_classic_foreground_page.py) and
[My Assistant route](../../tests/ci/test_my_assistant_entry.py) host probes
cover rejected commit, timeout, prior-frame proof, one profile return,
clamped viewport, exact reset, old callbacks and replacement. Original
outfits, installed Android dialog/renderer behavior and paired official
2.7.6 are **NOT_RUN**.

The same M122 presenter makes Color read-only when there is only one
color. On this M128 route it keeps the exact committed color label but
opens no sheet until the current outfit and voice package have multiple
qualified colors. Where the Color sheet is available, its explicit row
can still stage the approved color already checked. Nothing
writes until its own type-1 held frame commits; Back, a stale/covered
request, failed preparation or store refusal keep the old selection. The
role, outfit and voice package do not change. No automatic reaction,
new colors or media are supplied. The foreground probe reproduces both
reversed single-look actions on the previous code, and tests inspection,
unchanged Save, no single-color reload, and ordinary multi-color
selection. This changes the dedicated M128 entry only; Home entry is
unchanged. Installed pixels, accessibility and paired official 2.7.6
remain **NOT_RUN**.

### Return to the applied color in My Assistant

**PROVISIONAL #11/#33, M128 → M122 → Color.** The original
[MyServantActivity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
passes the chosen color to its presenter and dismisses the color prompt,
not the profile Activity. The [presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java)
updates the current profile's Color row only after the selected look is applied.

The maintained dedicated page still briefly leaves the profile so the
existing live type-1 held frame can authorize the palette change. After
that exact frame commits, the same visit restores the My Assistant profile
with the new committed color and its prior vertical reading position,
clamped after layout. A fresh profile owns Settings reset for the new
view; the retired one grants no reset or input. It does not reopen the
color sheet or start another trial. A newer selection, changed frame
lease, activity cover, detached profile, manual replacement or failed
commit cannot reopen through the success callback. This preserves the donor's
return destination; the temporary visible-frame handoff is still a
maintained safety adaptation, not measured original transition timing.
The ordinary Home palette, other selection routes and original provider
eligibility are unchanged.

[Actual foreground host controls](../../tests/ci/test_classic_foreground_page.py)
observed one committed color but no profile return before the change,
and one exact return after it. They check the selected and checked
colors, refusal, stale proof, replacement, backgrounding and unrelated
ready snapshots. The [native profile control](../../tests/ci/test_my_assistant_entry.py)
checks the updated label, first-layout viewport, Back, retired owners and
the fresh reset route without Home writes. Installed touch/pixels and
official 2.7.6 paired comparison remain **NOT_RUN**.

When an M128 color change reaches the held renderer but cannot commit, the
[original color presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java)
updates the label only on success; its [caller](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
dismisses the palette, not the underlying profile. The recovery path now returns to
the prior M122 visit only after the still-current **previous** role presents a
fresh frame. It retains the committed color, viewport and restored renderer's reset
action, without a color-success callback or an additional write. A lost frame,
covered visit or replaced role cannot reopen the profile. This is a source-based
navigation correction, not an installed comparison or a recovered service.

### Return to My Assistant after changing a voice

**PROVISIONAL #11/#33, M128 → M122 → Voice.** The original
[voice prompt](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L473-L511)
keeps the checked row separate from OK. For an already installed package,
its [presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L372-L422)
updates the same M122 profile after confirmation. It does not finish
that profile.

The maintained dedicated page still temporarily leaves M122 to prove the
qualified package on its own held type-1 frame. After that exact frame
commits, only the originating profile can reopen, with the newly committed
voice language, level or form of address and its prior reading position.
Settings reset belongs to the new role view, and the chooser is not
restored. Back or a covered picker before handoff, a stale or replaced
proof, a refused commit, a covered window or a newer profile cannot
reopen the old route. The ordinary Home voice flow, Color return,
outfit cue, approved content, and speech policy are unchanged.

The [foreground controls](../../tests/ci/test_classic_foreground_page.py)
reproduce a successful write with no return on the previous code. Each
of the three voice axes now commits once and returns once; covered,
replaced, superseded and refused cases return zero times. The
[native profile probe](../../tests/ci/test_my_assistant_entry.py)
checks the fresh displayed value, clamped scroll, Back, a current
M128 reset and the unchanged ordinary Home route. These checks use
synthetic package/Android seams, not original recordings, installed
navigation or a paired official 2.7.6 comparison.

### Return to My Assistant or Assistant Settings after a cover

**PROVISIONAL #11/#33, M128 → M122 → M123.** The original
[Assistant page](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java#L96)
opens My Assistant as a separate Activity. Its
[Settings row](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L237)
opens another Activity. A temporary app cover does not finish either route.
The [L3 manifest](../../archived/decoded/AndroidManifest.xml#L122-L130)
requests portrait for these activities and finish-on-task-launch for
the two children; that does not establish the original behavior on
configuration changes, task relaunch or process death.
The maintained dialogs already returned after an ordinary cover, but
discarded the last step when a configuration destroyed their M128 owner.

The same running M128 visit retains the last profile/Settings step while
away. It closes the old native dialogs and retires their
controls/requests as before. On a focused return to its exact attached
page, it creates a fresh My Assistant dialog from the current source.
If the last top-level step was Settings, its fresh parent must first
gain its own focus. Back then returns to that parent. This does not
require a role or enable an unavailable action.

The original [Settings list](../../archived/decoded/smali_classes3/def/bis.smali#L670-L747)
is mounted when the view is created; ordinary app cover leaves its viewport
in the existing Activity. The reconstructed M123 also returns to the last
visible vertical offset after a cover in the same M128 instance and on the
same surface, including the stock page with no role. The new Settings
window applies the offset at its first laid-out draw, clamped to its own
bounds. A second cover before that draw does not reset the bookmark. Back,
an explicit new visit does not carry the offset.
The character profile keeps its own visible row in the same visit, including
when Settings was open above it. The [donor profile Activity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
retains its own layout on an ordinary application cover. The reconstructed
dialog keeps only its vertical offset across that cover, clamps it after
the replacement is laid out, and discards it for an explicit new entry,
another surface or configuration recreation. No focus target, chooser state
or role capability is carried. This behavior is verified on the host Java
route; device and official paired return remain untested.

The original [M123](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java)
and [M126](../../reference/source/com/mimikko/servant/function/setting/ServantNoticeSettingActivity.java)
create their fragments only on an initial Activity creation. The
[preference fragment](../../archived/decoded/smali_classes3/def/bis.smali#L670-L747)
creates a LinearLayoutManager for the [stable list ID](../../archived/decoded/res/layout/ki.xml).
The archived [FragmentManager](../../reference/source/android/support/v4/app/FragmentManagerImpl.java)
saves the view hierarchy; [Fragment](../../reference/source/android/support/v4/app/Fragment.java)
restores it. The [RecyclerView](../../reference/source/android/support/v7/widget/RecyclerView.java)
delegates saved layout state to its [LinearLayoutManager](../../reference/source/android/support/v7/widget/LinearLayoutManager.java),
which keeps the row anchor and offset. This is static evidence for list
position restoration, not an observed official configuration replay.

For a system configuration recreation, the old M128 Activity passes
the step and task ID to its own replacement through Android's
process-local nonconfiguration instance. M123/M126 also retain only
their read-only offsets, scoped to the existing offer and committed
role identifier (or the stock role-free page). The replacement consumes
them once for the matching task, offer and role after fresh surface
focus, then reclamps each on the fresh child layout. A second recreation
before focus may retain that same pending bookmark only when the
intermediate Activity positively matches its scope. A foreign offer
or definitively changed role at receipt discards its offsets; an
unresolved role may resolve before focus but cannot forward the
offsets through another configuration before it matches. The destination
alone remains transferable. An unqualified offer cannot restore these
offsets. Absolute offsets approximate the original row-anchor state;
changed font and layout behavior remain
unverified. No intent extra, saved-instance state, preference or static
map stores the reading position or step. Old dialog ownership
is retired, and reopening reads the new profile and reset eligibility.
The ordinary no-renderer page can still open this route, without role
actions becoming available.

[M126](companion-audio-settings.md#returning-to-m126-inside-the-dedicated-assistant)
has its own nested navigation step; [Exchange rules](#return-to-exchange-rules-after-cover)
belongs only to the same existing surface. Outfit drafts and pending voice
requests are not replayed. A [passive checked voice identity](#keep-a-passive-voice-check-across-the-same-activity-cover)
may be remembered separately for an explicit reopen of its original row.
Exit, a different task, a cold launch or process restoration cannot replay
a bookmark. Nothing in the reading-position bookmarks carries a role binding,
capability or provider token or admits a renderer. If Settings returns before its
current M128 view has proved a frame, Reset reports that it is
unavailable. Back through My Assistant to the tabs and an explicit
reopen after a proved frame restores the qualified control. An M128
reset never updates Home placement.

[Host Activity](../../tests/ci/test_floating_assistant_entry.py) and
[real route](../../tests/ci/test_my_assistant_entry.py) controls cover
ordinary and delayed focus orders, exactly one restored Settings owner,
Back, stale changes, repeated cover and fresh visits with no role. The
Settings viewport probe covers a clamped return, two delayed windows,
observer transfer on attachment and a fresh or different surface. The
Activity probe exercises both child steps after an old-owner teardown and
checks consumed, cross-task, exit and cold bookmarks. Installed Android
configuration/focus dispatch and paired 2.7.6 remain **NOT_RUN**.

### Return to Exchange rules after cover

**PROVISIONAL #11/#33; M128 → M122 → Exchange rules.** The original
[MyServantActivity Rules handler](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L690-L709)
opens a local informational dialog with one acknowledgment in the existing
profile Activity. The [raw dialog](../../archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali#L376)
is stored by that Activity. [Its normal resume](../../archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali#L2952-L2966)
refreshes the presenter rather than dismissing the Rules. This establishes
the surviving local modal on an ordinary cover without destroying or
relaunching the Activity, not restoration across Android recreation.

Previously an ordinary cover of the dedicated Assistant reduced Rules to
its underlying M122 profile. The maintained M128 visit now records only
that Rules was open and the existing profile offset. Both old dialogs
close on pause. The same attached surface restores one fresh Rules
dialog after its fresh M122 parent gains focus. Another cover while
waiting for parent focus keeps the step; Back dismisses only Rules, and
a child already dismissed by the user is not reopened by a late callback
or cover. Explicit disposal, a fresh visit, a different surface and
configuration recreation do not carry the modal. This change also works
without an admitted role; ordinary Home, exchange eligibility, displayed
rules, preferences and reward accounting are unchanged.

[Host route checks](../../tests/ci/test_my_assistant_entry.py) observe the
old PROFILE result and the new RULES result on the same no-asset route,
then exercise bounded profile scroll, exact focus, repeat cover, stale
callbacks, newer navigation and no state writes. Installed Android
window/navigation behavior and paired official 2.7.6 are **NOT_RUN**.

### Pending installed role change inside the dedicated Assistant

**PROVISIONAL #11/#33; M128 → M122 → M124.** The
[dedicated Assistant](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
opens the same My Assistant route, whose original
[installed-role presenter](../../reference/source/com/mimikko/servant/function/choose/b.java)
shows a loading prompt when switching. The maintained, already-qualified
foreground visit now uses the same native preparation status as Home.
Back retires the exact pending request while the current profile remains.
A current failed or timed-out attempt can be retried in that chooser;
closed or covered controls cannot send a late result or failure toast.
Only a successfully staged choice in the focused chooser leaves its
exact profile and proceeds to the existing type-1 held first-frame gate.
An accepted handoff can still report a failure after the picker closes.

The [M128 owner host probe](../../tests/ci/test_classic_foreground_page.py)
drives the production foreground actions with controllable worker and
window peers. The [shared native chooser host](../../tests/ci/test_classic_role_chooser.py)
checks its visible pending control and Back implementation. No Home
policy, role data/receipt, voice or appearance chooser is changed.
Android original frame, playback and paired 2.7.6 are **NOT_RUN**.

### Return to the installed-assistant roster after a handed-off role failure

**PROVISIONAL #11/#33, M128 → M122 → M124.** The original
[installed-role presenter](../../reference/source/com/mimikko/servant/function/choose/b.java)
reports a failed role switch in `f(ServantItemModel)`, updates the failed
row's service status and refreshes the existing roster via `akl()`.
The [chooser](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java)
updates its adapter and dismisses the loading dialog, not the Activity.
This is evidence for keeping the roster available on failure; the donor
does not use the reconstruction's held-frame trial or its failure deadline.

A genuine refusal of the durable selection, a candidate renderer failure,
or a selection/frame deadline after an exact owned handoff now requires a
fresh unmasked frame from the previous committed role before reopening
its previous M122 and M124. The roster opens at its saved, clamped reading
position only after the fresh M122 gains focus. Its rows read only the
current installed catalog and committed choice, not the rejected trial.
Back returns to the still-committed profile at its saved reading position.
No server status, download, replacement content, selection write, success
announcement, or automatic retry is synthesized. A failure before handoff
continues to leave the live chooser in control as before.

The same exact selection epoch fences both initial recovery capture and
the posted return. Superseded, covered, retired, changed-binding and
unproved windows cannot reopen the roster. The original Home return and
voice/outfit/color paths remain separate. The existing Reset action, if
available, must be obtained from the newly shown old-role window.

The [foreground transaction host](../../tests/ci/test_classic_foreground_page.py)
observed zero selection writes and zero roster returns on the exact
parent's refused trial. The candidate covers six genuine failure variants
and twelve rejected successor/owner/frame variants, using the actual
Readiness transaction state. The [native profile route](../../tests/ci/test_my_assistant_entry.py)
covers the previous role label, fresh focus/scroll, Back, one-shot return
and ordinary Home denial. Installed original role rendering, audio and
paired official 2.7.6 are **NOT_RUN**.

### Return to the passive installed-assistant roster after an ordinary cover

The original [M124 Activity](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java)
mounts the roster once and dismisses its dialog on destruction. It has no separate pause/stop
handler that discards the list. Its [manifest](../../archived/decoded/AndroidManifest.xml)
specifies finish on task relaunch, so this is static support for retaining the viewport of the
existing Activity only, not replay after task relaunch or recreation.

A same-instance M128 cover now remembers only the open, passive M124 viewport. It closes
the old dialogs and still cancels any in-flight preparation. On return it leaves M128
uncovered until the exact current role supplies its own frame, then opens M122 and
recreates M124 after the profile gains focus. A failed, timed-out or replaced role falls
back to M122; an explicit tab, Back, a new surface or recreation cannot replay the
roster. This never saves a selection, retains old controls, or restores a pending trial.

The [profile](../../tests/ci/test_my_assistant_entry.py),
[Activity](../../tests/ci/test_floating_assistant_entry.py) and
[foreground owner](../../tests/ci/test_classic_foreground_page.py) JVM probes cover the
previous collapse to M122, passive-only capture, fresh proof/focus, viewport and old
callbacks, timeout, revoked selection, a further cover and explicit tab changes.
Installed Android task/focus dispatch and paired 2.7.6 are **NOT_RUN**.

### Keep a passive voice check across the same Activity cover

**PROVISIONAL #11/#33, M128 → M122.** The original
[voice dialog](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
creates a `bgh` holding the checked row; its row listener changes only that
identity, while the positive button dispatches the corresponding
`VoicePackageInfo` through presenter `d` or `e`. Dialog dismissal clears
the original references. Its
[onResume implementation](../../archived/decoded/smali_classes2/com/mimikko/servant/function/myservant/MyServantActivity.smali)
delegates to the presenter without dismissing the dialog. This is evidence
for a surviving passive choice on the same Activity, not for resuming an
apply request or a different installed package.

The maintained dedicated route still closes the original modal on ordinary
cover and returns to the same M122 profile after the current role proves
its fresh frame. Only when the user explicitly reopens the original Language,
Level or Form of Address row may the same installed package be checked.
The temporary identity has no renderer lease, request, write, cue or action.
The exact foreground visit and unchanged snapshot, same surface, axis,
binding and installed package must all agree; labels and list indices are
not the identity. Fresh OK remains required to begin the existing selection
transaction. Choosing the committed row then OK or Cancel makes no write.
A pending or already attempted apply (including a refusal), removed/replaced
package, foreign axis/role/visit, stale dialog, another tab, manual profile
visit, or task recreation never replays the bookmark. The repeated
cover refinement retains the still-unopened temporary check only across
successive ordinary covers of that same attached committed Activity and
independently proved role. The L3 [single-choice dialog](../../reference/source/def/PromptDialog.java)
and [controller](../../reference/source/def/PromptDialogController.java)
retain the row callback's local selection without dismissal; the
[base Activity lifecycle](../../reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity.java)
does not dismiss it on pause/resume. The maintained route revalidates its
exact installed package at every restore and forward. An observed foreign
snapshot, recreated/rebound visit, actual detach, failed source or new
selection irreversibly invalidates the temporary identity, even if the old
source is later restored. Nothing opens or applies until the user's fresh
explicit choice. The in-memory token is consumed once; configuration/task
state contains no checked package. M122's temporary dialog handoff is a local
adaptation: unlike the donor's existing modal, the candidate does not
automatically reopen the voice picker.

The [actual native chooser host](../../tests/ci/test_classic_voice_chooser.py)
reproduced the committed check replacing the pending check on all three
axes at exact parent `8bfa8d55` with no selection requests. The historical
single-cover tranche passed 124 chooser, 18 foreground and 27 profile
controls. The [Activity host](../../tests/ci/test_floating_assistant_entry.py)
checks deferred fresh-frame routing, unavailable frame, another explicit
tab and task recreation using the actual Activity source.

The [repeat-cover test-first run](https://github.com/Mustayot/Mimikko/actions/runs/52780431296/job/163367642943)
against the unchanged implementation at `76f1814` produced
`M122_VOICE_REPEAT LANGUAGE cover=0 destination=PROFILE` and failed the
expected same-owner repeat-cover assertion. The [exact corrected candidate
`cbf64e3` host run](https://github.com/Mustayot/Mimikko/actions/runs/52782102907/job/163373355593)
passed Repository integrity (629 tests, one skip): 139 native chooser
controls, 45 actual [foreground provider](../../tests/ci/test_classic_foreground_page.py)
passive cases and all 39 [native profile](../../tests/ci/test_my_assistant_entry.py)
owner paths, including two successive covers per axis and the corresponding
retired-scope controls. The foreground log records retained exact identity
only for the same admitted visit and valid repeat covers, with zero writes.
The native profile checks the expected repeat-cover and retired-scope
destinations for all three axes without automatically opening the picker.
The provider and chooser controls reject observed source/detach cycles,
removal/replacement, attempted preparation and stale callbacks, and require
a fresh explicit OK before the existing trial may begin. These are synthetic platform-signature and source-path host
tests, not Android lifecycle observations. Actual original role media,
installed focus, audio, native role rendering and paired official 2.7.6
remain **NOT_RUN**.

### Recover the same profile if an installed voice cannot apply

**PROVISIONAL #11/#33, M128 → M122.** The original
[voice picker](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L473-L511)
and [presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L374-L422)
operate on the existing profile. Processing or unavailable installed choices
do not apply a different stored voice there. The local held-window failure
is specific to this reconstruction; donor code does not define timing for it.

If an already handed-off Language, Level or Form of Address trial refuses
its save, reaches the selection or frame deadline, or loses its candidate renderer,
the previous committed role must prove a fresh frame before the same M122
profile can return. It shows the prior voice at the saved reading position
and gets Reset from the recovered role window, not the failed trial. This
does not write again, report success, retry the choice, or reopen a picker.
Cancel and failures before handoff retain their existing picker paths.
Only a transaction aborted by its actual deadline can return through that
path. Readiness retires a superseded transaction synchronously, even if a
held-frame or renderer-failure callback runs before its posted abort notice.
A successor also invalidates an already queued profile return. Covered,
replaced and retired visits cannot reopen.

The [foreground owner replay](../../tests/ci/test_classic_foreground_page.py)
reproduced zero writes but also zero profile returns after refusing a voice
save. Its 39 cases use the real Readiness state for all three voice axes,
including native failure and held-frame delivery before the abort notice,
a successor after fresh proof, genuine deadline and refusal, cover and stale
bindings. The [M122 route host](../../tests/ci/test_my_assistant_entry.py)
checks the actual profile's old labels, clamped scroll, fresh Reset, Back
and stale ownership. Installed audio, pixels and paired official 2.7.6
remain **NOT_RUN**.

### Keep an explicit voice change in its picker while preparing

**PROVISIONAL #11/#33; M128 → M122.** The [original voice picker](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
checks a selection before its explicit OK and attaches verifying or
processing labels to package rows. The [presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java)
refuses a voice choice that is still processing. The maintained hot visit
uses that status behavior for its own local preparation; it does not
recreate the account, download or original verification path.

On **Voice language**, **Voice level** or **Form of address**, OK on a
different already-qualified choice keeps the exact picker and its M122
parent open. The chosen row stays checked, the confirmation says
**Preparing…**, and no further choice can start until the request exits.
Back or Cancel retires the request and keeps the old voice. A failed
attempt in the focused picker restores OK for retry without forcing a
new profile visit; covered or retired results cannot produce a toast or
advance the page. Only the current focused prepared choice returns to
M128, with the same held type-1 frame and existing selection gates still
required to commit. Home's voice picker and both existing role-chooser
behaviors are unchanged.

The [native picker probe](../../tests/ci/test_classic_voice_chooser.py)
drives production clicked, pending, canceled and retry controls. The
[hot owner probe](../../tests/ci/test_classic_foreground_page.py) drives
all three exact axes through Back, delayed completion, focus, failed
staging and held-frame commit with synthetic workers. Neither includes
real original media, rendered Android output, audibility, or official
2.7.6 comparison.

## Keep the same role's action priority across a foreground handoff

**PROVISIONAL #11/#33, P1 ↔ M128.** The L3
[ServantControllerService](../../reference/source/com/mimikko/servant/service/ServantControllerService.java)
retains current priority, the elapsed cutoff and the selected order's
`needPlaySound` bit on the controller. Pausing changes the live client, not
those fields. The next client can replace a still-audible order only with a
higher priority or at its elapsed deadline; a different client can preempt
a silent order. `cM` separately schedules the next idle after the duration
plus 10 ms. This is source evidence, not observed 2.7.6 onset timing.

On the maintained warm Home/Assistant route, sessions built by the same
qualified original pack now share only this admission decision. A new
client gets neither the old recording nor its body, lips, window or
readiness. If the old decision alone denies the visible client's initial
idle, the still-owning session can retry idle once at the original cutoff
plus 10 ms. Its own stronger action, retirement, or a newer shared decision
invalidates that deferred work. It does not retry a missing row, persist
history beyond the pack or affect a separately prepared or non-L3 role.
The local port measures this cutoff from its existing accepted dispatch;
it does not import the donor's separate controller lifetime or exact
graphics-to-service delivery latency.

The [host route](../../tests/ci/test_classic_home_return_order.py) uses the
production session construction, action selection, performer and face hit
with synthetic output and manual elapsed time. On the original main a new
Assistant immediately requested idle body and speech during a still-live
audible Home tap. The focused regression checks the inclusive deadline,
quiet and higher-priority replacement, deferred idle, retired callbacks,
and separate pack and non-L3 isolation. Original audio, real Android
presentation and official paired 2.7.6 remain **NOT_RUN**.

### Keep the original M128 client identity through an ordinary cover

**PROVISIONAL #11/#33, M128.** The original [Activity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
creates its [ServantViewPresenter](../../reference/source/def/ServantViewPresenter.java)
and manager once, and stops/resumes that same manager on ordinary Activity
cover. The [manager](../../reference/source/def/ServantManager.java) gets
its client ID once from the [provider](../../reference/source/com/mimikko/servant/provider/ServantProvider.java),
which increments its generated-view ID; view type is not that identity.
The [controller](../../reference/source/com/mimikko/servant/service/ServantControllerService.java)
records the delivered client ID and admits an unexpired silent order's
replacement only for a different live client or a higher priority (or
after the inclusive deadline). An ordinary same-manager cover is not a
different client.

The reconstruction releases each covered M128 renderer, session and audio
owner as before. Only its inert, in-process manager comparison identity
now remains the same across eligible mounts inside that exact Activity.
For a shared exact original pack, the previous unexpired silent order no
longer loses its priority just because the same visible visit acquired a
new native renderer. An equal or lower priority remains fenced until the
cutoff; the deferred idle still waits until the cutoff plus 10 ms. A
higher priority or genuine different client can take its existing
source-backed opportunity. Audible-order admission is unchanged. A new
Activity or configuration replacement receives a distinct comparison
identity even when it still shares the same pack's unexpired admission.
Unrelated packs and non-L3 sessions retain their separate admission.

This identity contains no reference to a model, role binding, window,
permission or player. Each mount still has its own physical ownership
and must prove its own frame. Retired callbacks cannot extend the old
order or invoke its audio, body, lip or input. The ordinary Home path and
the existing Home/M128 cross-client admission behavior remain unchanged.
No background action, service ID allocation, process persistence or
server behavior is reproduced.

The [actual session and performer host](../../tests/ci/test_classic_home_return_order.py)
reproduced early idle after an unexpired silent order in a same-manager
return. Candidate controls cover silent/audible orders, lower, equal and
higher priority, the inclusive elapsed deadline, deferred idle, distinct
manager and pack identities, and the retired frame/idle callbacks.
The [foreground owner host](../../tests/ci/test_classic_foreground_page.py)
checks same-Activity recreation of the native window and a new logical
identity on Activity configuration replacement, with fresh frame proof.
These are local admission and lifecycle observations; installed Android
drawing, audio and paired official 2.7.6 remain **NOT_RUN**.

## Nighttime continuity from Home to Assistant

**PROVISIONAL #11/#33.** In L3,
[ServantControllerService](../../reference/source/com/mimikko/servant/service/ServantControllerService.java)
keeps its elapsed-time observation (diI) on the service, not on the visible
client. A resume goes through ayw; past 20 seconds it requests sleep_idle
rather than restarting sleeping. A nighttime tap redirected to awake
updates the observation before looking up an order, even if the role has
no matching order. Daytime idle clears it.

The admitted Home and M128 renderers consult the one process-local L3
controller observation. The donor dispatches [appearance/color reloads
through the same controller](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L1968);
neither reload branch rewrites the observation. The maintained selection
still uses independent qualified packs, but a successful wardrobe or
voice-profile reload within the live local controller no longer restarts
the 20-second sleep interval. This includes returning to the previously
selected look. The donor evidence covers reload within the same service
instance only; it does not establish behavior when Android destroys and
recreates that service within the same process. This port's observation
lives for the app process. New processes and non-L3 fixtures start
separately; no value is persisted or restored from a historical account.

The shared state contains only elapsed timing. It retains no media, frames,
pose, scheduled work or window references. The existing held-frame,
visibility, gesture, muted-speech and first-visible Home cue gates still
apply, and each binding selects only its existing original action rows.
Missing or stale inputs cannot add an action, and no background schedule or
new readiness is granted.

The [M128 foreground probe](../../tests/ci/test_classic_foreground_page.py)
runs the exact owner, and requires a fresh frame on child return and on a
new M128 offer. The [scheduler probe](../../tests/ci/test_classic_home_return_order.py)
runs the actual hit, action selection and session with a manual clock: Home
→ M128 → Home across wake and the 19,999/20,000 ms boundary, then a
different admitted pack and a return to the old look. It also verifies
a held day-time replacement cannot clear the live history, a non-L3
fixture's wake remains isolated, stale callbacks cannot overwrite the
observation, muted touch speech keeps the body/lip commands, and a live
daytime idle clears the observation. Original motion/audio, installed
Android paging and paired 2.7.6 are **NOT_RUN**.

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

### Use Android's own tap threshold on the direct page

The donor's confirmation reads the last ordinary touch position; it does
not apply another distance threshold. For example, Android 9's
[GestureDetector](https://android.googlesource.com/platform/frameworks/base/+/refs/tags/android-9.0.0_r1/core/java/android/view/GestureDetector.java#609)
truncates each displacement before testing squared distance. A motion of
8.75 pixels with an 8-pixel slop can still be confirmed. A second test using
floating-point distance suppressed that valid tap on the maintained page.

The qualified M128 page now retains that last sample when Android reports a
single-tap lift, and submits no action until Android confirms. A rejected
drag or hold leaves no pending tap to hide the accessibility action. A consumed
flick, cancellation, a disabled touch or a retired window cannot enter via
confirmation. Home's Workspace filter and the separately reviewed playback
probe retain their existing gesture criteria. The [production-method host
replay](../../tests/ci/test_classic_foreground_input.py) passed on synthetic
Android events; recognition and visible/audible response on an installed
role, and paired 2.7.6 comparison, are **NOT_RUN**.

## Activate the existing face reaction without a touch coordinate

**PROVISIONAL #11/#33; maintained accessibility adaptation.** The donor
[confirmed tap](../../reference/source/com/mimikko/live2d/view/Live2dView.java)
uses the [current model hit](../../reference/source/com/mimikko/live2d/view/a.java)
and its first matching region. It does not establish a donor TalkBack
action. On the maintained M128 page, the live qualified figure can
expose a named **Tap the companion’s face** action. The existing
character visibility, ordinary input, touch setting, focus and playback
gates still apply. Home and the separate engineering playback probe do
not receive this action.

The candidate uses only the center of a nondegenerate current
`tap_face` rectangle. It projects that known model point through the
same frame’s transform and verifies it by the same first-hit rule.
A clipped, missing, singular or shadowed target yields no action; it
never guesses a point or falls back to a different reaction. Activation
consumes its own offered window lease and takes a fresh current pose
before dispatch. A changed or retired window needs a fresh offer.
If the pose changes again before normal dispatch, the point still
must resolve to the named face action. An accepted dispatch is not a
claim of rendered motion or audible speech.

The [foreground input probe](../../tests/ci/test_classic_foreground_input.py)
runs the actual node and dispatch methods plus their ordinary geometry
and gesture classes. It checks moved poses, first-hit overlap, old
windows, covered/masked/touch-off views, consumed actions and unmodified
Home input using Android and playback doubles. Installed screen reader,
visible original geometry, audio and paired 2.7.6 are **NOT_RUN**.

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

### Flick after lifting one finger from a placement gesture

[Verified, L3 static] [Live2dView.onTouchEvent](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali#L1014)
routes an unlocked pair's MOVE to placement, the two-pointer lift to the
matrix save, and a later one-pointer MOVE to [A](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali#L219).
[TouchManager.h/A and Zb–Ze](../../archived/decoded/smali_classes3/def/aul.smali)
retain the original DOWN point and unconsumed crossing across these
moves. The first surviving-pointer MOVE strictly beyond 100 physical
pixels tests that original point against the current drawn geometry.
A first miss still consumes the crossing; neither lift runs this test.

[Provisional] A qualified direct M128 view keeps the follow-through only
when its placement owner accepts the pair. The valid surviving pointer
can reach the existing flick once. Bad or canceled pointers, touch-off
DOWN, a spent crossing, a retired window and stale events grant no new
reaction. A pair cannot arm a tap or hold. Home keeps its Workspace
arbitration. No placement persistence, settings, action table, media
or readiness changes.

The [host replay](../../tests/ci/test_classic_foreground_input.py)
compares the donor TouchManager state and runs the maintained input,
placement, position write and hit path against synthetic events and
poses. It covers the strict boundary, prior hits and misses, old raw
cancellation, palm rejection, touch-off and window replacement. Installed
Android gestures, rendered reactions, sound and paired official 2.7.6
are **NOT_RUN**.

### Keep the same placement pair through extra contacts

[Verified, L3 static] [Live2dView.onTouchEvent](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali#L1014)
routes only two-contact MOVE to the [placement handler](../../reference/source/com/mimikko/live2d/view/Live2dView.java#L276).
A pointer lift saves only when that event still contains exactly two
contacts. Extra contacts do not replace the last valid samples in
[TouchManager](../../reference/source/def/TouchManager.java).

[Provisional] An extra finger previously canceled an in-progress M128
placement and visibly jumped the role back to its saved size and position.
Now the already owned pair keeps its last view and gaze while extra
fingers are down. Placement and gaze targets stay unchanged, with no save or new reaction
during that interval. After those fingers lift, the same pair can move from its
last valid samples or save once on its ordinary two-to-one lift. A
replacement of either original contact, cancellation, an unsupported or
changed tool, a policy change or a retired view still cancels placement.
A stylus explicitly pressed beside two already owned fingers is also
ignored until that same pen lifts. It never joins the pair or changes
the preview, and a substituted pen, missing lift, additional stylus or
palm-canceled sample retires the gesture. A normal two-to-one lift of the
original fingers can still save the restored pose once after the pen leaves. Home's
native workspace routing and the existing locked-page follow-through
are unchanged.

The [focused host comparison](../../tests/ci/test_classic_foreground_input.py)
runs the L3 touch callback and TouchManager alongside the actual maintained
input and placement paths. It reproduced a rollback from scale 1.0618706 to
1.0 on the old candidate, and checks ordered and reordered contacts,
three and four fingers, an explicitly ignored spare stylus, no-MOVE
lift, lock, exact touch ownership and the existing one-write placement. Installed Android touch, displayed
role and paired official 2.7.6 remain **NOT_RUN**.

### Place the dedicated role with a stylus and a finger

**PROVISIONAL M128/#11/#33.** The L3
[view callback](../../archived/decoded/smali/com/mimikko/live2d/view/Live2dView.smali#L1014-L1222)
uses the reported contact count and position lock to route paired MOVE to
`h`, two-contact lift to the existing matrix save, and the next one-contact
MOVE to `A`. It does not check either contact's tool type. The
[Java reading aid](../../reference/source/com/mimikko/live2d/view/Live2dView.java#L109-L148)
and [TouchManager](../../reference/source/def/TouchManager.java#L46-L87)
show the same movement inputs. This is static L3 evidence, not proof that
a particular official device emits a mixed-tool stream.

A qualified direct M128 stage now accepts a stylus and a finger as one
ordinary placement pair, whichever contact came first. The tracking-only
pair under the position lock still cannot change or save the view. After a
valid lift, the identified surviving contact can keep looking and reach
the existing one-shot flick; it cannot earn a tap or hold. Each owned
contact retains its reported tool and pointer ID. A canceled lift or
lost/changed contact cannot save an uncommitted preview. Additional
fingers leave the owned pair at its last sample; another stylus cannot
enter a mixed pair's already occupied tool role. A different window or
revoked input owner cannot inherit it. Android's
[palm cancellation](https://developer.android.com/develop/ui/views/touch-and-input/stylus-input/advanced-stylus-features)
still retires the stream. Home remains finger-only for Workspace placement.
No new input permission, position slot, renderer, or action is introduced.

The [focused host replay](../../tests/ci/test_classic_foreground_input.py)
runs the archived touch callback and TouchManager alongside maintained
placement and input. In both contact orders and with either pointer
surviving, donor scale and save were `1.0618706` and one; the predecessor
stayed at `1.0`, with no save or follow-through. The current path matches
the donor scale, saves once, and keeps the surviving look and strict
100-pixel flick boundary. Synthetic controls check touch-off, lock,
reordered contacts, extra fingers, rejected tools, identity changes,
palm and window cancellation, and Home rejection. Installed hardware
tool delivery, actual role pixels or audio, and paired official 2.7.6 are
**NOT_RUN**.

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
or retired roles do not receive a foreground write or a success message.
An Activity pause retires the captured action even if the same role
later proves another frame. M128 only changes the exact type-1 slot;
it cannot fall back to the separate Home reset. The Home-origin reset
keeps its existing scope, and the foreground never transfers an appearance
chooser or renderer. Host controls verify the actual callback path, covered and
stale owners, authored numeric-matrix controls and cold readback. Installed
Android windows, frame output and official 2.7.6 parity remain **NOT_RUN**.

### Returning to the completed reset acknowledgement

The [M123 settings fragment](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java)
runs the explicit reset before showing its acknowledgement. It clears the dialog on dismissal
and dismisses it on destruction, not on pause (L3). The maintained M128 route previously
reopened only Settings after an ordinary cover, even when the user had not dismissed that message.

On return to the same M128 surface, the focused Settings window now presents a fresh copy of
the receipt for that completed action. No reset capability, placement data or dialog is retained.
Back dismisses the message. A replacement surface, recreated Activity or a newly selected original
role returns only to Settings. The selection check uses the existing committed role, not a fresh
frame or a new reset callback; a temporary loss of readiness does not count as a replacement.
The [host route probe](../../tests/ci/test_my_assistant_entry.py) covers repeated cover and delayed
window focus, a new selection before and after mounting Settings, old callbacks, a refused later
reset and replacement owners. No additional reset or preference write occurred. Installed Android and paired official 2.7.6 are **NOT_RUN**.

## Initial idle belongs to the first shown page frame

[Verified, L3 static] [ServantPageActivity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
attaches the type-1 view and resumes its manager. [ServantManager.onResume](../../reference/source/def/ServantManager.java#L180-L190)
resumes the view before notifying the [controller](../../reference/source/com/mimikko/servant/service/ServantControllerService.java#L123-L128),
which starts the normal idle decision for its live client. This establishes
the owner transition, not the original time between pixels and sound.

[Provisional] The reconstruction's first held swap can be transparent.
It proves the M128 window but does not start its ordinary idle order.
The first unmasked native update for the exact current window now gives a
committed outfit its existing action opportunity, then permits idle if
nothing else owns the order. A replacement must supply its own update; a
queued idle cannot borrow a retired window's proof. Home's first-return
cue, ordinary action rules and audio re-seek policy are unchanged.

The [host replay](../../tests/ci/test_classic_home_return_order.py) previously
started idle on the transparent admission swap. The real scheduler now
waits through masking and window replacement, retains outfit before idle
and does not replay either from a duplicate update. Installed pixels,
sound, relative timing and official 2.7.6 comparison are **NOT_RUN**.

## Motion on the dedicated page

**PROVISIONAL M128 / #11.** [ServantPageActivity](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java) resumes its type-1 manager. The [manager](../../reference/source/com/mimikko/live2d/view/a.java) creates and updates a normal [Live2dView](../../reference/source/com/mimikko/live2d/view/Live2dView.java): it consumes the shake score, sends the named action and passes filtered motion to the character. This is view input, not a Home return or power broadcast.

The original [Live2dView resume callback](../../reference/source/com/mimikko/live2d/view/Live2dView.java#L169-L188) posts its accelerometer helper restart after 200 ms. The maintained type-1 view arms the same uptime interval on each new native presentation resume. It can open its own [motion input](../../experiments/classic-runtime/shake-input.md) only on a current, unmasked frame at or after the cutoff. A first eligible frame after the cutoff does not wait again, and an ordinary same-presentation native resize does not restart the interval. Home input and the separate battery, network, idle and speech paths keep their existing timing.

Tilt feeds only the dedicated renderer; a threshold crossing asks its existing action scheduler for the matching order. It does not confer an action, track, or audio lease. The same M123 shake-voice choice and master mute still govern sound. A covered or retired page still stops its subscription immediately and drops its pose; no delayed callback may acquire a sensor in the background. Neither missing sensors nor an unsupported page binding provides a substitute. This restores the donor's resume delay, not its delayed-stop policy.

The [host frame test](../../tests/ci/test_classic_home_return_order.py) uses a synthetic sensor subscription, actual shake-score/roll calculations and the actual action scheduler. It reproduces early sensor admission on the previous route and checks the 199/200 ms boundary, already-elapsed first frame, covered and held windows, retirement, a new resume, and the no-capability case. Integrated Android sensor delivery, visible model roll, original action/audio and paired official 2.7.6 comparison are **NOT_RUN**.
