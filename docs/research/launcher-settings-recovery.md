# Launcher settings hierarchy recovery

**Scope:** [#14](https://github.com/Mustayot/Mimikko/issues/14), M150 and M151 (About under [#17](https://github.com/Mustayot/Mimikko/issues/17)). **Verdict:** PROVISIONAL L3 behavior. Historical visuals and official 2.7.6 Android comparison are NOT_RUN.

## Recovered source

The [L3 activity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LauncherSettingActivity.smali#L9-L12) registers `/launcher_settings/main`; on a new instance it [mounts the settings fragment](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/LauncherSettingActivity.smali#L43-L69). [The fragment](../../archived/decoded/smali_classes3/def/axh.smali#L2667-L2680) builds Launcher, System and App in that order.

| L3 branch | Recovered supported rows, in source order |
| --- | --- |
| [Launcher, 414–808](../../archived/decoded/smali_classes3/def/axh.smali#L414-L808) | [Icon pack and Icon cache](icon-pack-recovery.md) → local selection and confirmed derived-cache reset, Icon layout → existing M163, Drawer layout → M162, Screen transitions → M165, Quick menu → M167. These retain their existing screens, Back behavior and applicable preference writes. |
| [System, 808–991](../../archived/decoded/smali_classes3/def/axh.smali#L808-L991) | Default launcher → Android Home settings on request; Backup and restore → the existing local snapshot picker and preview in its own screen. |
| [App, 991–1140](../../archived/decoded/smali_classes3/def/axh.smali#L991-L1140) | App information → Android details for this package only, as in [the L3 intent](../../archived/decoded/smali_classes3/def/axh.smali#L1325-L1372); then [About Mimikko](#about-mimikko). |

The [L3 default-launcher action](../../archived/decoded/smali_classes3/def/axh.smali#L2397-L2426) uses its resolver. The candidate opens Android's own choice, never forces the role, and stays put if Android cannot open the action. It does not reproduce the M157 flow. The separate snapshot screen does not restore M159–M161's original list/editor; it reuses the current document and confirmation boundaries without changing any data or format.

Dock choice, float provider, Home lock, eye shield, Home Wi-Fi, lab, conditional notices/developer options and update checks are not represented as settings rows in this slice. The App heading identifies this build, not a claim that it is version 2.7.6. The previous personalization, Planner, Photo studio and generic Android app manager remain reachable in a separate Desktop tools footer destination. Nothing is opened on entry.

## About Mimikko

- [L3 P9 presenter](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L144-L152) binds the user card’s Settings click to [`/launcher_settings/main`](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L221-L225). The candidate already reaches M150 through the private settings owner; this change does not touch the card, its saved order or the launcher host.
- [M150 App rows](../../archived/decoded/smali_classes3/def/axh.smali#L1007-L1075) place M151 About after Android app information and before the online update check. The two former rows remain distinct; the update check is not added.
- [M151 binds layout `a2`](../../archived/decoded/res/layout/a2.xml) with five rows in this order: creator’s Weibo, official Weibo, official WeChat, official Tieba and official website. The candidate preserves default Chinese labels and the original public identifiers, 14 sp text, relative 1:1.5 columns and 10 dp spacing. Only the website is interactive. Do not infer social links from the displayed labels.
- [AboutActivity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/AboutActivity.smali#L28-L61) sends `ACTION_VIEW` to the fixed HTTPS address. Its `aX` binding uses [the 500 ms leading-edge window](../../archived/decoded/smali/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseActivity.smali#L63-L86). The candidate scopes the same window to one screen instance, limits the implicit handoff to browsable handlers and shows a local error rather than silently logging a missing or denied handler. No retries without a new tap, Intent extras, URI grants, inbound result, WebView or automatic request.
- The original tinted logo is not bundled. The maintained screen uses its own Back control, accessible website touch target, higher-contrast link and English labels. Recheck actual Back order, handler chooser, font scale, RTL, historical bar, skin, and original logo treatment on a matched Android profile. L3 XML confirms layout attributes and click target, not geometry after measurement or browser behavior. [Runtime record](../../app/README.md#about-mimikko-m151). M151 native information is distinct from the unavailable web route W7.

## Verification and limits

Native buttons retain their visible text, stable IDs and focus order. The three section headings use Android's heading semantics where available (API 28+). The host entry test compiles and invokes the actual private settings Activity and menu with Android test doubles: the seven navigation and focus cases fail on the old flat page and pass here, and stale root rows cannot dispatch after finish. It covers pane entry and return, local picker-only snapshots, both safe Android Settings intents and rejection, intact maintained tools and native row semantics. The maintained JVM tests check section and row order, utility separation, and unique row identities. No radio, login, file contents or device were used.

Verify against an authorized official installation: row labels, conditional visibility, artwork and spacing, shared heading treatment, D-pad and TalkBack order, system settings and Back, accessibility at large text sizes, and relaunch from each original entry. Physical Android, L1 behavior and 1:1 acceptance are NOT_RUN.
