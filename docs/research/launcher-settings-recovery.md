# Launcher settings hierarchy recovery

**Scope:** [#14](https://github.com/Mustayot/Mimikko/issues/14), M150 and M151 (About under [#17](https://github.com/Mustayot/Mimikko/issues/17)). **Verdict:** PROVISIONAL L3 behavior. Historical visuals and official 2.7.6 Android comparison are NOT_RUN.

## Recovered source

The [L3 activity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LauncherSettingActivity.smali#L9-L12) registers `/launcher_settings/main`; on a new instance it [mounts the settings fragment](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LauncherSettingActivity.smali#L43-L69). [The fragment](../../archived/decoded/smali_classes3/def/axh.smali#L2667-L2680) builds Launcher, System and App in that order.

| L3 branch | Recovered supported rows, in source order |
| --- | --- |
| [Launcher, 414–808](../../archived/decoded/smali_classes3/def/axh.smali#L414-L808) | [Icon pack and Icon cache](icon-pack-recovery.md) → local selection and confirmed derived-cache reset, Icon layout → existing M163, [Drawer icon](#drawer-icon) → P3, Drawer layout → M162, Screen transitions → M165, Quick menu → M167, [Eye comfort → M268](home-tint.md). These retain their existing screens, Back behavior and applicable preference writes. |
| [System, 808–991](../../archived/decoded/smali_classes3/def/axh.smali#L808-L991) | Default launcher → Android Home settings on request; Backup and restore → the existing local snapshot picker and preview in its own screen. |
| [App, 991–1140](../../archived/decoded/smali_classes3/def/axh.smali#L991-L1140) | App information → Android details for this package only, as in [the L3 intent](../../archived/decoded/smali_classes3/def/axh.smali#L1325-L1372); then [About Mimikko](#about-mimikko). |

The [L3 default-launcher action](../../archived/decoded/smali_classes3/def/axh.smali#L2397-L2426) uses its resolver. The candidate opens Android's own choice, never forces the role, and stays put if Android cannot open the action. It does not reproduce the M157 flow. The separate snapshot screen does not restore M159–M161's original list/editor; it reuses the current document and confirmation boundaries without changing any data or format.

Float provider, Home lock, Home Wi-Fi, lab, the notification-listener notice, developer options and update checks are not represented as settings rows in this slice. The App heading identifies this build, not a claim that it is version 2.7.6. The previous personalization, Planner, Photo studio and generic Android app manager remain reachable in a separate Desktop tools footer destination. Nothing is opened on entry.

## Settings surface and shared container

[verified, L3 static] [LauncherSettingActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LauncherSettingActivity.java) uses `activity_launcher_setting` ([au](../../archived/decoded/res/layout/au.xml)). Its two [ff](../../archived/decoded/res/layout/ff.xml) slots are uninflated notices, not ordinary rows. [Drawer](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/DrawerSettingActivity.java) and [Quick menu](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuickMenuSettingActivity.java) use the [bq settings container](../../archived/decoded/res/layout/bq.xml), as do [M163 and M165](classic-surfaces.md). Both containers include [db](../../archived/decoded/res/layout/db.xml): white bar, action-bar-sized navigation and a centered 16 sp title (`d_`, `ko`). The reference [field map](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/b.java) and [public IDs](../../archived/decoded/res/values/public.xml) connect named members to the frozen resources.

[verified, L3 static] [LauncherSettingFragment](../../reference/source/def/LauncherSettingFragment.java) binds the category and each icon/title/description tuple through [PreferenceItem](../../reference/source/def/PreferenceItem.java). [ki](../../archived/decoded/res/layout/ki.xml), [k9](../../archived/decoded/res/layout/k9.xml), [kb](../../archived/decoded/res/layout/kb.xml) and [kg](../../archived/decoded/res/layout/kg.xml) supply list padding, category geometry, action rows and the conditional icon slot. The [category marker](../../archived/decoded/res/drawable/m8.xml) is 3 × 21 dp. The [h7/h8 styles](../../archived/decoded/res/values/styles.xml) specify 11/13 sp, not the toolbar title size. See [dimensions](../../archived/decoded/res/values/dimens.xml) m6/m7 and [colors](../../archived/decoded/res/values/colors.xml) da/ko/kr/c_.

[provisional] Use the [shared shell](../../app/src/main/res/layout/launcher_settings_shell.xml), [category](../../app/src/main/res/layout/launcher_settings_category.xml) and [rows](../../app/src/main/res/layout/launcher_setting_row.xml) in the maintained private activity instead of the legacy skin, router, support fragments and elastic recycler. Keep one focusable button role per row, stable IDs, line wrapping instead of marquee, conditional actions absent and the separate tools footer. Summaries describe supported local behavior, not unavailable services. Back is explicit even at the root; the navigation glyph is a platform fallback unless original art is enabled. Child controllers still own their writes. M167 now has its own page on this path; P6 keeps its in-menu dialog for return to the live layer.

[provisional, local only] [Optional art](../../app/README.md#private-settings-art-comparison) uses the twelve matched 28 dp row vectors and the db navigation vector from the existing L3 archive, plus the qualified drawer inputs below. This is neither L1 equivalence nor new distribution permission. Default builds leave the icon slots collapsed. Do not add the disabled floating provider as an unconditional setting. Next compare M150 section/row order, toolbar, focus, large text, system and toolbar Back, nested M162/M163/M165/M167, optional providers and the original entry layers before accepting any screen.

## Default Home reminder

[verified, L3 static] [axh.onResume](../../archived/decoded/smali_classes3/def/axh.smali#L3004-L3019)
refreshes [afw](../../archived/decoded/smali_classes3/def/axh.smali#L1611-L1805).
[au](../../archived/decoded/res/layout/au.xml) puts ff between the toolbar and content;
[g5](../../archived/decoded/res/layout/g5.xml) supplies the pink surface, title and summary
(pj/pi, including the original wording), white icon and separate close action.
Closing writes only settings_key_never_show_launcher_default (initially false).
A held role hides the tip without dismissing it. The Huawei exception in
[avq.df](../../archived/decoded/smali_classes3/def/avq.smali) tests
[API 27 or greater](../../archived/decoded/smali_classes3/def/avr.smali#L30-L51).

[provisional] [DefaultHomeNotice](../../app/src/main/java/com/android/launcher3/DefaultHomeNotice.java)
rechecks the guide's HomeChoice on resume and taps; the ordinary row and notice use
the same explicit Home settings and offline fallback. A canceled trip is not a grant.
No automatic handoff, role mutation or dismissal on resume. Large targets and ordinary-build
artwork differ. Private comparison uses the original verified tip and close vectors.
ColorOS, Vivo and YunOS exceptions remain unqualified. The second ff slot is intentionally
absent: [afx/afy/afz](../../archived/decoded/smali_classes3/def/axh.smali#L1806-L2070)
concern notification **listener** access, not posting reminders. No listener exists
in the maintained manifest. Do not request unrelated access.

[verified, host] [Replay](../../tests/ci/test_settings_home_notice.py) checks binding, dismissal,
role return, reentry and stale actions against doubles. Focused AAPT2 links for ordinary
and private resources and API 35 Java compilation of the notice and HomeChoice passed.
Android, picker, rotation, small-window layout and paired L1 are NOT_RUN. No current
classic replay checkpoint covers this path.

## Drawer icon

[verified, static] Build Tools 35.0.0 `dexdump -d`, `aapt2 dump resources` and `aapt2 dump xmltree` on the [pinned L1 sample](classic-reference.md#reference-pins) corroborate these L3 bindings:

- [M150](../../archived/decoded/smali_classes3/def/axh.smali#L1146-L1261) uses two columns and separate OK and Cancel. The [row](../../archived/decoded/res/layout/ft.xml) has a 67 dp image and 13 dp mark. L1 strings `a4v` and `a4x` label the setting and dialog. [Docks](../../archived/decoded/smali/com/mimikko/common/config/enums/Docks.smali#L35-L113) maps the four choices in order to types 0, 1, 2, **4**, not 3. The corresponding L1 xxhdpi files under `r/e/` are `uw.png`, `ut.png`, `uu.png`, `uv.png`; each matched its L3 counterpart byte for byte.
- [OK](../../archived/decoded/smali_classes3/def/axh.smali#L2208-L2244) writes through [settings utilities](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/utils/b.smali#L244-L261). The key is `settings_key_dock_bar`, default 0. [Hotseat.iz](../../archived/decoded/smali/com/android/launcher3/Hotseat.smali#L385-L444) applies a square top drawable to the existing All Apps button, not a replacement dock or a grid transaction.

[verified, source] [DockIcons](../../app/src/main/java/com/android/launcher3/DockIcons.java) hashes the complete, length-bounded L1 stream before opening its four contiguous image records (byte interval [72623215, 72637367)). Only their concatenated PNG bytes and the confirmed type are persisted in private preferences. The aggregate digest is checked again on reload. No APK installation, vendor code, legacy resource IDs, user data migration or retained document access. This local provisioning step follows the [material boundary](../development/third-party-material.md); it is not part of the historical dialog.

[verified, host only] [Selection tests](../../app/src/test/java/com/android/launcher3/DockSelectionTest.java) exercise cancellation, late callbacks, confirmation and reopening. With Android doubles and local L1 input, the actual chooser and [button binding](../../app/src/main/java/com/android/launcher3/DockButton.java) delivered each PNG to the top drawable after reopening. Invalid media left the stock button in place. No Android rendering was measured.

[verified, source] The [private comparison overlay](../../app/local-settings-art.gradle) concatenates only the four archived xxhdpi images in **ut, uu, uv, uw** byte order. It verifies the same 14,528 bytes and SHA-256 as the existing import, before staging an unmodified raw bundle. [DockButton](../../app/src/main/java/com/android/launcher3/DockButton.java) revalidates length, no trailing data and digest before use on attach and in the picker. It does not import or persist the packaged bytes. The type-to-image mapping is unchanged and not ordinal. The ordinary build still uses the separate verified document route.

[verified, L3 static] The original [ft](../../archived/decoded/res/layout/ft.xml) and [cd](../../archived/decoded/res/drawable/cd.xml) select the original 13 dp [checked](../../archived/decoded/res/drawable/m7.xml) and [unchecked](../../archived/decoded/res/drawable/m9.xml) vectors. The private resource step verifies these four XMLs and remaps only the local IDs, references, selectable background and transparent color. The [chooser](../../app/src/main/java/com/android/launcher3/DockChooser.java) inflates that row, leaves its 67 dp image and mark noninteractive, and uses a transparent, full-cell native checkbox target. Cancel does not publish. On confirmation of already-available art, only the type is written. No changes to layout ranks, handlers or installed-app qualification.

[verified, isolated host] An ad hoc Robolectric 4.14.1 native-graphics smoke test (SDK 35, xhdpi) inflated the Settings shell and wired its drawer action to the chooser, and separately attached the production button binder to a TextView. The comparison configuration displayed four distinct nonempty icons and updated the selection mark, retained only the confirmed type across reattach, and discarded cancellation. The ordinary configuration retained the stock drawable and invoked the import callback. This was not the full Launcher process or a device run.

[Provisional, ordinary] [M150 now presents all four drawer marks directly](ordinary-drawer-icon.md)
without needing an APK. Both the chooser and the native All Apps button
prefer qualified bundled/imported artwork and otherwise share source-vector
renditions. Only its confirmed type changes; Cancel, preview, and optional
local artwork stay separate.

[unverified] M46 replay does not cover this branch. On a matched offline Home profile compare fresh and saved selections, rejected input, Back, OK, restart, rotation, focus, icon sizing and both click and long press on a populated dock. Check neighboring items and ranks before and after. Without the private overlay the candidate uses native checkboxes, contrast plates and the optional document route; ordinary selection does not require it. Device behavior, styling and 1:1 acceptance remain NOT_RUN.

### Confirm or cancel from the current Drawer icon chooser

[Verified, L3 static] The [M150 dialog](../../reference/source/def/LauncherSettingFragment.java#L267-L323)
lets the current grid select a draft. OK publishes that type and then closes;
Cancel restores the committed selection and closes without publishing.

[Provisional] Settings → Drawer icon keeps the four source-ordered choices.
The visible and focused native controls own OK and Cancel and retire the
dialog before finishing the current action. A covered or retired callback
cannot publish a preview, revive a canceled draft, or open the optional
local-artwork explanation. Explicit confirmation of that explanation still
opens the existing document picker once. The saved type, artwork handling,
All Apps rank and Home layout are unchanged.

[Verified, host] The [ordinary chooser probe](../../tests/ci/test_ordinary_dock_chooser.py)
runs the maintained dialog, draft and native Home binding in sequence.
Unchanged main `25c511f0` writes from a covered OK. The candidate refuses
covered and foreign controls, leaves Cancel write-free even while dismissal
is pending, and keeps the live and cold-reopen selection path. Imported file
contents, installed Android focus and paired 2.7.6 are **NOT_RUN**. The
current Classic replay does not exercise this dialog.

## Installed version in the App section

[Verified, L3 static] [`LauncherSettingFragment.afn`](../../reference/source/def/LauncherSettingFragment.java#L185-L195)
puts **当前版本号** after About and the network-backed version check. It
uses the `版本 ` prefix, disables the row, and
[`bgp.getAppVersionName`](../../archived/decoded/smali_classes3/def/bgp.smali#L335-L372)
reads `PackageInfo.versionName` for the Activity’s own package.

[Provisional] The maintained P9 → Settings App section keeps App information
and About as separate actions and shows the installed build’s version after
them. It does not report the target 2.7.6 version or query an update provider.
Version unavailable is local feedback if Android cannot supply a name. The
row is readable by accessibility services but has no button role or click
action; App information, About and their Back paths are unchanged. No
original icon or online version check is included.

Run `python3 -B -m unittest discover -s tests/ci -p test_launcher_installed_version.py`
for source routing, bilingual resource and exact row metadata controls.
Installed UI/accessibility and paired 2.7.6 remain **NOT_RUN**.

## About Mimikko

- [L3 P9 presenter](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L144-L152) binds the user card’s Settings click to [`/launcher_settings/main`](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L221-L225). The candidate already reaches M150 through the private settings owner; this change does not touch the card, its saved order or the launcher host.
- [M150 App rows](../../archived/decoded/smali_classes3/def/axh.smali#L1007-L1075) place M151 About after Android app information and before the online update check. The two former rows remain distinct; the update check is not added.
- [M151 binds layout `a2`](../../archived/decoded/res/layout/a2.xml) with five rows in this order: creator’s Weibo, official Weibo, official WeChat, official Tieba and official website. The candidate preserves default Chinese labels and the original public identifiers, 14 sp text, relative 1:1.5 columns and 10 dp spacing. Only the website is interactive. Do not infer social links from the displayed labels.
- [AboutActivity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity.smali#L28-L61) sends `ACTION_VIEW` to the fixed HTTPS address. Its `aX` binding uses [the 500 ms leading-edge window](../../archived/decoded/smali/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity.smali#L63-L86). The candidate scopes the same window to one screen instance, limits the implicit handoff to browsable handlers and shows a local error rather than silently logging a missing or denied handler. No retries without a new tap, Intent extras, URI grants, inbound result, WebView or automatic request.
- The original tinted logo is not bundled. The maintained screen uses its own Back control, accessible website touch target, higher-contrast link and English labels. Recheck actual Back order, handler chooser, font scale, RTL, historical bar, skin, and original logo treatment on a matched Android profile. L3 XML confirms layout attributes and click target, not geometry after measurement or browser behavior. [Runtime record](../../app/README.md#about-mimikko-m151). M151 native information is distinct from the unavailable web route W7.

## Connected offline settings journeys

[provisional] The M150 Default launcher row still tries Android's exact Home
Settings action first. A missing or denied handler opens a private M157-style
fallback in the shared toolbar. The original
[activity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/SetDefaultGuideActivity.java)
loaded remote instructions; the fallback instead keeps the local settings path
visible, with an explicit action for OS Default apps and one general Settings
fallback. No embedded web content, role inference, permission grant, automatic
retry or account prompt. Back returns to M150.

[verified, L3 static] The [M150 gate](../../archived/decoded/smali_classes3/def/axh.smali#L620-L673)
uses `IFloatBallProvider.isEnable()`, and the frozen
[provider](../../reference/source/com/mimikko/mimikkoui/float_ball/FloatBallProviderImpl.java)
returns false. Do not add an always-visible M150 row. The separate Desktop
tools footer reaches the existing local M164 adaptation as a shared-toolbar
pane, with its opt-in toggle, 17 colors and inert preview. It cannot display
an overlay over other apps and does not request that permission.

[provisional] Backup and restore now use the same fixed toolbar, body and
Back route as the settings shell. The backup scope, picker, ordering, private
records and replacement confirmation are unchanged. A return to the mounted
backup list does not rebuild it. The local M188 editor restores unfinished
text, accepted date and occupation when its settings owner is recreated
against the same raw initial profile. No write, retry, pending picker or
confirmation is restored. A stale or malformed draft is rejected and cannot
replace a concurrent edit. The separate Services owner is unchanged.

[verified, host] Strict offline incremental API 35 compilation with
`:app:compileDebugJavaWithJavac` and the filtered `:app:testDebugUnitTest`
passed 38 settings, role, backup, profile and float tests with no skips.
The [system routing probe](../../tests/ci/test_settings_system_route.py)
passed the missing and denied handlers, explicit secondary actions and
double rejection against exact Java methods and Intent doubles. It rejects
automatically opening Default apps instead of showing the fallback pane.
No APK was assembled for this checkpoint.

[unverified] Observe missing and denied platform handlers, the actual Android
Default apps picker and return, cold settings entry, float state and tint on
Home, configuration change during profile editing, and the new-backup/picker
return through the real Android toolbar. Official M157 web content and
cross-app M164, M188 account semantics and paired runtime remain out of scope
for this checkpoint, not accepted.

## Verification and limits

The original host exercise below covered the earlier native-button adaptation. The current two-line rows retain the stable IDs and focus order. The three section headings use Android's heading semantics where available (API 28+). The host entry test compiles and invokes the actual private settings Activity and menu with Android test doubles: the seven navigation and focus cases fail on the old flat page and pass here, and stale root rows cannot dispatch after finish. It covers pane entry and return, local picker-only snapshots, both safe Android Settings intents and rejection, intact maintained tools and native row semantics. The maintained JVM tests check section and row order, utility separation, and unique row identities. No radio, login, file contents or device were used.

Verify against an authorized official installation: row labels, conditional visibility, artwork and spacing, shared heading treatment, D-pad and TalkBack order, system settings and Back, accessibility at large text sizes, and relaunch from each original entry. Physical Android, L1 behavior and 1:1 acceptance are NOT_RUN.
