# Local launcher information

**PROVISIONAL #15, #31, #33.** P9 → M213 local/guest Mine → M188 launcher-name, occupation and birthday slice. This is not registration, a login, a remote account update or a complete M213 profile. Android, device storage and official interaction NOT_RUN. [L1 pins](classic-reference.md#reference-pins); [M143](first-run-recovery.md) creates the three application-private fields. The existing local display name, avatar, test character and nickname stay separate.

## Evidence and limits

- **L3 static.** The [user card](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java) routes the avatar to login or the user center. My Assistant is a different action. M213 [defaults to Mine](../../reference/source/com/mimikko/user/function/main/UserCenterActivity.java); the [first card](../../archived/decoded/smali/com/mimikko/user/function/main/a.smali) requests `/user/info`. The maintained guest route below deliberately does not claim the original signed-out behavior or represent a guest as signed in.
- [Presenter b.aCt](../../archived/decoded/smali/com/mimikko/user/function/userinfo/b.smali#L596) requires user identity and fetches account information. [bma.hn](../../archived/decoded/smali/def/bma.smali#L1566) falls back to [blz.hm](../../archived/decoded/smali_classes3/def/blz.smali#L439) for missing user information or an empty birthday. Those values come from the M143 keys: UIName, identity and birthday. [blz.e](../../archived/decoded/smali_classes3/def/blz.smali#L351) also writes that group via bma.f → g(UserInformation), converting the returned date to the guide format. Account ID (bma.getUserName and the v19 lC patch) is **not** UIName. [Career values](../../archived/decoded/smali/com/mimikko/common/config/enums/Career.smali) are ordered student, office, SOHO; [blw.ar/pv](../../archived/decoded/smali_classes3/def/blw.smali) map to 2, 1, 0 respectively. Store enum names as in M143, never the ordinal.
- [UserInfoActivity](../../archived/decoded/smali_classes2/com/mimikko/user/function/userinfo/UserInfoActivity.smali#L331): aCq/aCr stage a choice until OK; aCs at 626 checks network readiness, trims fields and rejects an empty name. Back at 1825 checks [b.b](../../archived/decoded/smali/com/mimikko/user/function/userinfo/b.smali#L739): clean exits, dirty asks whether to save. The complete original also compares gender, region, signature and remote initialization state. None is synthesized here. [c0](../../archived/decoded/res/layout/c0.xml) has a 150 dp, 14 sp, single-line launcher field, **not** M143's eight-unit limit or the introduction's 255-unit limit. No claim about server-side validation. [e9](../../archived/decoded/res/layout/e9.xml) has a 240 dp wheel. [SDK probe](../../tests/ci/test_reference_resources.py) compares layouts and relevant scalar entries; that is not L1 behavior or visual acceptance.

## P9 and local Mine

[verified, L3 static] [The original avatar branch](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L186-L189)
sends a signed-in user to M213 and a signed-out user to /user/saveLoginInfo. The
[Mine fragment](../../reference/source/com/mimikko/user/function/main/a.java#L124-L183)
finishes when the account session is absent. The Mine fragment builds its function
grid with Personal info first, then rewards, security, invite, skin, feedback and
logout. The name in the original Mine header is drawn from the account path, not
the launcher name. These distinctions remain even when a service is unavailable.

[verified, L1/L3 static] Both pinned APK SHA-256s matched.
AAPT2 2.19-12782657 matched resource identities and ordered typed layouts bz, eq,
g_ and c0 plus drawables bl and hy; string table entries sm, tn and ph matched.
The packaged default avatar tx and header a28 matched each other and their archived
PNG bytes. This is resource evidence only, not proof of running L1 logic or device geometry.

[provisional] Tap the avatar or **Guest** identity label on the [P9 card](../../app/src/main/java/org/mimikko/launcher/assistant/ServicePage.java).
The internal [Mine activity](../../app/src/main/java/org/mimikko/launcher/LocalMineActivity.java)
uses the header and first-card structure of eq and g_. Show the launcher name as
local, separate from the guest status; do not display an account ID,
service-dependent tabs, counters or rewards. The separate [guest avatar](guest-avatar.md)
modifies only this installation/profile’s private local image. It contains no sign-in form or backend
request. P9 **My Assistant** keeps its existing route. The [private settings-art overlay](../../app/local-mine-art.gradle)
binds tx, a28 and hy from the frozen resources; ordinary builds keep platform
fallbacks. Account and companion stores are neither read nor written here.

Tap **Personal info** to open the existing M188 editor. No valid guide profile means
the Mine page shows the explicit unavailable state without creating a record.
The editor owns the staged birthday and dirty Save/Discard; the activity saves
only a still-current uncommitted draft for recreation. If a birthday or occupation
chooser is open, reopen the last staged selection separately from its confirmed
field. A choice still requires OK; Cancel returns to the parent draft. Do not
restore a dismissed dialog, pending save or stale profile. This does not carry
uncommitted IME text inside a spinner or the position of a drag before release.
The activity dismisses its editor on
destroy, observes private field changes only while started, and rereads committed
fields on return. [P9](../../app/src/main/java/org/mimikko/launcher/ServiceIdentityLabel.java)
rereads on reattachment and window focus rather than caching a second identity.

[verified, host] [Mine lifecycle and static checks](../../tests/ci/test_local_mine.py)
exercise the real Activity and profile model against disposable Android/editor
doubles and check private manifest/art routing. The existing
[P9 ownership probe](../../tests/ci/test_my_assistant_entry.py) runs production
tap methods, including the separate My Assistant, check-in, Settings and roster
paths. Focused API 35 links and Java compilation covered both resource profiles,
the native editor and its wheel; no full app/hosted CI or installed test.
[Host dialog replay](../../tests/ci/test_birthday_handoff.py) uses the real
draft owner and picker callbacks with synthetic views, profile and bundles.
It checks repeated recreation with a leap date, changes of input method,
role confirmation, stale revisions and ignored invalid selections. This is
a compatibility adaptation, not evidence of original rotation behavior.
No current classic replay checkpoint covers Mine. Android/paired L1 NOT_RUN:
test tap → edit (discard, staged birthday and Save) → guest header → P9 →
cold reopen, including interrupted save, recreation, insets and focus.
The paired authenticated page remains a separate requirement.

## Picker date display

[verified, L3 host] [UserInfoPresenter.g(Date)](../../reference/source/com/mimikko/user/function/userinfo/b.java) uses [DateUtils.cSX](../../reference/source/def/DateUtils.java), not the M143 storage pattern. The [profile replay](source-recovery-pipeline.md#m188-profile-replay) compares the selected label with the recovered body. A changed day confirmed in the editor displays as `yyyy-MM-dd` (including zh-CN); cancel, untouched OK and initial display retain the prior label. The candidate compares civil days, not strings. Changing back to the original day is clean even if the displayed separators changed. Keep the guide's private date representation after Save.

[verified, synthetic counterexample] Feeding a Chinese guide-formatted value to blz.e as if it were a service response clears the birthday in the host double: the ten-character prefix cannot be parsed using h7. This is a format mismatch in that artificial input, **not** evidence of an observed user data loss. The local editor does not call that projection. Android NOT_RUN; compare actual picker callbacks, same-date reselection, locale digits and service initialization separately.

## Editor interaction

[verified, L3 static] [aS](../../archived/decoded/smali_classes2/com/mimikko/user/function/userinfo/UserInfoActivity.smali#L847) focuses the field, requests the keyboard and sets the end cursor. [bgx.bY](../../archived/decoded/smali_classes3/def/bgx.smali#L20) uses flags 0; a missing, declining or failing input method does not prevent the cursor update. [cK, d and f](../../archived/decoded/smali_classes2/com/mimikko/user/function/userinfo/UserInfoActivity.smali#L943) clear to an empty string, reveal the delete control without consuming field touch and hide it on focus loss. The candidate uses a localized label and a platform clear icon instead of the original drawable. Check the gesture, not just the text. Row tap is distinct from touching the field.

[verified, L3 static] [aCr](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java) selects a 1900–current-year frame, 16 **dp** numbers, curved drums and c4/c_ disabled/selected colors. [e9](../../archived/decoded/res/layout/e9.xml) is 240 dp high with 10 dp padding. [lw](../../archived/decoded/res/layout/lw.xml) places the labels. [WheelPicker](../../reference/source/com/aigestudio/wheelpicker/WheelPicker.java) defaults to seven rows and no atmosphere. During drag the two colors are clipped **after** the projection, across a central band of twice the integer half-step. The [shared picker](../../app/src/main/java/org/mimikko/launcher/BirthdayPicker.java) keeps this separate from the five-row [guide](first-run-recovery.md#birthday-wheel) and keeps the bounded release-before-animation compatibility choice. No original interaction or device rendering inferred from L1/L3 static resource checks.

[provisional] The modal owns a [civil-date draft](../../app/src/main/java/org/mimikko/launcher/BirthdayWheel.java), never a guide or saved profile. Drag then cancel drops it. OK accepts its latest date even if scrolling has not finished. Tap to switch to the platform spinner at that pending date; assistive technology, a hardware keyboard, enlarged type or a narrow viewport can select the spinner directly or [while the picker is open](first-run-recovery.md#birthday-wheel). The platform calendar can normalize a skipped local day. Do not read it back without an edit. Test on real devices with IME and assistive services, narrow dialogs, dark mode, high contrast and extreme font size. Platform controls are fallbacks, not evidence of pixel parity.

## Candidate and retest

Desktop tools and [companion local controls](../../app/src/main/java/org/mimikko/launcher/companion/CompanionPanel.java) still reach the same editor directly. This is a **local, offline bridge** available only for initialized, valid profiles. [Editor](../../app/src/main/java/org/mimikko/launcher/LauncherInfoEditor.java): separate Save and dirty Back, explicit discard, staged birthday wheel and radio dialog. Keep the selected value on untouched OK, rather than risk the L3 scratch defaults of today and index zero. The theme, native controls, 48 dp minimum touch height, English fallback, unavailable account rows and missing icons are not claims of parity.

[Data](../../app/src/main/java/org/mimikko/launcher/LauncherInfo.java): a single private edit updates only the three existing fields on the panel's serial worker. No reset, migration, role change or workspace write. Reject stale or malformed data. A padded legacy name displays trimmed; untouched Back does not save. Compare raw snapshots before writing, preserving padding on unrelated edits and rollback. A failed disk commit may already have changed memory: restore the old group and report failure, or report uncertainty if restoration also fails. This is not a crash-atomic rollback guarantee. [Host coverage](../../app/src/test/java/org/mimikko/launcher/LauncherInfoTest.java) uses synthetic memory/disk doubles, not a device filesystem.

| Input on isolated profile | Candidate expectation |
| --- | --- |
| No initialization, wrong types or invalid date | No launcher editor. No repair or initialization on read. |
| Complete M143, reopen; change career then cancel; Back without edits | Show original three fields. Cancel keeps the old role. Clean Back issues no edit. |
| Name row → direct field touch → clear → lose focus | Request IME, move to end; permit normal cursor placement on touch. Reveal clear, empty the field, hide on blur. Save still rejects empty. |
| Leap date → drag year → switch to spinner → cancel; repeat with OK | Clamp the staged day and keep it across the switch. Cancel leaves the displayed date alone. Confirm then return to the initial day before Back: no save. |
| Whitespace; then a name longer than eight units; change role and leap day | Reject whitespace. Dirty Back → discard leaves all fields unchanged; Save → reopen retains the trimmed name, selected role and civil date. |
| Destroy during save, interrupt disk, simultaneous update | Check memory and disk independently on restart. Verify unrelated profile, readiness, account and character state. No success report on stale or failed commit. |

Retest L1, v19 and candidate separately, including original logged-out behavior, unavailable network, focus, IME, date bounds, narrow screens, accessibility and failed/cancelled requests. No original service calls or private inputs are required for the candidate.

## Ordinary profile page and return

[L3 UserInfoActivity.abY and onBackPressed](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java)
enable the navigation affordance, bind Save as a toolbar action and ask about
unsaved changes on exit. [db](../../archived/decoded/res/layout/db.xml) places
navigation at the start, the title in the center and the action at the end;
[c0](../../archived/decoded/res/layout/c0.xml) scrolls the fields separately.
The local profile now uses this page structure from Mine and its existing
tools entries, without inventing remote account fields. Back and Save remain
reachable while the form scrolls. Text scaling, an accessible target size and
the local-only title are deliberate native adaptations.

System Back remains the dialog fallback after the IME. A clean Back exits
without saving; dirty Back presents one choice. A pending save locks both
toolbar actions and the form. Birthday and occupation changes still wait for
OK; delayed callbacks from a retired chooser or save/discard prompt cannot
mutate the current draft or close its replacement. The existing three-field
private writer, revision check and explicit failure reporting are unchanged.

The [toolbar and callback checks](../../tests/ci/test_profile_editor_page.py)
and [chooser recreation probe](../../tests/ci/test_birthday_handoff.py) use
view/dialog doubles and the production handlers, not a device. Install-time
window insets, focused field with real IME, scroll during large-text editing,
role/date return, persisted cold reopen, and paired official 2.7.6 are
**NOT_RUN**. M46 first-run replay does not cover this journey.

## Local Region and Gender extension

**PROVISIONAL, candidate-only M188.** Guest **Personal info** now adds Region and Gender without changing M143, sign-in, account preferences, weather, location permission or Home role. The [donor chooser](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java#L224-L229) opens the city picker for its request; its [result](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java#L526-L531) accepts the expected request and OK and displays the picked city name. Its [gender chooser](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java#L384-L416) orders male, female and confirms via OK. [Donor field mapping](../../archived/decoded/smali_classes3/def/blw.smali) maps male/female to 1/2 and an empty value to 0. The scrolling form preserves the donor's Gender → Region → occupation → birthday order. The native chooser uses the donor gender-specific label instead of the call site's shared chooser title. English is the maintained fallback translation.

The native Region dialog browses the same checked M309 city index as the local
widget and Services pickers: the packaged ordinary debug projection of 374
source Han/pinyin rows, or the pinned local Classic reader when that projection
is absent. The nine original popular rows are the explicit fallback for
missing or unqualified catalog material. No extra catalog, location request,
network call or weather setting is involved. It returns the canonical city name to the exact live M188 draft only; selecting a city does not edit weather or write a profile. Gender starts unselected if not set. Untouched OK does not follow the donor scratch index default. Cancel or a retired/replaced picker changes nothing. An earlier choice stays staged after Cancel; neither field persists until the parent **Save** or dirty Back → **Save**. **Discard** drops both. The existing Mine recreation recreates only a same-revision draft and preserves a pending gender choice separately from a confirmed value. It keeps a confirmed Region choice but does not restore a dismissed/unconfirmed Region search.

Store optional Region as the city name and explicitly selected Gender as 1/2 in the same application-private transaction as launcher name, occupation and birthday. Missing keys are not initialized or migrated; unrelated edits keep an unrecognized numeric gender unchanged. An ill-typed optional value is not auto-repaired. Include the raw optional values in stale and revision checks; on a failed commit restore the former staged keys or their absence. This is local candidate behavior, not an implementation of the donor's remote account update or exact signed-in UI.

The Region adapter's projected-catalog host control uses the existing checked
build projection and actual loader dispatcher, parser and city model. It
checks all 374 canonical return names, Han/pinyin search, retired and covered
rows, malformed/absent fallback, and the Classic loader handoff. The parent
editor still owns the same staged choice and explicit save through the
existing synthetic view/storage tests; no profile or weather record is read.
The added projected-catalog control is part of Repository integrity;
its execution evidence is recorded with the corresponding pull request. Android UI, real disk, official 2.7.6 interaction and device accessibility remain **NOT_RUN**.

### Confirm a field only in its current picker

**PROVISIONAL M188 (#15/#33).** The original [Occupation and Birthday paths](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java#L419-L499)
stage selections until OK, and the [separate parent Save](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java#L502-L517)
publishes the form. Gender follows the same field-then-form order. The
maintained native dialogs now keep a covered or retired button from
confirming or dismissing a choice. The same live picker resumes when
focus returns. Cancel remains write-free, including when a newer
committed profile has invalidated the current edit. Existing Region,
dirty Back, first-run, storage and media handling are unchanged.

The [actual callback host probe](../../tests/ci/test_birthday_handoff.py)
reproduces the previous covered Occupation/Birthday change and Gender
auto-dismiss. It also checks detached or unfocused buttons, picker
replacement, an invalidated profile, a confirmed leap date, Cancel
and a single explicit parent Save. Installed Android native dispatch,
IME focus and paired 2.7.6 behavior are **NOT_RUN**.

## Personal introduction from Mine and settings

**PROVISIONAL M213/M150 → M188.** In the [original form](../../archived/decoded/res/layout/c0.xml)
the introduction follows Birthday. It has a multiline editor of at least five lines, a
255 UTF-16-unit input limit and a separate remaining-count label. The [Activity](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java)
updates that count on every edit and trims both ends before dirty Back or Save. The
[presenter](../../reference/source/com/mimikko/user/function/userinfo/b.java) treats the
signature as a separate field, not the launcher name.

In the existing personal information page reached from **Services → Mine** or **Settings →
Desktop tools**, type a multiline introduction, or clear an existing one. The counter
includes spaces, internal line breaks and both units of a supplementary character. Save
commits the trimmed value with the other local fields; Discard keeps the previous record.
A same-revision Mine recreation carries the raw unsaved text and any in-bounds caret or
selection through the existing draft bundle. It restores the introduction's field focus
only if it owned focus, without requesting the keyboard. Selection metadata is ignored
when it lacks its matching draft text or has invalid offsets. A different saved
introduction invalidates the old draft. An untouched empty field
never initializes a preference; clearing a saved one removes the preference. The field
does not change the first-run guide or either Home identity label and is not synchronized
with any account. This local-only persistence is an adaptation of the donor's server write.

The [editor/transaction replay](../../tests/ci/test_birthday_handoff.py) and
[resource/toolbar checks](../../tests/ci/test_profile_editor_page.py) cover UTF-16 count,
recreation, Save/Discard, stale editors and rollback after a failed clear. The dirty Back
buttons cannot save, discard or auto-dismiss from an unfocused, detached or retired
confirmation. After the same confirmation regains focus the user can act again. Android
IME composition, real process/flash persistence and paired official 2.7.6 interaction are
**NOT_RUN**.
