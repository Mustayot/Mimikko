# Classic reference ledger

**Limited paired observations.** See the [API 35 Welcome comparison](recovery-status.md#welcome-on-offline-mumu). The following earlier inventory predates that run. [reported] At [6348b0a](https://github.com/Mustayot/Mimikko/commit/6348b0a3de24d6aeebeaecdadf3141ab47680d60) the maintained app has engineering evidence only. [Feature coverage](recovery-status.md#feature-coverage) records its implementation and tests; this ledger records what to compare against, not what the replacement happens to offer. [#31](https://github.com/Mustayot/Mimikko/issues/31) remains open. No exhaustive inventory or runnable reference is claimed.

## Reference pins

[verified] The whole-file digests in the [input lock](../../tools/verification/ci.py) agree with the [upstream](../../upstream/README.md) and [baseline](../../baseline/README.md) records. [reported] Identity and X.509 pins come from [lineage](version-lineage.md) §2.1. The fresh check below covers **L1 only**. Both packages are `com.mimikko.mimikkoui`. Matching that name, a signer subject or the platform build number alone is insufficient.

| Track | Version / code | Bytes | File SHA-256 | Signer certificate SHA-256 |
| --- | --- | ---: | --- | --- |
| L1: `upstream/official-2.7.6.apk`, original user experience | 2.7.6 / 8894 | 75,853,825 | `3f556a60d6298db063e6fab71b661fd58ae9f96e6a94be515ed6771a0ab64f1e` | `8382b5a77e93c499f900b19c03ffea5bf85b4c18108655519f9be84169deb101` |
| L3: `baseline/archived.apk`, patched v19 comparison only | 4.0.1 / 114514 | 77,954,996 | `a71335e7ada33b2117100389b3b8c8f33cc3e6b605e4b92252382e9c46756207` | `37713bc7075b63b3623d4b3970e211f702c40c20a305b5e25f88bb31c1bbd291` |

[verified] The lock pins the L3 decode to Git tree `559b753601ce91890c468c1cbb66bc0611b6634a`. It is **not** an L1 decode. [reported] The pure launcher (1.0.1 / 962) shares L1's signer but not its package or product scope. Rebuilt v19 is neither the signed sample nor L1. Keep the legacy negative control and the original-user-experience control distinct.

[verified, L1 static] [Repository integrity](https://github.com/Mustayot/Mimikko/actions/runs/49074515246/job/150955319728) at [PR head 87806b4](https://github.com/Mustayot/Mimikko/commit/87806b4ac7ca0f1180058035d165b1909f4e926a) ran the [L1 SDK check](../../tests/ci/test_reference.py). The length and file SHA-256 matched before inspection. Build Tools 35.0.0 `apksigner verify --print-certs` succeeded with one matching signer certificate SHA-256. `apkanalyzer manifest print` confirmed the package, version name/code and min/target SDK 19/28. This identifies the pinned file; it does not independently authenticate its acquisition or publisher.

[verified, L1 static] The same manifest declares distinct M46 MimikkoStartActivity (MAIN + DEFAULT + LAUNCHER) and M56 MimikkoLauncher (MAIN + DEFAULT + HOME) filters. M56, M143 GuideActivity and M144 NewFeaturesActivity declare portrait and singleTask. Both guide and preparation declare finishOnTaskLaunch; noHistory is **false** for the guide and **true** for preparation. In [separate passes](../development/build-and-test.md#isolated-reference-passes), leave each screen for another app, return via icon and Home separately, and compare the visible state and persisted values. These flags alone do not predict the resulting task stack, first frame or writes.

[unverified] Device runs, fresh L3 signer verification and screen captures: NOT_RUN. No Android emulator, adb or KVM device was available on the local verification host. Historical observations and static evidence do not fill these slots. Only authorized private inspection is in scope; file presence does not establish permission for use in a build, local deployment or distribution.

## First-run resource comparison

[verified, L1 and L3 static] [#51](https://github.com/Mustayot/Mimikko/pull/51) checks the pinned packages directly with Build Tools 35.0.0. Run `python -B -m unittest discover -s tests/ci -p 'test_reference*.py' -v` in a full checkout with the [SDK prerequisites](../development/build-and-test.md#isolated-reference-passes). Require the SDK cases to run, not skip. The [resource check](../../tests/ci/test_reference_resources.py) binds numeric IDs to the frozen public table, follows each package's actual XML path and compares ordered element trees and typed attributes. It ignores source lines, redundant raw spellings and names on attributes already identified by numeric ID. It does not compare media bytes, resolve styles transitively or prove which resources execute.

| Key | Pinned resource result | Candidate at [7642882](https://github.com/Mustayot/Mimikko/commit/764288276278c0a94df8efaf2d243b7342673c48) and retest |
| --- | --- | --- |
| M143.0–7, #40/#33 | Default-only ez, er, et, es, ex, ey, eu, ew, host b0, button hv, frame list qk and fade a2 agree. Order here is L3 code order, not L1 observation. | [Provisional controls](first-run-recovery.md#guide-layout-recovery), no original artwork. Compare real order, transitions, field limits and rendering. |
| M143.4, #40 | **Different**: a8k has one unqualified value. L1 is the public product name (four UTF-16 units); L3 has nine units. The ex layout agrees, including the eight-unit edit limit. | zh-CN starts from L3 and clips on entry; the unqualified candidate uses its English name. Neither is the L1 default. Recheck initial field, cursor, edits, confirmation and persisted name on a clean profile. |
| M144, #40/#33 | az agrees at default and v21, including v21 progress tints. Across guide, preparation and folders 23 of the 24 selected scalar entries match including configurations. Only a8k differs. | Preparation unavailable; XML cannot establish that an image, progress, retry or success appears. |
| P3.grid and F, #12 | g and h are default-only and match, including the [six profiles](workspace-parity.md#profile-and-layout-selection), F coordinates and order. | All eight groups and 119 normalized component keys agree with ClassicPresets. Grid selection, handler resolution, compaction, bound placement and cold reopen remain unverified. |

Runtime NOT_RUN on all three tracks; paired fidelity BLOCKED. The following broader L3 leads remain provisional outside those exact checks.

## Static inventory

The [surface index](classic-surfaces.md) gives stable, individual keys for the patched manifest, settings, menu controls, public and private resources and service declarations. These leads include journeys absent from the candidate matrix. Verify against L1 before treating any as original. A static key can lead to many screens or none; discover unmapped states independently.

[Core screen comparison](core-screen-parity.md) traces M46/M56, M143.0–7, M144, P1–P3, P6, P9 and settings branches against the maintained app. These are L3 navigation and layout probes, not verified L1 defaults.

## Prioritized gap map

[reported] Engineering cut: [#19](https://github.com/Mustayot/Mimikko/pull/19) through [#30](https://github.com/Mustayot/Mimikko/pull/30) on the pinned main above. See [candidate evidence and limitations](recovery-status.md#integrated-candidate) for what actually ran. All keys below inherit L1 default UNKNOWN, L1/L3/candidate runtime NOT_RUN and fidelity BLOCKED unless stated otherwise. [inferred] Routing and probes are proposed checks. Each semicolon-separated case requires its own result, not one aggregate pass. #33 joins all visible states; #18 repeats the complete set together.

| Priority and owner | Evidence keys and first comparison | Reuse, blocker and next action |
| --- | --- | --- |
| A · #31 | L1 identity; start; clean first frame; normal and offline paths; L3 separate | L1 signed file and selected manifest fields checked; verify L3 and inventory remaining L1 surfaces. No paired trace yet; follow [reference passes](../development/build-and-test.md#isolated-reference-passes) |
| A · #32 | [C pack and variant register](character-qualification.md#variant-register), motion, speech and rights | [Runtime routes](character-qualification.md#route-comparison) blocked. Verify original materials and demonstrate an authorized pair on Android before #11 integration |
| A · #40 | M46, M56, M143.0–7, M144; first use, cancellation and cold return | [Provisional replay](first-run-recovery.md). L1 declaration subset verified above; behavior UNKNOWN, Android NOT_RUN, material and visual gates BLOCKED |
| A · #8, #9, #10 | M46, M56, P1, P2; selection, refusal, icon round trip, recovery | #19–#22 underlay and test fixture; #29–#30 qualification tools. Verify on Android. Engineering evidence only |
| B · #11 | C1–C9 and M122–M128; hit areas, voice and swaps through Home | Keep input boundary where compatible. Replace fixture calls and art; missing language, tier and downloaded variants remain blockers |
| B · #33, #12 | P1–P9, F, R, U, K; guide, menus, drawer, special pages and settings | #23 allocator and persistence, not its presets. Recover geometry, labels, colors, type, animation, hit regions, input precedence and original grouping |
| B · #13 | P2, P8, P9, M147, M309, E112–E116 | #24 widget host. Compare plugin inventory, card order and weather success/expiry; sample weather is not data |
| C · #14 | K, S, M150, M152–M153, M158–M167, M202–M203, M217–M222, M252–M268, M300–M304; follow individual owners in the index | #25 tools. Trace theme, backup, rich notes, recurrence, overlays, capture, editing, refusal and restart. Verify original scope before deciding platform compromises |
| C · #15 | S, M188–M199, M201, M204–M205, M213–M214, E48, E50, E98; separate guest, profile and companion | #26 transactions. Recover original thresholds, names, account states and cross-screen changes; no formula from the bird |
| C · #16 | M200, M206, M212, M223–M226, M250–M251, W1, W2, W6 | #27 receipt storage. Recover catalog, dates, rules, make-up, expiry, balances and duplicate handling. D1 changes commerce, not these facts |
| C · #17 | M145–M146, M151, M154–M157, M207–M211, M227–M235, M242–M249, W3–W5, W7–W9 | #28 browsing and share boundaries. Missing original media, articles, destinations, games and help content; identify every item and return path |
| D · #18 | All keys, including new L1-only states, on one revision | Re-run after integration. No support claim from a build, single emulator, snapshot or independent equivalent |

**Stop at the core checkpoint** until the original character, matching Home and menus, launch/return and saved appearance work together. If blocked, resolve evidence, permissions or independent engineering prerequisites rather than extending substitute content.

## Journeys beyond activity names

[verified] P1 and P2: [workspace](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.smali) lines 1509–1541 resolve the character page at 1000 and service page at **−1001**. The [loader](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/f.smali) lines 4278–4464 reads `key_servant_page_has_created` with false fallback, moves or adds 1000 at index zero and sets the flag. Its subsequent **positive** 1001 branch is not evidence for the service page. Check actual order, removability, gestures and recreation; do not assume index zero means the leftmost visible page. [verified] The [manifest](../../archived/decoded/AndroidManifest.xml) lines 46–62 separates icon entry M46 from portrait single-task Home M56.

[reported] P3–P9 follow the [launcher surfaces](../architecture/launcher.md) §§3–5 and [fork study](launcher-upstream-identification.md) §7. Exercise these also inside M56, with a changed layout and after reopening:

- P3: ordinary page, [first-use grid, dock, preset compaction, system folder and folder editing](workspace-parity.md), folder creation/rename, drag/drop, delete target, icon overlap and empty workspace.
- P4: paged app list, A/B/C selector, alphabet/pinyin index, query, hidden indicators, package changes and empty result.
- P5: notes left drawer, rich editor, to-do, folder and stationery menu. Do not conflate it with All Apps or the service page.
- P6: quick menu, shortcut menu, top menu and over-panel pager. Record each open edge, drag threshold, incomplete release, dismiss and Back action.
- P7: wallpaper scroll, adaptation, weekly/random state, manual selection, history and color extraction.
- P8: widget picker, host consent, configure/cancel, move, resize, restore, provider loss, companion board and weather plugins.
- P9: separate user, quick menu and daily share cards; edit order, overscroll, service pages, city and anime destinations.

[verified] F plus line number identifies each of the 119 component entries in [L3 presets](../../archived/decoded/res/xml/h.xml). [Strings](../../archived/decoded/res/values/strings.xml) give the title resources below (English glosses). Screen 0, container −100. Compare zero, one and multiple available components and exact order, label and placement on the matched image. Do not install third-party apps to manufacture a match.

| Folder and origin (x,y) | F lines | Folder and origin (x,y) | F lines |
| --- | --- | --- | --- |
| Media `r5` (0,0) | 6–26 | Shopping `r7` (0,1) | 72–84 |
| Photo/beauty `r2` (1,0) | 29–55 | Tools `r_` (1,1) | 87–106 |
| Social `r8` (2,0) | 58–65 | News/reading `r6` (2,1) | 109–125 |
| Leisure `r3` (3,0) | 68–69 | Everyday life `r4` (3,1) | 128–138 |

## Character and state leads

[verified, L1/L3 static] [Character outer records](character-qualification.md#official-outer-records): the opaque initializer package and both fallback records are listed in L1. This does **not** confirm any inner variant, attachment, timing, activation or permission.

[reported] The [archived pack](../architecture/character-assets.md) §§1–5 describes Mengmengnai, tier 1, zh-CN. Keep C1 formula (eight color slots) separate from C2 sleep, C3 autumn, C4 spring, C5 maid, C6 bride, C7 summer, C8 idol and C9 winter (one each). Use the skin IDs in §3.4, not preview order. Local previews are modifications, not official shop imagery. #41 owns per-file identity and content grants; #32 owns runtime feasibility. Missing L1 character, color, motion, speech, sound, higher-tier and download manifests remain explicit gaps; these nine leads do not define the original catalog.

[reported] The [interaction study](character-system-recovery.md) §3 and [action catalog](../architecture/character-assets.md) §4 identify additional checks:

- Track tap by hit region, miss, drag tracking, release/cancel, flick, pinch in/out and shake separately. Check icon overlap, swipe capture, disabled input and competing touches.
- Compare idle, preparation for sleep, sleeping, interruption, wake, return to idle and app-resume reaction. [L3 static] The controller's [idle choice](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L2214) uses local time to choose the daytime or nighttime branch. From 23:00 through 05:59 it requests `sleeping` until 20,000 elapsed milliseconds after its first nighttime idle choice or latest [wake request](../../archived/decoded/smali/com/mimikko/servant/service/ServantControllerService.smali#L633), then requests `sleep_idle`. Daytime idle clears that timestamp. These are requested categories, not guarantees of a clip or its presentation.
- [PROVISIONAL #11; C1–C9/M127] [ClassicActionTiming](../../app/src/main/java/org/mimikko/launcher/companion/ClassicActionTiming.java) isolates that decision and [the L3 time-code finder](../../reference/source/com/mimikko/mimikkoui/servant_library/utils/d.java#L45). The owner supplies local hour/minute and monotonic time, records a wake redirect even when playback is denied, and calls for a new idle action only when warranted. The first matching schedule row wins. Minute comparisons at each endpoint are strict and independent, not a normalized overnight interval. These rules are exercised with [synthetic schedule rows and pinned L3 methods](../../tests/ci/test_classic_timing_recovery.py); no original schedule, scheduler or renderer is bound. L1 and candidate Android replay remain NOT_RUN: sample local 22:59→23:00, 19,999→20,000 elapsed ms, a tap interrupt, 05:59→06:00 and a reopen; compare actual selected category, visible motion and voice independently.
- For every permitted action record, join category, level, language, salutation, motion, voice, fades and lip timing. Test missing clip, mute, stop on leave, outfit/color switch, failed load and reopen. A packaged file need not be selected; a selection need not have every file.

[reported] S keys are persistence comparisons from [network recovery](network-data-recovery.md) §§4–8. They describe L3 data sources, not a requirement to migrate identifiers, read private data or keep the original storage engine.

| Key and owner | Separate transitions to inspect |
| --- | --- |
| S1 #12/#14 | Workspace and launcher preferences, wallpaper mode/history, theme, note and editor state. Backup list names launcher DB, general/user/launcher/wallpaper preferences, notes DB and note preferences, not the servant preference file. Check actual restore rather than inferring loss |
| S2 #14/#13 | Schedule repeat, ring, vibration and enabled state; weather city, last check, color and data. Compare after edit, restart, time change and denial |
| S3 #15/#11 | User display name vs character nickname, avatar vs outfit, active servant, view transform, action history, language, level and voice completion. Compare appearance status separately from voice-package status |
| S4 #15/#16 | Energy/max, affection/max, level and tier table, nickname list, exchange, sign count/date, local vs server time, receipt, award and VIP state. Server-supplied rules UNKNOWN; patched VIP, forced looks or empty fallback are not defaults |
| S5 each service owner | Preserve error evidence per screen: 403 session loss, 16 binding conflict, 601 upgrade, 900/901 connectivity and unknown-code silence are L3 handler leads. Check actual visible effects separately; never infer an original success or failure from a stub |

## Automated pilot

[First-run replay](../development/classic-replay.md) maps the M46 icon route, Back, second launch and cold reopen to ordered checkpoints. The [plan](../../tests/parity/classic.json) distinguishes a missing runtime reference from a measured trace. The candidate zh-CN initial name now participates in the [L1 resource check](../../tests/ci/test_reference_resources.py). That static comparison cannot establish which value the user sees.

## Verdicts

For each evidence key, keep the following fields separate. Extend [feature coverage](recovery-status.md#feature-coverage) with the key and tested configuration rather than counting families as passes.

- **Reference**: L1 observed with configuration and evidence locator, L1 static, L3-only, inferred or UNKNOWN. Record the historical default before any action; leave it UNKNOWN when only a patched default or a replacement is known.
- **Material**: available, partial, unavailable or unknown; distinguish authorization for inspection, integration, local use and distribution. Unresolved rights block use, not the obligation to account for the gap.
- **Implementation**: owner issue, candidate revision, missing, fixture, independent equivalent or original behavior implemented. A different backend can still support an observed match.
- **Execution**: build and runtime each PASS, FAIL or NOT_RUN, separately by track and configuration. Include failed attempts and the precise blocker. A passed fixture is not a passed reference comparison.
- **Fidelity**: NOT_RUN, BLOCKED, MISSING, DIFFERENT, OBSERVED MATCH or APPROVED DEVIATION with register key. A match needs paired evidence for that exact scope. An exception never turns a difference into a match.

## Exception register

These product constraints come directly from [#7](https://github.com/Mustayot/Mimikko/issues/7). They authorize only the stated boundaries. No item-specific departure from the original experience has been approved here.

| Key and scope | Reason and alternative | User impact and limit | Authority |
| --- | --- | --- | --- |
| D1: real commerce, subscriptions, ads and paywalls excluded | Non-commercial operation; direct free access or explicitly local simulation instead | No money or real entitlement. Preserve catalog, previews, navigation, cancellation and resulting state; no invented rewards | #7, controlling product objective |
| D2: original operator dependency removed | Preserve operation via local state or independent service instead of requiring a live original account | Offline core; no original sign-in required. Not permission to discard profile, content, error states or service journeys | #7, controlling product objective |
| D3: modern Android compatibility | Adapt implementation to supported platform APIs rather than requiring an obsolete platform | Maintain the original interaction. Any visible compromise still needs its own disposition | #7, controlling product objective |
| P40a: M46/M56/M143 | L1 UNKNOWN. Use one Launcher-owned overlay, role UI and explicit offline exit instead of historical task manipulation. Original media, agreement and image controls are absent. [Guide geometry](first-run-recovery.md#guide-layout-recovery) is a provisional L3 port. | Different focus, timing, fallback, plain text and platform picker. See [replay](first-run-recovery.md) for affected versions, state and alternatives. | PENDING 2026-12-13, no approval. Retest on matched L1 and candidate after authorized inputs. |
| P40b: M144 | L1 UNKNOWN. No qualified model/runtime. Surface absence and allow offline entry rather than simulate loading. | Only [two-stage control flow](first-run-recovery.md#preparation-and-home-return); no original preparation, carousel or success. Retry keeps the unavailable control; recheck on cold entry. | PENDING 2026-12-13, no approval. Retest after #41, #32 and #11. |

For each proposed departure add a unique key, affected ledger rows, L1 evidence, exact delta, reason, alternatives tried, user impact, version/configuration limits, explicit maintainer decision link and date, and retest trigger. Start PENDING and block acceptance until approved or corrected; retain rejected and expired decisions. No approval by silence, prior merge, missing content, unavailable service or passing CI. Approval does not grant material rights.

## Sources

- [Restoration objective](https://github.com/Mustayot/Mimikko/issues/7), [reference work](https://github.com/Mustayot/Mimikko/issues/31), [product vision](../product/vision.md).
- [Lineage](version-lineage.md) §2.1, [upstream samples](../../upstream/README.md), [baseline](../../baseline/README.md), [input lock](../../tools/verification/ci.py).
- [Launcher surfaces](../architecture/launcher.md), [launcher fork](launcher-upstream-identification.md), [character assets](../architecture/character-assets.md), [character interactions](character-system-recovery.md), [network and storage](network-data-recovery.md), and linked L3 manifest, workspace, loader, preset and string sources.
- [Integrated candidate](recovery-status.md#integrated-candidate), [material policy](../development/third-party-material.md), [runtime procedure](../development/build-and-test.md#product-runtime-evidence).
