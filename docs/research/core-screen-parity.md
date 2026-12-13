# Core screen comparison

**The first gap is before the desktop.** [verified] The patched Home checks guide completion and then companion package preparation. The candidate icon opens a role chooser screen instead. Compare these as separate states, not a single “setup” check. [unverified] No official first frame or behavior was observed. Do not implement the patched defaults on this evidence alone.

## Evidence boundary

Pinned [candidate and archive](https://github.com/Mustayot/Mimikko/commit/eed055cdb900acb0bb6ef70c60a5fab62bd2efee). Apply the [ledger verdicts](classic-reference.md#verdicts) to each key below. All rows: #33 owns visual comparison, #31 owns L1 verification. L1 defaults UNKNOWN; L1, L3 and candidate runtime NOT_RUN; paired fidelity BLOCKED. Candidate gaps are source comparisons, not observed differences against L1. Material integration is not authorized by inspection.

- [reported] [Lineage](version-lineage.md) §§5.1–5.3 compared 16,160 smali files per track with 13 differences, including one comment-only difference. L1 and L3 manifest and DEX hashes differ. This does not compare layouts or establish runtime equivalence.
- [verified] Checked the 13 paths in §5.3 against the pinned L3 tree: each first-line class descriptor matches its path. None names the guide fragments, launcher presenter or gesture managers below. The list **does** include common, user and character code. [inferred] Even unchanged callers can receive different state. Use this map to choose probes, not as an L1 decode.
- [unverified] The private Git checkout was unavailable and the large L1 file read did not complete. No fresh binary diff, signature check, L1 resource join or Android run. Recheck the [pins and isolated passes](../development/build-and-test.md#isolated-reference-passes) before promoting any row. Compare the original first, patched copy separately and candidate last, resetting disposable state between tracks.

## Entry and re-entry

Priority 1: #10 with #8 for role handling. Evidence shorthand throughout: paths relative to `archived/decoded/`; D = `smali_classes3/def/`, L = `smali_classes2/com/mimikko/mimikkoui/launcher3/customization/`. Short class names in the tables refer to the smali files in Sources. Line ranges are inclusive.

| Key | L3 path [verified] | Candidate and next comparison |
| --- | --- | --- |
| M46.icon | Translucent start activity; if device predicate `avq.df` and not current default, request explicit MAIN via pending intent; otherwise package-scoped MAIN/HOME with explicit fallback; then finish affinity | [verified] `SetupActivity` shows status and buttons; compare icon entry as default, non-default and after refusal |
| M56.home | Portrait single-task Home; both start and resume consult presenter `aiL` | [verified] Separate Launcher3 HOME/DEFAULT, not the icon form; compare direct Home before any icon visit and on return from a launched app |
| M56.gate | `key_inited` missing/false → M143; otherwise `key_servant_pkg_version` (fallback 0) unequal to 6 → M144; else normal presenter branch | [verified] No M143/M144 hosts in candidate manifest; test each boundary independently, including interruption between them |
| M56.guide-task | Back and new intent short-circuit for a registered guide task with this context; not a test of the initialization preference | [unverified] Task overlay and return order; record overlays, focus and page separately from first use |

[verified] Candidate icon: `home_setup` is a pale scroll view with 32 dp padding, status, action, settings and a debug-only fixture button. API 29+ checks role availability and possession on resume; only a button requests the role. Other paths can send an implicit HOME intent. Preserve explicit user control; compare the screen reached rather than assuming the candidate becomes Home.

## Guide and preparation

Priority 1: #10, #15 for persisted fields, #11/#32 for original preparation. [verified] Candidate setup has none of the eight guide pages or preparation carousel. The following are L3-only probes. The order follows `GuideActivity`, not resource order; `fragment_new_init` is not in that list. Resolve the resource fields via `awf$l` → `public.xml` → `res/layout/`. D tokens identify the fragment; ranges include the primary checks or transitions.

[verified] M143 starts at index 0. Full-size star layer beneath a pager with scrolling disabled by default. Back at 0 or 7 does nothing; otherwise it decrements the index. At normalized page offset p, the transformer cancels horizontal travel, shifts vertically by −100 × |p| pixels and fades to zero at |p| = 0.5. A linear 800 ms scroller is attempted reflectively, not guaranteed. Check swipe refusal, Back, transition midpoint and interrupted recreation at each page.

| Key and layout | L3 controls and state [verified] | Comparison to run |
| --- | --- | --- |
| M143.0 `ez` | Centered 150 dp high image, animated reveal, initially hidden next control 60 dp from bottom; D `awq` 136–154, 278–333 | First frame, reveal timing and advance to 1 |
| M143.1 `er` | WebView loads local agreement HTML; back/next targets 0/2; D `awh` 62–93, 133–195 | Scroll inside text, decline by returning, advance |
| M143.2 `et` | Student initially checked, employed and freelance options; 129 × 29 dp controls with 15 dp gaps; D `awk` 144–231, 290–322 | Change each selection, revisit from 3 and verify confirmation |
| M143.3 `es` | 120 dp date wheel, five visible items, year frame 1900 to current year; presenter starts with current date; D `awj` 79–148, 423–499 | Check initial displayed date, change and revisit with fixed device date |
| M143.4 `ex` | Single line, 129 × 25 dp, maxLength 8; trim then reject empty or store and advance to 5; D `awo` 29–105, 196–225 | Initial label, whitespace, limit, edit and return |
| M143.5 `ey` | Set/not set; set initially selected, 129 × 29 dp controls with 10 dp gap; D `awp` 80–233, 334–380 | Test both choices, cancel in system UI, revisit |
| M143.6 `eu` | Career, date, name and actual default status; replaces selected flag with resolver result and marks confirmation visited; D `awl` 37–111, 150–181, 221–265 | Compare refusal with success, back to 5, then confirm |
| M143.7 `ew` | Two centered welcome/matching lines 3 dp apart; 14 sp white, shadow radius 10; D `awn` 27–81, 136–157 | Interrupt before delayed write, compare completion and cold reopen |

[verified] Name seed: `text_luancher_name` → `0x7f120516` → `a8k` → `兽耳桌面2.7.6` (“Mimikko Desktop 2.7.6”). On page 5 visibility the current choice is snapshotted and the callback flag reset. Next calls the resolver and returns if no callback yet and either (first visit to confirmation pending and set selected) or (confirmation previously seen and choice changed). The callback sets a flag regardless of result; it is not evidence of selection. Otherwise Next goes to 6. Check whether a second tap is required on return.

[verified] Page 7 schedules a 5,000 ms callback. It requests writes in order: `key_launcher_name`, `key_career`, `key_birthday`, `key_inited=true`, then sets OK and calls a helper using finish-and-remove-task on API 21+ or finish otherwise. Presenter destruction removes pending callbacks. [unverified] Write durability, partial progress after process loss, foreground destination and actual delay remain open.

[verified] M144 uses `az`, seven image references, pager, indicator and progress (max 100). Preparation toggles indeterminate then numeric progress. Success requests version 6 persistence and exposes the enter button; its click can forward to an injected destination before finishing. Error/cancel exposes retry. Back key-down is consumed. Only enter is subscribed in the inspected binding method. [unverified] Do not infer that retry works, that a bind failure reaches the error UI, or that the seven images are visible. Compare M144.prepare, .progress, .error, .cancel, .retry, .enter and subsequent re-entry individually. Never trigger original network or account operations.

## Sources

- [Reference pins and verdicts](classic-reference.md), [lineage](version-lineage.md) lines 234–248, 267, 284–315 and the first-line descriptors of each listed difference, [reference procedure](../development/build-and-test.md#isolated-reference-passes).
- Candidate [manifest](../../app/src/main/AndroidManifest.xml) lines 19–65, [setup](../../app/src/main/java/org/mimikko/launcher/SetupActivity.java) lines 23–90 and [layout](../../app/src/main/res/layout/home_setup.xml) lines 1–57.
- L3 [manifest](../../archived/decoded/AndroidManifest.xml) lines 46–63, 143–144. Under `smali_classes2/com/mimikko/mimikkoui/`: `launcher3/MimikkoStartActivity.smali` lines 40–92, `task/b.smali` lines 1073–1098, `servant_library/utils/b.smali` lines 358–415, `toolkit/widget/NoScrollableViewPager.smali` lines 11–34, 61–100. L `MimikkoLauncher.smali` lines 1971–1994, 2972–2989, 3015–3097.
- Under `smali/com/mimikko/`: `common/utils/b.smali` lines 687–697, 833–1010, `mimikkoui/desktopresolver/b.smali` lines 216–228, `mimikkoui/launcher3/customization/c.smali` lines 967–1035. D `avq.smali` lines 213–245, 1201–1469.
- Under `smali/com/mimikko/mimikkoui/feature_launcher_init/activity/`: [GuideActivity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.smali) lines 11, 50–281, 336–367, 434–470, 479–529; `NewFeaturesActivity.smali` lines 14, 35–38, 118–251, 278–386, 439–470, 493–510, `NewFeaturesActivity$1.smali` lines 45–119, 150–225 and `NewFeaturesActivity$a.smali` lines 63–129.
- D fragment files and lines in the table; `awr.smali` lines 43–121, 184–225, 262–313, 350–422, `aws.smali` lines 81–156, 271–367, `awv.smali` lines 60–88; `smali/def/bjl.smali` lines 147–167.
- D `awf$l.smali` lines 74–76, 138–154, `awf$m.smali` line 558; `res/values/public.xml` lines 5145–5146, 5285–5293, 6904, `strings.xml` lines 914, 1060, 1422–1424, 1459, 1468–1469, 1553, 1561, `styles.xml` lines 3041–3050, `dimens.xml` line 170, `colors.xml` line 386. `res/layout/b0.xml` lines 2–6, `az.xml` lines 2–12 and fragment layouts in the table.
