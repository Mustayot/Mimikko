# Classic surface index

This is the static index of the [reference ledger](classic-reference.md), not another release checklist. It points to **individual records** in the preserved inputs at [6348b0a](https://github.com/Mustayot/Mimikko/commit/6348b0a3de24d6aeebeaecdadf3141ab47680d60). A range is a lookup shortcut: score each member separately, never the group. Keys apply only to this revision. Preserve the key when adding an L1 counterpart; assign new keys for L1-only discoveries. Do not normalize obfuscated names or copy protected content.

**Common fields for every key until superseded:** [verified] L3 declaration only where linked below, not an observation. [unverified] L1 existence, reachability and historical default UNKNOWN; L1, L3 and candidate runtime NOT_RUN; fidelity BLOCKED on L1 evidence; no matched assets or item-specific exceptions. [reported] Candidate notes summarize [the implementation matrix](recovery-status.md#feature-coverage), not fresh tests. Unknown means no corresponding result established. #33 owns presentation across owner issues; #18 retests on one integrated candidate. Apply the [paired procedure](../development/build-and-test.md#product-runtime-evidence) to each reachable state. Preserve unclassified entries and prove non-user-facing status before excluding anything.

## Screen leads

[verified] M is the 1-based line in the [L3 manifest](../../archived/decoded/AndroidManifest.xml). The table covers 120 activity declarations plus M170, a payment **alias** of M169. Class names are exact short names; proposed journeys and issue routing are [inferred]. Components include SDK handoffs, not necessarily 121 screens. Inspect via ordinary reachable UI only. Do not invoke hidden activities, send messages, contact services or install updates.

| M key and declaration | Owner | What to trace | Candidate gap |
| --- | --- | --- | --- |
| M46 `MimikkoStartActivity`, M56 `MimikkoLauncher`, M143 `GuideActivity`, M144 `NewFeaturesActivity`, M317 `ResolverEmuiActivity`, M318 `SetDefDskGuideActivity` | #10 | Icon vs Home, first-run guide, update notice, OEM/default guide; decline, select, Back, next launch | Setup only; original guides and resolution unproven |
| M63 `SettingsActivity`, M150 `LauncherSettingActivity`, M152 `HomeWifiActivity`, M153 `LocationPremissionActivity`, M158 `DevelopActivity`, M162 `DrawerSettingActivity`, M163 `DesktopSettingActivity`, M164 `FloatBallSettingActivity`, M165 `ScrollSettingActivity`, M166 `LauncherLabActivity`, M167 `QuickMenuSettingActivity` | #14 | System vs launcher settings, home Wi-Fi, location refusal, developer and lab visibility, drawer, desktop, float, scroll, quick menu | Independent controls; defaults and gate conditions unknown |
| M76 `AppHiderActivity`, M84 `AppHiderPasswordActivity`, M115 `AddItemActivity` | #12 | Hidden-app indicator, local password prompt/cancel, item confirmation, removal and relaunch | Visibility control only; original password flow unproven |
| M122 `MyServantActivity`, M123 `MyServantSettingActivity`, M124 `ServantChooseActivity`, M125 `SDCardPermissionActivity`, M126 `ServantNoticeSettingActivity`, M127 `AppearanceListActivity`, M128 `ServantPageActivity` | #11 | Character page, settings, choose, storage refusal, notice, outfit list, preview/back/apply and return | Test birds only; original renderer/content missing |
| M134 `ServantDebugActivity` | #11 | Determine whether debug UI is user-reachable from normal navigation | Unknown; do not expose by assumption |
| M145 `BangumiCenterActivity`, M146 `BangumiSearchActivity` | #17 | Anime center, schedule, search, no results, details and return | Historical catalog absent |
| M147 `ServiceCardEditActivity`, M309 `CityPickerActivity` | #13 | Edit service card order; city picker permission, manual city and refresh | Local cards and weather fixture |
| M151 `AboutActivity`, M154 `HelpActivity`, M155 `HelpListActivity`, M156 `QuestionActivity`, M157 `SetDefaultGuideActivity` | #17 | About, help index/list, question, default guide; inspect offline and missing handler | Independent guides only |
| M159 `BackupListActivity`, M160 `RestoreBackupActivity`, M161 `NewBackupActivity` | #14 | List, create, restore, cancel, partial or mismatched snapshot | Partial local snapshots |
| M169 `PaymentActivity`, M170 `WXPayEntryActivity`, M322 `H5PayActivity`, M323 `H5AuthActivity`, M324 `PayResultActivity`, M329 `AlipayResultActivity` | #16 | Payment shell, alias, result and authorization boundaries; compare presentation only, no real SDK route | D1 applies; no historical transaction UI demonstrated |
| M171 `WXEntryActivity`, M172 `WBShareCallBackActivity`, M173 `WbShareTransActivity`, M179 `AuthActivity`, M187 `AssistActivity` | #17 | Separate share vs account handoff, dismissal, missing provider and return; coordinate #15 | Local postcard only; no live OAuth or share |
| M188 `UserInfoActivity`, M199 `UserTitleActivity`, M201 `InviteFriendsActivity`, M213 `UserCenterActivity` | #15 | Profile, user title, invite, center, guest and signed-state differences | Local profile, not original account semantics |
| M189 `LoginActivity`, M190 `RegisterActivity`, M191 `ChangePasswordActivity`, M192 `FindPasswordByPhoneActivity`, M193 `FindPasswordByEmailActivity`, M194 `BindPhoneActivity`, M195 `BindEmailActivity`, M196 `BindOAuthActivity`, M197 `UnbindByPhoneActivity`, M198 `UnbindByEmailActivity`, M204 `SecurityCenterActivity`, M205 `ChangeBindActivity`, M214 `VerifyUserActivity` | #15 | Account entry, registration, recovery, binding, verification, refusal, security center and session loss; inspect offline UI only | D2 applies; original states unresolved |
| M200 `VipDetailActivity`, M206 `MyAwardActivity`, M212 `TaskCenterActivity` | #16 | Membership detail, awards, task groups, claimed vs unavailable and history | Free benefits and replacement missions only |
| M202 `CustomSkinActivity`, M203 `SelectedSkinActivity` | #14 | Create/select theme, cancel, apply and restart | Independent theme only |
| M207 `FeedbackActivity`, M208 `FeedbackListActivity`, M209 `FeedbackRelenishActivity`, M210 `FeedbackDetailActivity`, M211 `PhotoBrowserActivity` | #17 | Feedback draft, list, supplement, detail, photo preview and cancel; no submission | Original thread and attachment states unverified |
| M217 `ScheduleAllTasksActivity`, M218 `AudioPickActivity`, M219 `ScheduleActivity`, M220 `ScheduleNewTaskActivity`, M221 `ScheduleEditActivity`, M222 `AlarmScreenActivity` | #14 | All tasks, audio picker, schedule, add/edit, alarm display, recurrence and dismiss | Local planner and reminder only |
| M223 `SignActivity`, M224 `ReplenishSignActivity`, M225 `SignRecordActivity`, M226 `ReSignActivity` | #16 | Sign, make-up, history and re-sign as distinct routes; day rollover and retry | Replacement journal and prizes |
| M227 `WallpaperCategoryActivity`, M228 `WallpaperCollectionActivity`, M229 `WallpaperListActivity`, M230 `WallpaperPickerActivity`, M231 `WallpaperSearchResultActivity`, M232 `WallpaperSpecialActivity`, M233 `WallpaperSearchActivity`, M234 `WallpaperSettingActivity`, M235 `WallpaperMainActivity` | #17 | Wallpaper category, collection, list, picker, results, special, search, settings and home; preview/cancel/apply | Two independent scenes only |
| M242 `DailyShareActivity`, M243 `DailyAmwayDetailActivity`, M244 `DailyAmwayListActivity`, M245 `NewsActivity`, M246 `NewsDetailActivity`, M247 `NewsSearchActivity`, M248 `GameActivity`, M249 `ShareActivity` | #17 | Daily share, recommendation detail/list, news/detail/search, game, share sheet; Back and offline | Independent content, text postcard and game |
| M250 `CommodityRecommendationActivity`, M251 `WebShopActivity` | #16 | Recommendation, web shop, listing, detail, ownership, preview, cancel and local access | Original catalog and web content missing |
| M252 `NoteEditActivity`, M258 `NoteTodoActivity`, M266 `ScreenShootActivity`, M268 `EyeShieldSettingActivity` | #14 | Rich note, to-do, screenshot and eye shield; cross-app scope, refusal and return | Text planner, Home-only controls; capture not demonstrated |
| M273 `SchemeFilterActivity`, M287 `UpgradeActivity`, M330 `BetaActivity` | #17 | Resolve internal route, unknown destination and version prompt without updating or opening external services | Original reachability and policy unresolved |
| M292 `VideoActivity`, M310 `VideoPlayerActivity` | #17 | Separate media players, error, pause, rotate and return | Playback surfaces unverified |
| M300 `AlbumActivity`, M301 `GalleryActivity`, M302 `GalleryAlbumActivity`, M303 `CameraActivity`, M304 `DurbanActivity` | #14 | Album, gallery, album selection, camera, filter editor, cancellation, orientation, save and denied access | Independent picker, thumbnail and filter only |

## Service leads

[verified] E1 through E116 are the 1-based positions in the pinned [contract array](../../data/contracts/retrofit-endpoints.json) (`endpoints`, in file order). Example: E48 is the character reward exchange, not the store. Preserve separate declarations for the same path and both dynamic entries. [inferred] Use each as a search lead for a visible transition, not an instruction to use a backend. Reconcile the owning screen, local result and failure state or document why no user journey exists. A fixture or equivalent is a testing aid only.

| E indices | Owner | Comparison | Candidate family |
| --- | --- | --- | --- |
| 1–3, 5–6 | #17 | Feedback add/list/detail, comments and supplements | Unknown |
| 4, 10–13, 35–37, 39–41 | #11 | Skin metadata, owned items, full/nickname/sound packs, tools visibility, list, default, level/voice checks and language | Fixture |
| 7, 18–21, 24–29 | #17 | Latest articles, help types/common entries/introduction, daily recommendations, news dates, search and categories | Equivalent |
| 8–9, 14–16, 58–61, 68, 71–72, 88 | #16 | Commodity and membership state, exchange items/history, mission groups, recharge missions, draws, VIP level and details | Fixture |
| 17, 30–34, 47, 49, 51–57, 70 | #16 | Monthly games, sign information and rule variants, calendar window, sharing, remaining make-ups, action history, re-sign and claim | Fixture |
| 22–23, 38, 62–67, 69, 73–87, 89–97, 99–103 | #15 | Invite limits, upload stages, title, profile/avatar, session, binding, registration, password recovery, identity verification and user experience points | Partial |
| 42–46 | #17 | Anime hot terms, saved IDs, fuzzy search and today lists under two owners | Unknown |
| 48, 50, 98 | #15 | Exchange, instance state and companion status; compare displayed level, energy and pending reward before/after | Fixture |
| 104–111 | #17 | Wallpaper categories, collections, keywords, tags, category and collection result pages | Fixture |
| 112–116 | #13 | Weather, city, forecast and two dynamic destinations; destinations unresolved | Fixture |

[reported] Additional web surfaces from [network recovery](network-data-recovery.md) §7: W1 store (#16), W2 announcement/check-in board (#16), W3 wallpaper list (#17), W4 daily sharing (#17), W5 buzz article (#17), W6 sign rules (#16), W7 about (#17), W8 notice (#17), W9 default guide (#17). Content, routing, original response data and historical defaults remain unresolved. Keep web states distinct even where native leads overlap. Record loading, empty, cached, absent, failure and back-stack state separately. Original content missing; a working local link is insufficient.

## Resource leads

[verified] R plus the exact public ID is the key, e.g. R0x7f0d0000. Each line of [public.xml](../../archived/decoded/res/values/public.xml) in these ranges supplies the individual type, name and ID. Declaration order is not numeric order. Follow each use and configuration-qualified value to the owning screen; record locale, density, orientation, theme, selected/enabled state and animation frame separately. #33 owns unresolved keys until routed. Candidate correspondence UNKNOWN. These are **L3 identifiers**, not evidence that an asset exists in L1 or can be reused. Neither identical numeric IDs nor visually similar replacements prove a match.

| Type | Lines | Minimum and maximum ID | Entries |
| --- | ---: | --- | ---: |
| `anim` | 3–57 | `0x7f010000` to `0x7f010036` | 55 |
| `animator` | 58–77 | `0x7f020000` to `0x7f020013` | 20 |
| `array` | 78–100 | `0x7f030000` to `0x7f030016` | 23 |
| `attr` | 101–1058 | `0x7f040000` to `0x7f0403bd` | 958 |
| `bool` | 1059–1069 | `0x7f050000` to `0x7f05000a` | 11 |
| `color` | 1070–1559 | `0x7f060000` to `0x7f0601e9` | 490 |
| `dimen` | 1560–2152 | `0x7f070000` to `0x7f070250` | 593 |
| `drawable` | 2153–3386 | `0x7f080000` to `0x7f0804d1` | 1234 |
| `fraction` | 3387–3387 | `0x7f090000` to `0x7f090000` | 1 |
| `id` | 3388–5025 | `0x7f0a0000` to `0x7f0a0665` | 1638 |
| `integer` | 5026–5072 | `0x7f0b0000` to `0x7f0b002e` | 47 |
| `interpolator` | 5073–5082 | `0x7f0c0000` to `0x7f0c0009` | 10 |
| `layout` | 5083–5567 | `0x7f0d0000` to `0x7f0d01e4` | 485 |
| `menu` | 5568–5576 | `0x7f0e0000` to `0x7f0e0008` | 9 |
| `mipmap` | 5577–5586 | `0x7f0f0000` to `0x7f0f0009` | 10 |
| `plurals` | 5587–5592 | `0x7f100000` to `0x7f100005` | 6 |
| `raw` | 5593–5601 | `0x7f110000` to `0x7f110008` | 9 |
| `string` | 5602–7179 | `0x7f120000` to `0x7f120629` | 1578 |
| `style` | 7180–7864 | `0x7f130000` to `0x7f1302ac` | 685 |
| `xml` | 7865–7897 | `0x7f150000` to `0x7f150020` | 33 |

[reported] The [table reconciliation](../../experiments/gradle-recovery/reports/resource-table-reconciliation.md) §4 identifies eight more L3 private drawable keys R0x7f0804d2 through R0x7f0804d9 (`cover_0` through `cover_7`). The public index does not enumerate private entries, physical variants, font files, assets outside the resource table or downloaded content. No navigation or font type here does not imply no navigation graph or custom fonts. Inventory those separately from the actual L1 file and UI. Compare menu items, dialog buttons, labels, icons, dimensions, typography, audio, transition start/end and interrupted animations, not just base layouts.

## Settings and menu leads

[verified] K is the line in [SettingsConstant](../../archived/decoded/smali/com/mimikko/common/settings/b.smali). Prepend `settings_key_` to the suffix except K71, given in full. Treat each independently, including routing flags, not as proof of a user preference. [reported] The maintained controls are independent, not historical defaults. #14 coordinates with #12 on controls, #11 on reactions and #16/#17 on local destinations. Never use historical service URLs as test destinations.

| Owner | Keys |
| --- | --- |
| #12 | K7 `folder_icon_type`, K9 `applist_per_col`, K11 `applist_row_per_page`, K13 `applist_background_color`, K15 `applist_icon_text_color`, K17 `applist_icon_text_size`, K19 `applist_blur_radius` |
| #14 | K25 `effect_type`, K27 `servant_effect_enable`, K31 `enable_scroll_wallpaper`, K35 `enable_adaptation_light_wallpaper`, K39 `dock_bar`, K41 `desktop_grid_size_id`, K45 `desktop_icon_size_scale`, K47 `desktop_icon_text_size_scale` |
| #12 | K49 `shortcut_animate_out_duration`, K51 `enable_lock_home_key`, K55 `never_show_launcher_default`, K57 `never_show_launcher_notification`, K59 `quick_menu_type`, K61 `new_quick_menu_velocity`, K69 `quick_menu_show_label` |
| #14 | K71 `setting_key_is_develop`, K73 `use_cache`, K75 `shop_url`, K77 `news_url`, K79 `amway_url`, K81 `game_url`, K83 `web_shop_url`, K85 `shop_detail_url`, K87 `news_detail_url`, K89 `amway_detail_url` |
| #14 | K91 `random_probability`, K93 `min_trigger_millis`, K95 `enable_left_drawer`, K97 `enable_game_btn`, K99 `test_use_note_html`, K101 `shortcut_animate_in_duration` |

[verified] The following are L3 **read fallbacks**, not observations of a fresh installation. An earlier write or configuration selection can override them. Trace the [preference reader](../../archived/decoded/smali/com/mimikko/common/utils/h.smali) lines 35–46 and 159–170, [resource fields](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/b$c.smali), [arrays](../../archived/decoded/res/values/arrays.xml) and [strings](../../archived/decoded/res/values/strings.xml).

| Screen | Static fallback or branch | Matched observation needed |
| --- | --- | --- |
| M163 [desktop](../../archived/decoded/smali_classes3/def/axd.smali) lines 112–176, 252–258, 480–499 | K41 ID 2. IDs 1–6 map to 4x4, 5x4, 4x5, 5x5, 6x4, 6x5; large-grid array contains 5 and 6. K45 and K47 each read 100 | First selection, allowed dimensions by display, icon and label scale, overflow and restart |
| M165 [scroll](../../archived/decoded/smali_classes3/def/axk.smali) lines 314–350, 360–430 | K27 false. K25 first entry 0. Array pairing in storage order: classic 0, bounce 1, fade 2, stack 7, cube 4, rotate 8, wheel 3 | Compare actual display order separately, transition direction, duration, wallpaper and character participation |
| M167 [quick menu](../../archived/decoded/smali_classes3/def/axj.smali) lines 293–355 | K61 velocity 0, K59 type 1, K69 label true | Verify selected version and speed labels, opening threshold, visible labels and interrupted animation |

[verified] M162, M163, M165 and M167 refer to the [settings container](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/b$l.smali) `activity_settings_fragment`, R0x7f0d005a. [Layout bq](../../archived/decoded/res/layout/bq.xml) includes `db` and a full-size frame `km`. The shared layout does not identify the controls in each fragment. Check header, selection dialog, Cancel, Back and persisted change separately.

[verified] Menu resources U plus filename under `archived/decoded/res/menu/`, with item positions 1-based in declaration order. English glosses, not approved replacement text. Owner #33 with the matching screen owner. Candidate mapping UNKNOWN.

| Key | Item leads, in order |
| --- | --- |
| Ua, Uc | Done in each; do not conflate the two |
| Ub | Take photo; record video |
| Ud, Uf | Add; confirm, respectively |
| Ue | All anime; following |
| Ug | Daily picks; discover |
| Uh | Search; new folder; stationery selection; store |
| Ui | Membership; profile; tasks |

## Sources

- [Drawer](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/DrawerSettingActivity.smali), [desktop](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/DesktopSettingActivity.smali), [scroll](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/ScrollSettingActivity.smali) and [quick-menu](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuickMenuSettingActivity.smali) hosts, linked fragments, constants, resources and preferences above.
- `archived/decoded/res/menu/a.xml` through `i.xml`, `archived/decoded/res/values/strings.xml`, [resource comparison](../../experiments/gradle-recovery/reports/resource-table-reconciliation.md) §4.

- [Reference pins and verdicts](classic-reference.md), [feature coverage](recovery-status.md#feature-coverage), [module map](../architecture/overview.md) §§3–4.
- [L3 manifest](../../archived/decoded/AndroidManifest.xml), [resource declarations](../../archived/decoded/res/values/public.xml), [contract array](../../data/contracts/retrofit-endpoints.json), [network recovery](network-data-recovery.md) §§5–8.
