# Companion voice settings

**PROVISIONAL M123 / #11.** On the existing companion section, the master
**Companion voice reminders** control is on when the saved mute bit is false.
Turning it off silences current figure audio and disables **Touch interaction
voice** without replacing that saved choice. While the master is on, the
interaction control gates speaker requests for new Home figure taps. Motion,
mouth timing and gestures continue. Re-enabling voice does not replay audio.
The control does not change system media volume. The independent setup preview
and the original-runtime boundary do not consume the new interaction choice.

[Verified, L3 static] The [M123 row builder and click handler](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85)
invert master mute, enable relevant subordinate rows when unmuted, and persist
each row independently. [Status defaults](../../reference/source/com/mimikko/servant/utils/f.java#L119)
are mute off and interaction voice on. [Wire keys](../../archived/decoded/smali_classes3/def/bep.smali)
identify the master and interaction preferences. [The controller](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L395)
checks master mute for speaker requests and checks the interaction choice for
a name containing `tap_`; the latter does not remove an available body or lip
track. The M123 slider is shake sensitivity, not volume. No reminder sources,
notices, career scheduler, original labels/layout or unsupported gestures are
being reproduced by this slice.

Existing local mute choices retain their meaning after upgrade: the UI now
shows the positive state, but the same negative bit is read and written.
[Host playback assertions](../../app/src/test/java/org/mimikko/launcher/companion/ReactionControllerTest.java)
verify that touch voice suppresses the speaker request while retaining mouth
and motion behavior, the current sound ends on master mute, and a later
permitted reaction can still speak. A matched check must reopen the settings
and Home, exercise both toggle orders, launch another app and return, inspect
sound onset/stop separately from motion and lips, and repeat with permitted
original content. L1 and Android M123 runtime: NOT_RUN.

## My Assistant profile and exchange

**PROVISIONAL M122 / #11 / #33.** The [L3 MyServant activity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L119) and [layout ax](../../archived/decoded/res/layout/ax.xml) put the current character, level and exchange rules above affection and energy, then the character/outfit/color/voice/settings data section. The [presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L155) refreshes the selection on resume and binds an empty `RewardInfo` for the logged-out branch; the [Smali](../../archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali#L4594) corroborates this. The original exchange guards sign-in before calling its service. The group order, 15dp bars and the rounded pink/blue [qa](../../archived/decoded/res/drawable/qa.xml)/[q9](../../archived/decoded/res/drawable/q9.xml) palette are recovered.

P9 and the existing Home shortcuts still open one owned My Assistant window. Its header reads a **committed original** profile from the existing Home binding, not a development bird, an unready candidate, or the separate historical geometry preview. Unavailable leaves the level and reward view hidden; the supported logged-out presentation of a current profile shows the original empty counters and the signed-out notice. Rules open a child that returns to the same window; exchange explains that the original account service is unavailable, makes no request and writes nothing. The rules describe the original service, not an implemented local credit formula. The pinned L1 `classes.dex` presenter `myservant/b.onResume()V → b(RewardInfo) → aye()V` initializes the signed-out level to 1. Without a service level description, it passes `Lv 1` to `MyServantActivity.jt(String)` in `classes2.dex`, which sets the header text. In this branch the footer resolves to `servant_not_login` (0x7f12041e), not `servant_no_network` (0x7f12041b). Exchange rejects the guest with `servant_go_to_login` (0x7f120406) before any request. The candidate projects these guest values only: no write to voice level, no account flow, and no progress awarded. Missing role evidence still leaves the header level and counters hidden. Existing wardrobe and Settings continue to use their current owning callbacks. The current profile refreshes when the attached parent has focus and neither owned child remains. On Settings or Rules dismissal this works in either order of focus restoration and the matching child callback (e.g., invalidating the binding while Settings is open cannot leave an old name or level). Clearing the parent also clears its Rules child.

[Targeted host controls](../../tests/ci/test_my_assistant_entry.py) exercise the M122 route, source-derived resource order, no unprepared or stale role values, read-only exchange, dialog return and detach. The layout is a native port, not a claim of installed visual parity; original avatar/artwork, authenticated progress totals, accrual/exchange, L1 behavior and Android comparison remain unimplemented or NOT_RUN as applicable. Compare P9/shortcut selection → M122 → Rules/Back → role/Settings → Home under a paired reference and an eligible original variant. Do not expose a vendor sign-in link to compensate for the missing service.

### Keep profile data when the desktop character is hidden

**PROVISIONAL #11/#33, P9 → M122 → M123.** The original
[M122 presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L497)
refreshes the selected role, appearance and voice values on resume. The
[Desktop display setting](../../reference/source/def/ServantViewProxy.java#L115-L176)
belongs to the desktop view, not that profile. On the maintained route,
hiding a previously admitted original from the desktop no longer blanks
its name, level or known outfit/color/voice values when returning to or
reopening My Assistant. This is a display-only projection; the desktop
still stops and Home's preparation and selection gates are unchanged.
An unproved, revoked, closed or replaced source cannot supply values; a
cold start without an admitted Home snapshot still shows unavailable.

The [native route host probe](../../tests/ci/test_my_assistant_entry.py)
drives actual M123 hide and M122 return/reopen with extracted Home
projection and gate methods, a synthetic admitted binding, and stale
owner controls. Installed Android windows, render/playback and paired
official 2.7.6 are **NOT_RUN**.

### Ordinary M122 screen and return

[Verified, L3 static] [BaseActivity.avr](../../reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity.java#L73)
inserts the common [db toolbar](../../archived/decoded/res/layout/db.xml) above
the content. [MyServantActivity.abY](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L119)
enables its navigation icon. [ax](../../archived/decoded/res/layout/ax.xml)
separates the information and data panels by 10dp. Original
[ListItem](../../reference/source/com/mimikko/common/ui/settinglist/ListItem.java#L49)
uses [h3](../../archived/decoded/res/layout/h3.xml), with separate label, value
and 16dp navigation marker.

[Provisional] The ordinary entry now has a fixed centered title and Back
before the scrollable panels. It keeps the same local Settings child and
return, source order and eligibility. The historical 42dp row and 22dp
exchange badge retain 48dp interactive targets in the maintained layout.
Values and labels can wrap independently; a read-only value has no active
navigation marker. No portrait substitute or donor artwork is introduced;
the platform Back icon and local colors are intentional approximations.
M123/M126, stored data, role eligibility and actions are unchanged.
Focused host checks compare the XML to the original toolbar, panel and
row hierarchy and exercise separated values, a visible read-only value,
fixed-toolbar exit, old-parent callbacks, and return from the same Settings
child. Existing reminder section and category order checks also pass.
Installed measurement, large text, RTL, and paired 2.7.6 are **NOT_RUN**.

The original full-height `ax` places account notice `abu` at the parent bottom,
outside both panels, and applies [q6](../../archived/decoded/res/drawable/q6.xml).
The maintained offline notice likewise stays below the scrolling profile. Its
wrapped height is reserved rather than painted over the Settings row. The pale
fill, one-pixel stroke, 4dp corners and 6dp padding follow the archived resources;
the darker text is retained; the Chinese message now follows the signed-out L1 branch.
This is a layout contract, not an installed measurement; it makes no change to
voice choices, reward state, account access, or writes.

## My assistant entry

[Verified, L3 static] The P9 [user-card presenter](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L192-L197) selects `/servant/my` directly or via a preparation page. [MyServantActivity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L238-L240) opens `/servant/settings`. The [M123 builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85-L126) places master, wardrobe, shake, interaction and battery in that order among the reminder choices. The provisional local path is **Service page → My assistant → Assistant settings**. The dialog and Home bind the same private M123 preferences. While attached, Home updates its audio controller when its shared preferences change; while mounted, the dialog reflects external edits without writing them back. Changing an option applies at once, Back returns to My assistant, and reopening shows the current values. Detaching the service page closes both dialogs; reattachment permits a new session, but not after terminal disposal. The preliminary preparation gate is omitted on this offline candidate path; there is no model selection, account, retry or server check.

The focused [host regression](../../tests/ci/test_my_assistant_entry.py) exercises the P9 route and exact controller against platform signatures: opening causes no writes, each user change reaches the current Home owner once, master mute gates entry to the touch choice without replacing it, returning and reopening retains the choice, external edits refresh both control pairs without extra writes, a delayed callback cannot let stale touch input bypass master mute, detach releases mounted dialogs, and stale controls cannot write or reopen after disposal. The exact shared preference binding was exercised with the route; Home’s attachment and playback callback source wiring was also checked. It does not emulate Android windows, state restoration or sound. In an isolated install, open the service card, change touch then master, Back twice, verify the existing Home settings, and cold-reopen both routes. Compare the original preparation branch, settings list, labels and Android focus separately. This route, native sound and the official 2.7.6 comparison are NOT_RUN. No new character data or original renderer is supplied.

The Assistant settings panel exposes those source-backed controls in the original relative order, with [app-launch voice](#native-home-app-launch-voice) before Unscheduled Reminders. A single mounted binding can save wardrobe, shake and battery preferences before a character is loaded; their defaults and master-mute behavior use the existing preferences read by the guarded playback paths. Targeted host controls verify each write, no eager writes, the mute race, Back, reopen and disposal. This is settings access, not confirmation that these reminders can play with an original character: playback and installed cold reopen are NOT_RUN. The [foreground network cue](#foreground-network-cue) now has its own input and switch; actual audible playback is NOT_RUN. Other app-launch origins, the shake sensitivity editor, and exact original visual styling remain outside the supported scope.


#### Settings from the visible profile

**PROVISIONAL #11/#33, P9 or M128 → M122 → M123.** The donor
[M122 profile](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
binds its Settings row in `acf`; `bh` opens the separate M123 Activity. In the
maintained dialog route an old click callback on the covered profile could
instead open Settings and retire the pending outfit/voice chooser. Settings
now requires its own attached, shown, enabled row in the focused profile
window. A click that arrives while the picker covers M122 leaves that exact
chooser in place. A fresh click from the visible profile opens the original
local Settings route; Back returns to the profile and neither step writes a
choice. The separate foreground bookmark still waits for the replacement
profile window to gain focus before restoring Settings.

[Host verification](../../tests/ci/test_my_assistant_entry.py) delivers a
queued click to the production route with window and chooser doubles. It
checks the covering picker, detached and hidden rows, a retired profile,
a fresh Settings click and Back. This protects the local dialog handoff;
actual Android dispatch, original playback and paired 2.7.6 are **NOT_RUN**.

### Native installed-assistant chooser (M124)

[Verified, L3 static] [ServantChooseActivity](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java)
enables Back in the [db toolbar](../../archived/decoded/res/layout/db.xml),
uses a vertical [bi list](../../archived/decoded/res/layout/bi.xml), and binds
the [gv row](../../archived/decoded/res/layout/gv.xml) with a 97dp height,
13sp name and separate 64dp status region. Its original title is `助手切换`
(`a2g`); statuses 0 and 1 are the installed choice and active state.
Other original status branches require their corresponding download or
extraction data and are not presented by this maintained local route.

[Provisional] From the existing eligible My Assistant → Current assistant
entry, M124 keeps a native Back toolbar visible while the source-ordered rows
scroll; the name and exact role status remain separate. Rows can grow for text
and keep a 48dp actionable status target. Neither opening nor Back changes
selection. Only a qualified nonactive row's explicit action requests the
existing owner and trial; the current ownership, first-frame acceptance
and durable rollback contracts are unchanged. No portrait, affinity,
progress, delete/download control, or synthetic installed choice is shown.

[Focused host controls](../../tests/ci/test_classic_role_chooser.py) check
the donor-shaped XML and exercise the exact chooser and roster/binding against
Android-signature peers: ordered duplicate labels with distinct role identity,
active and legacy single-role nonactions, stale/closed/foreign owners,
toolbar Back, failed compare, explicit private commit and reopen. Android UI
and accessibility, the actual Home first-frame transition and paired official
2.7.6 verification are **NOT_RUN** for this change.

#### Reopening with an unavailable non-current preference

**PROVISIONAL #11, M124 → cold reopen.** The original
[role chooser](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java)
binds installed status per role; the
[M122 presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L497)
loads the selected role independently. The local reviewed roster follows
that separation after a catalog update: if the active record still matches
its exact reviewed binding, retired preferences for other roles no longer
block opening the active character or the installed chooser. Such a record
does not appear as an installed choice or supply a loader. A still-installed
role whose last look is unavailable can use its own approved default when
explicitly selected through the existing first-frame transaction.

Read and Back do not write. Successful changes to other roles preserve
unavailable preferences, so a later reviewed catalog can recognize them
again. Only an explicit accepted replacement for that role updates its
record. A missing or invalid active binding or malformed store still fails
closed, with the same result as before. This is local catalog continuity,
not a claim about original server-side updates.

The [M124 host probe](../../tests/ci/test_classic_role_chooser.py) runs the
actual native chooser, roster and atomic private selection store with
authored data and Android signature peers. Installed first-frame, original
media and paired 2.7.6 remain **NOT_RUN**.

#### Pending installed role switch

**PROVISIONAL #11/#33, P9 → M122 → M124.** The original
[installed-role presenter](../../reference/source/com/mimikko/servant/function/choose/b.java)
shows a loading dialog before processing a selected installed role. The
maintained Home chooser now stays open while its exact selected role is
prepared. The chosen status says it is preparing; individual status
actions cannot start duplicate work. Back erases the pending request,
not the current role. Failure or timeout in the still-owned chooser
restores the available choices for another explicit try. A late worker
cannot use a closed or covered chooser to open Home.

Only a focused chooser with a current, successfully staged replacement
leaves through its existing My Assistant parent. The unchanged held Home
first-frame transaction still decides the final commit. The dedicated
M128 chooser, voice, appearance and stored selections are unchanged.
The [targeted host regression](../../tests/ci/test_classic_role_chooser.py)
includes the actual native chooser and Home preparation callbacks with
controlled worker and Android signatures. Android focus timing, rendered
frame, original audio and paired official 2.7.6 remain **NOT_RUN**.

#### Return to the ordinary roster after changing assistants

**PROVISIONAL #11/#33; P9 → M122 → M124.** The L3
[installed-role presenter](../../reference/source/com/mimikko/servant/function/choose/b.java#L173-L184)
changes the old and new [status rows](../../reference/source/com/mimikko/servant/function/choose/b.java#L237-L245)
and [refreshes the open roster](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java#L153-L156).
It does not finish that roster on a successful installed selection.
The maintained ordinary route previously committed the role but left
both the roster and My Assistant closed on Home.

The current, successful held Home frame now restores the original
Services profile and reopens its own roster after that profile regains
focus. The chooser reads the committed binding rather than reusing its
previous controls. Its former active row becomes selectable, the new
one says In use, and both reading positions are preserved and clamped
at layout. Back from the roster stays in the refreshed profile.
Canceled or stale results neither reopen nor confer authority
on another visit. A genuine failed handed-off installed choice instead
returns only through the old committed role's fresh frame, as described
below. The Home continuation passes no dedicated reset capability and
writes no second selection.

Before this change, the
[Home picker host](../../tests/ci/test_classic_role_chooser.py) observes
one durable write and no return after a valid flip to an installed role.
It now observes one write and one exact roster return, including
updated status rows, bounded scroll, and an old-role choice that can be
canceled without writing. Old preparation, abort and frame callbacks
cannot take that newer choice, and a refusal or covered frame before
commit keeps the previously selected role. [Native profile controls](../../tests/ci/test_my_assistant_entry.py)
also verify focus delay, Back and the previous profile bookmark. Installed
Android focus, original role media and paired official 2.7.6 are
**NOT_RUN**.

### Native outfit color prompt (M122)

**PROVISIONAL #11/#33.** [MyServantActivity](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
passes the current outfit's ordered color labels, swatches and checked index to
[PromptDialogController](../../reference/source/def/PromptDialogController.java).
The [ks checked row](../../archived/decoded/res/layout/ks.xml) has a leading
indicator and a tinted 14sp label. A pick requests the exact indexed color and
closes the original prompt; Cancel never requests a change.

The maintained [color prompt](../../app/src/main/java/org/mimikko/launcher/companion/ClassicWardrobeColorSheet.java)
now retains that single-choice structure, with native accessible checked rows,
source ordering and the committed appearance as the initial mark. Pale or
translucent colors instead use readable text plus an outlined color sample;
rows wrap and have 48dp minimum targets. A declined request restores the
committed mark rather than leaving a provisional check. Stale, unfocused or
detached prompts cannot request a choice. The existing Home receiver remains
the owner of trial, first-frame acceptance and persistence. No palette
inference, new artwork, download, account, or readiness state is added.

[Host controls](../../tests/ci/test_classic_wardrobe_color.py) exercise the
actual picker and Home callback with Android doubles, including duplicate
labels, recycled rows, denied and stale actions, and contrast fallbacks.
Installed touch, layout, accessibility, first-frame appearance and official
2.7.6 are NOT_RUN.

### Return to My Assistant after an ordinary Home color change

**PROVISIONAL #11/#33.** The original Services
[UserCardPresenter](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L192)
reaches the same `/servant/my` profile. The indexed
[Color callback](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L463)
dismisses only the color prompt. The
[presenter](../../archived/decoded/smali/com/mimikko/servant/function/myservant/b.smali#L2913)
updates the same M122 row only after the chosen color applies.

Ordinary Home must still briefly close its profile and settle the role page
for the existing held-frame and durable-write checks. Once that exact trial
commits, the same live Home visit returns to its bound Services page and
reopens My Assistant at the prior reading position, clamped after layout, with
the newly committed label. Back goes to Services. The initial chooser
dismissal and intentional snap still allow that return. Once the held Home
presentation has started, leaving the role page or losing Home window focus
retires the automatic return, even if a valid replacement frame later
commits the pending color. A retired page or selection cannot reopen an old
profile. No second trial or preference write is made by returning. This
does not change the direct wardrobe, M128 placement reset, or original
provider qualification. The visible Home handoff is a maintained adaptation,
not donor transition timing.

The [Home trial and commit host](../../tests/ci/test_classic_role_chooser.py)
observed one write and zero profile returns before the change, and one write
and one return after it. Leaving the started role page or covering its
window before the receipt previously returned once after a valid retry;
both now save once and return nowhere. The initial focus and snap handoff,
checked color, refused write, stale proof, and replaced Services controls
also run. The
[native profile host](../../tests/ci/test_my_assistant_entry.py) exercises the
new label, viewport and preserved ordinary Settings reset. Installed focus,
pixels, and paired official 2.7.6 are **NOT_RUN**.

### Recover the ordinary profile and roster after a failed Color or assistant selection

**PROVISIONAL #11/#33, P9 → M122/M124.** In the L3
[Color callback](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
the indexed choice dismisses only the prompt, and the
[profile presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java)
changes the color label only on a successful apply. The
[installed assistant presenter](../../reference/source/com/mimikko/servant/function/choose/b.java)
reports failure, updates the failed status and refreshes the existing roster
rather than finishing it. The maintained local installed-only roster cannot
infer server status, download or retry behavior from these methods.

A genuine native failure, deadline, deadline-on-frame or refused durable
write after the ordinary Home handoff waits for a fresh unmasked frame of
the previous committed role, the same selection epoch and the same live
Services profile owner. Color reopens the old profile label and reading
position without reopening the palette. The assistant choice also reopens
the passive roster after its profile gains focus, retaining the previous
committed In use/Select identities and clamped roster reading position.
Back cancels only any newer explicit request. No successful-selection cue,
second write, automatic retry, foreground reset capability or simulated
failed-server status is introduced. False or retired leases, covered
surfaces, changed owners/bindings, and competing selections cannot return.
Dedicated M128 handling is unchanged. This held-frame recovery is a local
adaptation, not a claim of the original navigation timing.

The [Home core host](../../tests/ci/test_classic_role_chooser.py) reproduced
zero writes and zero returns for all eight genuine failed handoffs on the
prior source (four modes for each route). The maintained selection host
passes 41 cases: eight genuine returns and 33 non-return controls,
including exact replacement-frame and stale-callback/feedback ownership.
Existing voice, outfit and roster controls remain covered.
The [native profile host](../../tests/ci/test_my_assistant_entry.py)
passes five failed Color controls and six ordinary failed-roster controls,
including late focus, stale callbacks, old label, owned profile/roster
offsets and dedicated-route rejection. Native Android, installed role
rendering, and paired official 2.7.6 are **NOT_RUN**.

### Return to My Assistant after changing an installed Home voice

**PROVISIONAL #11/#33, P9 → M122.** The original
[voice-select callback](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L473-L511)
dispatches the chosen installed package to the current profile.
The [presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L374-L422)
updates the existing level/language rows or the form of address without leaving M122.

The maintained Home still uses the existing temporary close and held role frame to
qualify the staged voice. A successful save now returns to the same bound
Services page and reopens the originating My Assistant profile at its previous
reading position, with the newly committed label. It no longer leaves the user
on the role desktop. This applies to the existing Language, Level and Form of
Address choices for prepared installed packages. Cancel, lost proof,
a different page or profile, and a newer selection cannot reopen the old
profile. Reopening makes no second write and does not borrow the dedicated
Assistant's reset control. No original download, voice audition or install
timing is inferred. Genuine handed-off failures have a separate return
described below.

The [Home host](../../tests/ci/test_classic_role_chooser.py) reproduces a successful
write with zero returns on the previous implementation. The [M122 host](../../tests/ci/test_my_assistant_entry.py)
checks refreshed labels, prior scroll, Back, and the original Home reset owner.
Installed Android windows, playback and the official 2.7.6 paired journey are **NOT_RUN**.

### Recover the ordinary profile after a failed installed Home voice

**PROVISIONAL #11/#33, P9 → M122.** The original
[voice confirmation](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java#L473-L511)
dispatches into the existing profile; the
[presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L374-L422)
does not apply an unavailable or processing package as a new voice.
The original does not have the maintained temporary Home/held-frame
transaction, so its exact failure timing is not inferred.

A genuine failed handed-off Language, Level or Form of Address selection
now waits for the previous committed role's next exact unmasked Home
frame. Only the still-current selection epoch and unchanged Services
profile owner can return to that profile at its saved, clamped reading
position. It reads the old committed label, does not reopen the picker or
report a successful selection, and continues to use the ordinary Home
Settings reset. A retired, false, covered, replaced or superseded result
cannot return. A rejected held-frame lease is not a selection failure and
does not report an error. Genuine native, deadline or persistence failures
retain their existing focused feedback. Before-handoff cancellation and
picker preparation remain scoped. No second selection write, voice audition,
background playback, grant, download or automatic retry is introduced.

The [Home host](../../tests/ci/test_classic_role_chooser.py) observed zero
writes and zero returns on the exact parent's refused installed voice.
The candidate exercises 69 failure/ownership cases over all three axes:
12 genuine failure returns and 57 non-return controls, including competing
role and outfit selections. The rollback
reuses the existing one-shot Home frame handoff, independent of outfit
cues. The [native profile host](../../tests/ci/test_my_assistant_entry.py)
checks 15 ordinary failure routes, including old labels, clamped scroll,
Back, and the ordinary Settings reset, and rejects the dedicated return
channel. Installed Android, original playback and paired 2.7.6 are
**NOT_RUN**.

### Return to the ordinary profile after a quiet outfit change

**PROVISIONAL #11/#33; P9 → M122 → M127.** The [L3 profile presenter](../../reference/source/com/mimikko/servant/function/myservant/b.java#L249-L259)
starts the outfit Activity over the same profile. The [installed Save branch](../../reference/source/com/mimikko/servant/function/appearance/b.java#L110-L119)
finishes its child and requests dress-up only after a successful changed
selection with that preference enabled. This is source evidence, not an
observed official 2.7.6 transition.

The ordinary Services profile borrows the existing held Home frame for a
durable outfit change. If the existing cue decision is quiet, the return
waits for the committed role's own unmasked renderer window. It restores
the same Services page and M122 reading position, reads the newly
committed outfit and retains Home's original reset path. Here quiet
means dress-up is off or the enabled request was not admitted; merely
muting an admitted order is not quiet. The enabled cue keeps its existing
Home opportunity. A missing row or higher-priority order does not strand
the user on Home. The choice is not resampled while waiting for paint;
a malformed setting does not qualify as quiet.
An unchanged Save still closes only the grid without writing. Cancel,
a new selection, a covered or retired window and a replaced profile do
not auto-return. A genuine apply failure after handoff has its
[separate previous-role return](#return-to-the-ordinary-profile-after-a-failed-outfit-change).
An offered frame that lost its lease or Home eligibility consumes the
return; a later frame cannot revive it. The dedicated M128 path is unchanged.

The [ordinary Home host route](../../tests/ci/test_classic_role_chooser.py)
runs the real selection and commit against native and storage peers.
Exact parent `d5a9191a779f045493038fe26c6704791b12790b` wrote the changed
quiet outfit once but did not return. The exact `b336bc88` parent also
wrote once and returned zero times on both routes when the enabled cue
was declined. The current host fixtures verify one return, no cue, and
no return if the serving frame was lost. The
[real action selector probe](../../tests/ci/test_classic_home_return_order.py)
checks missing and priority-blocked requests as well as the exact expiry
at which the same row becomes eligible. The [native-profile controls](../../tests/ci/test_my_assistant_entry.py)
also cover value refresh, clamped reading position, Back and Home reset.
Installed role visuals, audio, Android window scheduling and paired
2.7.6 comparison remain **NOT_RUN**.

### Return to the ordinary profile after a failed outfit change

**PROVISIONAL #11/#33; P9 → M122 → M127.** The L3 [changed Save
handler](../../reference/source/com/mimikko/servant/function/appearance/b.java#L110-L119)
closes the outfit child whether or not apply succeeds. It only requests
dress-up on success. The [pre-apply refusal
branch](../../reference/source/com/mimikko/servant/utils/g.java#L574-L586)
can decline before changing the existing outfit. The original [profile
parent](../../reference/source/com/mimikko/servant/function/myservant/b.java#L249-L259)
is not closed by this child.

On qualified ordinary Home the staged role takes a held-renderer trip,
so the modern port temporarily closes the profile. If that exact trial
genuinely fails after departure, its previous committed role resumes.
Only an eligible unmasked frame from that role may return to the same
Services profile with the old outfit and reading position. The existing
Home reset and Back routes remain active. This continuation adds no
selection write, dress-up action or response from the failed renderer.
Failure before departure already leaves the parent mounted. A covered
or retired Home, stale/disqualified frame, changed profile or a newer
trial does not reopen it; native refusal, a failed durable save and
an actual deadline are distinct from cancellation or supersession.

On exact parent `b9e18a1d1f84b9dfcd3682cbf788a176ecf97b93`, the
[Home picker-to-renderer host](../../tests/ci/test_classic_role_chooser.py)
records zero profile returns after native failure and storage refusal.
Both now return once with zero successful writes and zero dress-up
requests. The suite also exercises deadlines, early callbacks after
supersession, the interval before the previous renderer resumes and
the exact offered-frame fence. [Native route controls](../../tests/ci/test_my_assistant_entry.py)
check the original label, clamped scroll, Home reset and Back.
Installed Android focus and role rendering, actual audio and paired
official 2.7.6 remain **NOT_RUN**.

### Keep a passive ordinary chooser through a Home Activity cover

**PROVISIONAL P9 → M122/M124/M127 / #11.** The original
[MyServantActivity's voice dialog](../../reference/source/com/mimikko/servant/function/myservant/MyServantActivity.java)
keeps the checked package in its local callback state until OK. The
[installed roster](../../reference/source/com/mimikko/servant/function/choose/ServantChooseActivity.java)
owns its existing list for the lifetime of that Activity. The
[appearance presenter](../../reference/source/com/mimikko/servant/function/appearance/b.java)
stores the selected installed appearance in `dfT` on a card click;
its separate `axu` Save handles application. The
[appearance Activity](../../reference/source/com/mimikko/servant/function/appearance/AppearanceListActivity.java)
owns that presenter and grid. These are local static indications of
passive same-visit continuity, not measured original window behavior.

The maintained ordinary P9 profile is mounted by the Services page,
not a fresh M128 or a shortcut menu. The [native Launcher pause](../../app/launcher3.patch)
dismisses the workspace menu and calls `HomeCompanion.setResumed(false)`;
Services is retired on destruction or model rebinding, not merely that
pause. Its existing profile can remain mounted while Home closes the
child chooser. Unlike M128, P9 is not itself a live character frame.

On capture, retain only the exact previously admitted Home attachment,
its still-current committed snapshot and binding, the native source row
of the exact mounted profile and its owning page. An unconfirmed voice
choice contributes its exact installed package for the same axis; an
outfit contributes its source-ordered checked card, and the passive
installed-role roster contributes only its reading offset. No selection
request, renderer proof, pending preparation, trial or action crosses
cover. Retire the old dialog identity synchronously, even if native
OnDismiss arrives late. Nothing automatically opens on resume. A fresh
explicit reopen of that same native row can consume the matching passive
bookmark once. It builds a new dialog against the current committed
binding, retains native viewport/clamping behavior and requires a fresh
OK, Save or role action. A covered ordinary outfit grid cannot change
the checked card through a delayed click. A different row or profile,
explicit close/Cancel, replaced/retired/detached attachment or binding,
changed page, pending confirmation and Activity recreation discard the
bookmark. This does not grant new Home, file or renderer authority.

The [connected Home host](../../tests/ci/test_classic_role_chooser.py)
on exact parent `e4c32d605` reproduced loss of the checked alternative
on all three voice rows and Outfit (1 → 0), and roster reading position
187 → 0, with no writes or requests. The candidate restores the same
checked identity or offset across same-owner covers, including repeated
cover, focus loss before Pause, and deferred native dismissal. Seventy-five
source-specific route/negative controls use the actual Home child,
profile-entry and Activity resume callbacks with native chooser peers;
fresh confirmation still reaches its existing request gate, with
no pre-frame write. [Native voice](../../tests/ci/test_classic_voice_chooser.py),
[native outfit](../../tests/ci/test_classic_outfit_chooser.py) and
[mounted profile](../../tests/ci/test_my_assistant_entry.py) hosts also
pass the exact source identity, old-click/focus and new-visit controls.
Existing Home failed Color/role/voice/outfit return and dedicated M128
voice/profile behavior remain covered. Installed Android, original
role media and paired official 2.7.6 remain **NOT_RUN**.

## Native Home app-launch voice

**PROVISIONAL M123 → P1, #11.** The original
[settings builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85)
puts `吐槽语音` before the random-reminder route; the
[preference default](../../reference/source/com/mimikko/servant/utils/f.java#L119)
is enabled. [MimikkoLauncher.g](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.java#L657)
requests the exact component package after the start succeeds, through
[the standard companion order and master/app mute gate](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java#L383).

The native M123 switch saves this independent preference. Existing master mute
disables the control without replacing its choice. The maintained P1 host offers
the category only after the verified, view-backed native app-start request
returns successfully for the Launcher process's own profile and while the
existing original character's presentation lease is live. This same-profile
comparison does not classify the profile as primary, personal, work or
secondary. App Info, cross-profile requests, a reported dispatch failure, the
launcher itself, covered Home, missing originals and fallback characters do
not enter the path. No
app package is saved or sent elsewhere. The existing catalog, wake/sleep
rules, priorities and audio policy decide whether an eligible order exists;
there is no authored or downloaded replacement. The original foreground-only
Home lease still stops output on pause/focus loss, so this does not reproduce
the vendor service's across-app playback or all-apps/hidden-app origins.
A successful dispatch does not establish that Android displayed the target.
The Home lease can expire immediately, even before audio starts.

The [original controller](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L275)
forces an otherwise live package order only when the request name contains
a dot after its first character and the selected row has priority 2.
The existing pre-cover speech opportunity now requires both checks and an
audible order. A different priority, including a time-specific override of
a priority-2 base category, or a name without a dot follows the normal
successful-frame speech path. Losing the order's exact Home window or
reaching its audio deadline before that proof produces no speech. This
does not alter order admission, body/lip timestamps, touch and master mute,
or add background/after-cover playback.

The [native staged probe](../../experiments/classic-runtime/test_motion_enqueue.py)
reproduced premature audio requests for the three non-forced cases. Each now
has zero before its draw and one after a successful current frame. The
dotted priority-2 case still has one before draw and no duplicate on draw;
loss, failure/retry, mute, an intervening order and expiry stay fenced.

The [host route probe](../../tests/ci/test_classic_app_launch_voice.py)
runs the real local launch hook and playback policy with a synthetic dispatch
result and an order sink. It covers dispatch failure, matching and different
opaque Launcher profile handles, no view, self,
stale/missing ownership, malformed preferences and exact category identity.
[The existing M123 route probe](../../tests/ci/test_my_assistant_entry.py)
exercises the native checked-control save/retire behavior. Android focus,
actual track playback and paired official 2.7.6 are **NOT_RUN**.

## Ordinary settings screen navigation

P9 → My Assistant → Assistant Settings → Unscheduled Reminders keeps the
same M122 profile, M123 preferences and M126 child owners on a return trip.
The checked-in M123 [bm](../../archived/decoded/res/layout/bm.xml) and M126
[bk](../../archived/decoded/res/layout/bk.xml) place a shared
[db toolbar](../../archived/decoded/res/layout/db.xml) above their fragment.
Both settings activities enable Up. The maintained pages use a nonfloating
light window, a fixed Back/title toolbar and a scrolling preferences body.
Both bodies inflate with their own window theme, independent of the Launcher
theme. Toolbar Back dismisses only its live, focused settings page. Reset remains
a modal acknowledgement, not a new full page. No provider, notification or
stored preference changes on navigation.

**PROVISIONAL:** native-signature route checks cover the two requested window
sizes, corrected toolbar/back owner and unaffected preference writes. Actual
Android touch/system Back, insets, large text, RTL, skin and paired official
2.7.6 replay are NOT_RUN. These checks do not exercise original audio.

### Full preference-row action in M123

**PROVISIONAL.** The original preference holder locates both the title and the
summary under the same item ([L3 holder](../../archived/decoded/smali_classes3/def/biu.smali#L42-L70)).
The original adapter attaches the click to that
[item root](../../archived/decoded/smali_classes3/def/bir.smali#L565-L575),
and [MyServantSettingActivity](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85-L136)
handles the item as one preference flip or navigation to M126.

The maintained Settings page forwards a tap on each explanatory line to its
own native Switch or Random Reminders button while that exact M123 window
accepts input. The native control still owns its checked state, drag behavior,
keyboard focus and accessible action; the visible title and explanation form
one spoken label. Disabled switches, a covered window and retired visits
cannot consume a queued summary tap. The reset footer, original voice
dependencies, stored keys and values are unchanged.

The [focused host route](../../tests/ci/test_my_assistant_entry.py) opens the
actual M123 implementation from the Home and dedicated Assistant profile
owners and exercises the ten Settings switches plus the separate M126 entry
through their explanatory lines. The affected Java units also compile against
Android API 35 with generated symbols for the declared resource IDs. Installed
touch, TalkBack and paired
official 2.7.6 comparison are **NOT_RUN**.

## Unscheduled reminder settings

**PROVISIONAL M126 / #11 / #33.** The M123 reminder group opens the original
[separate route](../../reference/source/com/mimikko/servant/function/setting/ServantNoticeSettingActivity.java#L44)
after the battery setting in the supported list. M126 keeps the master
“非定时提醒” above identity, formal daily, cute daily, other people's birthday,
and unscheduled daily choices (bits 1, 2, 8, 16 and 32). The original defaults
are enabled and mask 59; its [bit setters](../../reference/source/com/mimikko/servant/utils/f.java#L532)
modify only the selected bit. The L3 default Chinese labels resolve to
a9e/a9c/a9d/a9a/a9_/a9b, with no zh-rCN override.

The local M123 opens one attached, focused M126 child and keeps the same
parent on Back. The M126 master and categories can be edited silently with
global mute on; only the M126 master disables its category controls. Turning
the M126 master off retains all category choices, and
opening or refreshing the page writes nothing. Events from a dismissed owner,
a disabled control, or a previously focused window cannot alter preferences.
A malformed record remains untouched and is shown as unreadable. These are
native controls for the existing local Home return policy: no new sound,
vendor push, background schedule, category preview, or service call is introduced.
The unchanged Home return owner still consumes a foreground event without
requesting playback when muted at registration or at its first eligible frame.
Editing this panel does not unmute it. Qualified original media and actual
speaker output remain separate.

The existing host checks exercise the real preference binding and synthetic
dialog lifecycle, not Android focus or UI rendering. The sampled Android
settings journey, cold app reopen, original audio, and paired 2.7.6 are **NOT_RUN**.

### Returning to M126 inside the dedicated Assistant

[Verified, L3 static] [M123](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java)
opens `/servant/setting/random_notice`. The
[archived manifest](../../archived/decoded/AndroidManifest.xml) identifies
[M126](../../reference/source/com/mimikko/servant/function/setting/ServantNoticeSettingActivity.java)
as a separate portrait Activity, rather than part of the M123 settings
list. This does not prove how the official task handles a new launch.

[Provisional] **M128 → My Assistant → Settings → Unscheduled reminders**
keeps M126 as its return destination after an ordinary Activity cover or
same-task configuration replacement. Previously the same visit returned
one level early to M123. It now creates a new M122, then a new M123 and
M126 as each parent gains focus. It never revives old dialogs, views,
queued settings actions or a role binding. A second cover before either
parent gains focus retains only that pending destination. Back leaves
M126 for the same M123; one already dismissed M126 is not restored even
if its dismiss callback is still queued. Explicit exits and cold starts
do not restore a child. Existing preference storage is unchanged and
fresh controls read it without writing.

The donor [M126 layout](../../archived/decoded/res/layout/bk.xml) hosts a
[RecyclerView created with its preferences fragment](../../archived/decoded/smali_classes3/def/bis.smali#L670).
An ordinary cover does not recreate that list. The maintained same M128
surface now preserves the current M126 scroll offset along with its
destination. After either parent or the replacement M126 has not yet drawn,
another cover preserves the still-pending offset instead of reading zero.
Only the current attached child applies it on its first laid-out draw,
clamped to its own range. Back discards M126's offset while keeping M123;
an unrelated surface, fresh entry and cold launch do not inherit it. A
[same-task configuration replacement](assistant-foreground-page.md#return-to-my-assistant-or-assistant-settings-after-a-cover)
can restore the M123 and M126 offsets for the matching offer and committed
role or stock page, without restoring M122's reading position.

The [route controls](../../tests/ci/test_my_assistant_entry.py) execute
the actual reminder binding and account-free cover/reopen journey. The
[Activity probe](../../tests/ci/test_floating_assistant_entry.py) carries
the exact queued M126 destination through the existing same-task handoff.
The production-route host test reproduced a lost 420-pixel position, then
kept it through delayed profile/Settings and an undrawn reminder child,
applied the new 310-pixel bound once, and preserved a committed category
without an additional write. Stale draws, unrelated surfaces and Back followed by explicit entry do
not replay the offset. Configuration host checks cover both nested
positions, delayed focus, repeated cover and recreation, changed role,
foreign task and cold entry. Original device row-anchor behavior and paired
2.7.6 remain NOT_RUN.
Installed Android focus, gestures, private preference persistence,
original sound and paired official 2.7.6 are **NOT_RUN**.

### Guide profile to an ordinary Home return

**PROVISIONAL #11/#40; M143/M188 → P1, with M126 preferences.** In the
[original Launcher lifecycle](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java#L246),
[ResumeUtils.resume](../../reference/source/com/mimikko/servant/utils/ResumeUtils.java#L64)
selects the ordinary awake-day/birthday and absence cues before consulting the
optional random switch. Its [time finder](../../reference/source/com/mimikko/mimikkoui/servant_library/utils/d.java#L83)
reads the birthday only in the birthday branch and the career and category
mask only for optional reminders. The valid time, priority and category rules
are unchanged.

The Launcher Activity records one return event at its real resume, even
if grid restoration defers the first binding. Unlike the original
ResumeUtils, which checks mute before consulting its calendar, the
maintained route captures both clocks at the Activity receipt before
the master-mute preference lookup can block. The observed mute bit still
gates eligibility; neither history nor profile is read at resume. This
preserves the visit's time classification, not the original OS callback
cadence. The first qualified unmasked frame consumes the event once across
underlay replacement. Real Activity pause discards an unused event; a
late mute still prevents the cue. The resume marker, day and absence
decision, and the named row's local time band stay anchored to the resume
time. Accepted body, mouth and audio still start on the current playback
clock. Guide finish, focus alone and M128 do not consume the event. The same
private birthday written on guide completion (and editable through M188)
is read only for the first awake/day greeting. The short and long absence
cues do not read the profile or M126 mask; disabling optional M126 reminders
reads neither career nor its saved mask. A malformed value outside the chosen
branch no longer prevents the ordinary cue or its resume-day update. A malformed
value needed by the chosen branch still fails closed without a write, repair,
or retry of the already consumed event. Master mute at resume and at frame
consumption still suppresses an order.

[Host playback-boundary tests](../../tests/ci/test_classic_return_preferences.py)
exercise the real guide save and Home return input with synthetic preferences:
a saved birthday, a same-day two-hour absence, disabled and invalid optional
settings, late mute, and one consumption. These tests observe requested action
names and persisted markers, not audio or Android lifecycle delivery. Installed
Android, actual original playback, and paired 2.7.6 are **NOT_RUN**.

## Sources

- [L3 M123 settings fragment](../../archived/decoded/smali_classes2/com/mimikko/servant/function/setting/MyServantSettingActivity%24a.smali), [state defaults](../../archived/decoded/smali_classes2/com/mimikko/servant/utils/f.smali#L1031) and [order routing](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L395).
- [Home binding](../../app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java), [classic reference ledger](classic-reference.md) and [product runtime evidence](../development/build-and-test.md#product-runtime-evidence).

## Character visibility and touch

**PROVISIONAL M123 / #11 / #33.** [The L3 settings builder](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java#L85) defines separate display, touch, and position-lock switches. [The L3 defaults and accessors](../../reference/source/com/mimikko/servant/utils/f.java#L227) set display and touch on, lock off; [the archived strings](../../archived/decoded/res/values/strings.xml) describe the first two as displaying the character on the desktop and allowing character reactions to touch. The Service page retains its visible controls and the separate Assistant Settings route now also exposes these settings. Access does not depend on a visible or touchable character.

The provisionally restored M123 screen uses the two scrollable groups and centered reset footer of [bm and bn](../../archived/decoded/res/layout/bn.xml), with the pinned Chinese headings, row titles and summaries. It adapts the original custom SwitchButton and unavailable skin to native switches rather than claiming exact visual parity. The Other Settings group preserves the original display, touch and position-lock order. These controls remain independent of master mute. The [reset handler](../../archived/decoded/smali_classes2/com/mimikko/servant/function/setting/MyServantSettingActivity%24a.smali#L110) sends a position reset and then shows completion. The maintained footer likewise resets the saved placement before acknowledging; it does not clear position lock, enable display/touch, or use the original cross-process service. The guarded Home position input consumes the live lock and placement values. Back from the acknowledgement returns to the same settings; Back, detachment and disposal of the settings owner retire its controls and acknowledgement without writing.

The preferences are persisted independently. Hide suspends presentation, idle and playback without removing the selected look; returning to Home and showing the character again retains the touch preference. Disabling touch leaves presentation available but rejects new physical and accessibility reactions and cancels queued gesture recognition. The fixture-only accessibility link back to settings remains non-reactive. The prepared Classic attachment also checks current visibility and touch before accepting a hit; loading and exercising an original character is still separate.

The candidate-only companion journey exercises these switches, pixel visibility, an ignored and an accepted synthetic head tap, and cold reopen on its isolated API 28 image. That is engineering verification when the run completes, not 2.7.6 behavior or layout parity. The vendor renderer, voice and original art remain NOT_RUN.

The [focused host probe](../../tests/ci/test_my_assistant_entry.py) checks both groups, shared reads and writes, defaults, independence from mute, reset with lock enabled, repeated reset at defaults, nested Back, re-open and stale input. A real-device Home → My Assistant → Settings → hide/re-enable and position reset → Back → warm/cold reopen with an original character and its real pose is still NOT_RUN, as is the official 2.7.6 paired comparison. Unsupported notification rows, the feature-flagged shake sensitivity editor, and the exact original skin/layout are not implemented here.

## Foreground network cue

**PROVISIONAL M123 → Home / #11.** The [original settings fragment](../../reference/source/com/mimikko/servant/function/setting/MyServantSettingActivity.java) places the network voice switch between battery and app-launch voice (L3 strings `a98/a99`). The [original receiver](../../reference/source/com/mimikko/servant/receivers/NetworkReceiver.java) starts with the existing route and settles changes for 500 ms before choosing a cue. The local port connects the four basic Wi-Fi/mobile connect/disconnect cues to the existing character action policy. An already qualified, presented, unmasked original Home can observe the system; opening the page, returning to Home or seeing a duplicate topology notice cannot manufacture an order. Ineligible, covered or detached windows do not subscribe. The [dedicated Assistant](#system-notices-on-the-dedicated-assistant) admits its own visible window separately. The system-notices preference gates the input; the network-voice switch and master mute gate speech separately from motion.

The normal Android `ACCESS_NETWORK_STATE` permission reads only coarse active transport. There is no Internet permission, outgoing request, SSID or address lookup, persistent connectivity record, global receiver, service or location permission. VPN/unknown transitions stay silent. This does **not** implement the old named home-Wi-Fi cue. Targeted host tests exercise production receiver/debounce ownership, settings and the action scheduler with synthetic platform signatures. Actual Android broadcast delivery, movement, audibility and paired 2.7.6 behavior are **NOT_RUN**; ordinary builds still require an original binding for this character journey.

### Settle the last delivered network observation

**PROVISIONAL #11; Home and M128.** The original
[NetworkReceiver](../../reference/source/com/mimikko/servant/receivers/NetworkReceiver.java#L81-L92)
observes the route inside each accepted receive callback. Its
[delayed dispatcher](../../reference/source/com/mimikko/servant/receivers/NetworkReceiver.java#L137-L183)
compares that stored sample with the previously settled route rather than
querying again at the 500 ms deadline.

Both maintained foreground presentations now settle the coarse sample
from the most recent delivered network change. A later network state
cannot silently replace that sample before Android delivers its own
event. If two events reach the receiver within the debounce period, only
the final delivered sample settles. Registration still establishes a
quiet baseline. Stop, a retired window and a denied transport read
discard pending work; an unknown/VPN sample still cannot trigger a
reaction. The same action table and existing system-notices/network-voice
policy decide whether an eligible cue runs. No SSID, new permission,
network request, background receiver or media is introduced.

The [host replay](../../tests/ci/test_classic_network_input.py) compiles
the archived receiver and the maintained receiver against synthetic
platform signatures. With mobile as the baseline, when a delivered Wi-Fi
event is followed by an offline state whose event arrives late, the old
port produced only mobile disconnect. It now produces the original
Wi-Fi connect and then Wi-Fi disconnect, at separate deadlines. With a
late mobile event it produces Wi-Fi connect then mobile connect where
the old port stayed silent. Two events already delivered before the
deadline still collapse to the final route. The [Home and M128
action-owner probes](../../tests/ci/test_classic_home_return_order.py)
check the continued foreground and sound-policy boundaries. Installed
Android broadcast order, animation, audio and paired 2.7.6 remain
**NOT_RUN**.

## System notices on the dedicated Assistant

**PROVISIONAL #11, M128.** The original
[type-1 view](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
resumes through the [view presenter](../../reference/source/def/ServantViewPresenter.java)
and the [Servant manager](../../reference/source/def/ServantManager.java).
The [controller](../../reference/source/com/mimikko/servant/service/ServantControllerService.java)
registers its network and battery receivers independently of Home and
forwards orders to the current resumed client. These are L3 source
observations, not proof of an official 2.7.6 device event or its timing.

The dedicated Assistant now routes fresh battery and coarse Wi-Fi/mobile
events through that qualified role's existing action table. Only its own
current, unmasked window can observe them, after the same first-frame
presentation handoff. A held frame, a covered or retired window, a
non-original binding, or a disabled or unreadable system-notices setting
cannot observe a device event. Reopening or re-enabling does not replay
a connection sampled on entry. Sound still follows the separate battery
or network switch and master mute. There is no new permission, polling,
background service, network request, SSID lookup, or change to Home
return, app-launch and outfit cue precedence.

The [host route](../../tests/ci/test_classic_home_return_order.py) runs
the real action selection and scheduler with platform-input doubles.
The prior dedicated window produced only idle for the charging control.
The candidate routes charging and Wi-Fi with their own voice origins and
drops masked, covered or disabled inputs. Separate tests cover the actual
[battery decision](../../app/src/test/java/org/mimikko/launcher/companion/ClassicPowerTest.java)
and [network subscription](../../tests/ci/test_classic_network_input.py).
Installed receiver delivery, pixels, audio, and official paired 2.7.6
remain **NOT_RUN**; no role pack is added or qualified here.

## First visible Home pose and system reactions

The L3 [battery receiver](../../reference/source/com/mimikko/servant/receivers/BatteryReceiver.java) offers a charging action from a power connection, and the [controller](../../reference/source/com/mimikko/servant/service/ServantControllerService.java) uses the active order's priority and elapsed deadline. The reconstruction has an additional local handoff: the renderer's first successful swap may be intentionally transparent. It proves a live window, not a visible character. Previously the held Home could already subscribe to motion and power. A charge event in that interval could win the order slot before the ordinary return cue.

Home now starts motion, battery and network observation only on an unmasked current frame, after giving the eligible return its first opportunity. Covering or retiring the owner drops input; reopening observations does not replay missed notifications. A disabled or invalid system-notices preference disables only the system-event inputs, not the independent motion input. No new Android permission, provider, action category, or background service was introduced. In the [host route probe](../../tests/ci/test_classic_home_return_order.py), the baseline plays charging on the transparent Home. The candidate remains silent there; the first visible frame offers the greeting, a subsequent connection selects charging, and an eligible motion after cover and return selects shake. Actual Android event/focus ordering, audio, body/lip output and paired official 2.7.6 remain **NOT_RUN**.


## Home placement belongs to the selected character

[ServantProvider's matrix read/write](../../reference/source/com/mimikko/servant/provider/ServantProvider.java)
selects the current ServantEntity before addressing Home (matrix 0) or the separate
Assistant page (matrix 1). On a qualified original Home, a two-finger adjustment
now follows the role across skin/colour changes, instead of moving every role
to that position. Returning to a role restores its own saved adjustment. A role
without one uses its existing admitted viewport. The old unowned coordinates
are not migrated: an old installation cannot tell which character last moved.
The Settings reset uses the role selected when its page opened and rechecks it
at the click; it cannot reset a newly selected role from a stale page. An
unchanged role can reset while locked or hidden. The separate foreground matrix
and its existing reset are unchanged.

The [Java host journey](../../experiments/classic-runtime/display-controls-host.sh)
uses real movement/placement code, two synthetic role IDs, separate JVM opens
and saved preference doubles. Baseline: moving A also moved B. Candidate:
A and B reload their own offsets; resetting A leaves B and the foreground
slot untouched. The [Settings callback probe](../../tests/ci/test_my_assistant_entry.py)
checks a stale owner, a current owner and reset idempotence. Installed Android
role switching, rendered movement, actual persistence and paired official 2.7.6
remain **NOT_RUN**. No new renderer, role asset or playback capability is implied.
