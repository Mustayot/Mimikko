# Local launcher information

**PROVISIONAL #15, #31, #33.** P9 → M213 local/guest Mine → M188 launcher-name, occupation and birthday slice. This is not registration, a login, a remote account update or a complete M213 profile. Android, device storage and official interaction NOT_RUN. [L1 pins](classic-reference.md#reference-pins); [M143](first-run-recovery.md) creates the three application-private fields. The existing local display name, avatar, test character and nickname stay separate.

## Evidence and limits

- **L3 static.** The [user card](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java) routes the avatar to login or the user center. My Assistant is a different action. M213 [defaults to Mine](../../reference/source/com/mimikko/user/function/main/UserCenterActivity.java); the [first card](../../archived/decoded/smali/com/mimikko/user/function/main/a.smali) requests `/user/info`. The maintained guest route below deliberately does not claim the original signed-out behavior or represent a guest as signed in.
- [Presenter b.aCt](../../archived/decoded/smali/com/mimikko/user/function/userinfo/b.smali#L596) requires user identity and fetches account information. [bma.hn](../../archived/decoded/smali/def/bma.smali#L1566) falls back to [blz.hm](../../archived/decoded/smali_classes3/def/blz.smali#L439) for missing user information or an empty birthday. Those values come from the M143 keys: UIName, identity and birthday. [blz.e](../../archived/decoded/smali_classes3/def/blz.smali#L351) also writes that group via bma.f → g(UserInformation), converting the returned date to the guide format. Account ID (bma.getUserName and the v19 lC patch) is **not** UIName. [Career values](../../archived/decoded/smali/com/mimikko/common/config/enums/Career.smali) are ordered student, office, SOHO; [blw.ar/pv](../../archived/decoded/smali_classes3/def/blw.smali) map to 2, 1, 0 respectively. Store enum names as in M143, never the ordinal.
- [UserInfoActivity](../../archived/decoded/smali_classes2/com/mimikko/user/function/userinfo/UserInfoActivity.smali#L331): aCq/aCr stage a choice until OK; aCs at 626 checks network readiness, trims fields and rejects an empty name. Back at 1825 checks [b.b](../../archived/decoded/smali/com/mimikko/user/function/userinfo/b.smali#L739): clean exits, dirty asks whether to save. The complete original also compares gender, region, introduction and remote initialization state. The new local slice below restores the two user-editable fields without inventing region or account state. [c0](../../archived/decoded/res/layout/c0.xml) has a 150 dp, 14 sp, single-line launcher field, **not** M143's eight-unit limit or the introduction's 255-unit limit. No claim about server-side validation. [e9](../../archived/decoded/res/layout/e9.xml) has a 240 dp wheel. [SDK probe](../../tests/ci/test_reference_resources.py) compares layouts and relevant scalar entries; that is not L1 behavior or visual acceptance.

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


## Guest-local gender and introduction

**PROVISIONAL M188 / #15 / #33.** The L3 gender modal
[`UserInfoActivity.aCp`](../../reference/source/com/mimikko/user/function/userinfo/UserInfoActivity.java#L384)
has male and female rows and a separate OK. The local dialog shows **Not set**
without checking either row when nothing is saved. Cancel, opening, or confirming
without selecting are not a gender assignment. [c0](../../archived/decoded/res/layout/c0.xml)
places the multiline introduction last, with five visible lines at normal scale
and a 255 UTF-16-unit input cap; its original text watcher shows the remaining
count. The local screen restores those controls with the original Chinese
labels and keeps the existing three launcher fields and their ordering. No
region, server profile, registration timestamp, account binding or assistant
selection is implied.

Both additions use the existing activity-owned draft and explicit Save or dirty
Back flow. The alert choice only stages gender; rotation can recover a pending
choice without applying it. The introduction is optional, can be cleared, trims
at Save, and preserves its content across an accepted local reopen. A newer
profile retires a stale draft; a failed write attempts to restore exactly the
previous snapshot, including absent optional keys. Home, assistant logic and
the P9 card do not read the new fields for behavior, and the app does not
transmit or use them to construct an account.

Focused host controls exercise native resource shape, the production draft
handoff, validation, stale owner, successful local reopen and rollback using
synthetic data. Android IME, rotation, visual parity and installed cold reopen,
and paired 2.7.6 behavior are **NOT_RUN**. The original account write
and region route remain **NOT_IMPLEMENTED** here.
