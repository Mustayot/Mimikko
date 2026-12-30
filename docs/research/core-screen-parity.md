# Core screen comparison

**The first gap is before the desktop.** [verified] The patched Home checks guide completion and then companion package preparation. The candidate icon opens a setup form instead. Compare these as separate states, not a single “setup” check. [unverified] No official first frame or behavior was observed. Treat implementations based on this evidence as provisional.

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
| M143.0 `ez` | Centered 150 dp high image, 1,200 ms translation, initially hidden next control 60 dp from bottom; D `awq` 83–154, 278–333 | First frame, reveal timing and advance to 1 |
| M143.1 `er` | WebView loads local agreement HTML; back/next targets 0/2; D `awh` 62–93, 133–195 | Scroll inside text, decline by returning, advance |
| M143.2 `et` | Student initially checked, employed and freelance options; 129 × 29 dp controls with 15 dp gaps; D `awk` 144–231, 290–322 | Change each selection, revisit from 3 and verify confirmation |
| M143.3 `es` | 120 dp date wheel, five visible items, year frame 1900 to current year; presenter starts with current date; D `awj` 79–148, 423–499 | Check initial displayed date, change and revisit with fixed device date |
| M143.4 `ex` | Single line, 129 × 25 dp, maxLength 8; trim then reject empty or store and advance to 5; D `awo` 29–105, 196–225 | Initial label, whitespace, limit, edit and return |
| M143.5 `ey` | Set/not set; set initially selected, 129 × 29 dp controls with 10 dp gap; D `awp` 80–233, 334–380 | Test both choices, cancel in system UI, revisit |
| M143.6 `eu` | Career, date, name and actual default status; replaces selected flag with resolver result and marks confirmation visited; D `awl` 37–111, 150–181, 221–265 | Compare refusal with success, back to 5, then confirm |
| M143.7 `ew` | Two centered welcome/matching lines 3 dp apart; 14 sp white, shadow radius 10; D `awn` 27–81, 136–157 | Interrupt before delayed write, compare completion and cold reopen |

[verified] Name seed: `text_luancher_name` → `0x7f120516` → `a8k` → `兽耳桌面2.7.6` (“Mimikko Desktop 2.7.6”). On page 5 visibility the current choice is snapshotted and the callback flag reset. Next calls the resolver and returns if no callback yet and either (confirmation not yet visited and set selected) or (confirmation previously seen and choice changed). The callback sets a flag regardless of result; it is not evidence of selection. Otherwise Next goes to 6. Check whether a second tap is required on return.

[verified] Page 7 schedules a 5,000 ms callback. It requests writes in order: `key_launcher_name`, `key_career`, `key_birthday`, `key_inited=true`, then sets OK and calls a helper using finish-and-remove-task on API 21+ or finish otherwise. Presenter destruction removes pending callbacks. [unverified] Write durability, partial progress after process loss, foreground destination and actual delay remain open.

[verified] M144 uses `az`, seven image references, pager, indicator and progress (max 100). Preparation toggles indeterminate then numeric progress. Success requests version 6 persistence and exposes the enter button; its click can forward to an injected destination before finishing. Error/cancel exposes retry. Back key-down is consumed. Only enter is subscribed in the inspected binding method. [unverified] Do not infer that retry works, that a bind failure reaches the error UI, or that the seven images are visible. Compare M144.prepare, .progress, .error, .cancel, .retry, .enter and subsequent re-entry individually. Never trigger original network or account operations.

## Home and app return

Priority 2: test after each gate as well as on a warm desktop. [verified] These are static paths, not a guarantee of visibility.

| Key and owner | L3 | Candidate and comparison |
| --- | --- | --- |
| P1.bind #10/#11 | First-create flag path puts 1000 at list index zero; launcher binds it via `ServantUIService` | ID 0 retained even when empty, fixture underlay; compare actual page order and icon overlap |
| P2.bind #10/#13 | Custom −1001 via `ServicePageService`, not the loader’s positive 1001 | Custom −301 with controls; compare crossing, settling, visibility and restoration on each side |
| P3.home #12 | Bind selects index for `sp_key_home_id`, read fallback 1000; top bar may set a nonnegative page | [PROVISIONAL default Home selection](#p3home-default-workspace-page); select an ordinary Home, recreate, return, then cold-start separately |
| P3.remove #12 | Top-bar removal rejects selected Home; empty page can proceed, occupied page prompts; deletion has a 1000-specific callback | [Provisional candidate Overview removal](#p3remove-explicit-overview-removal); protected Home, ordinary empty action, occupied confirmation and atomic page ownership. Original drop gesture and 1000 branch remain open |
| P1.restore #12/#10 | Edit states include add-servant; callback checks for 1000 before insertion at child count minus one | Candidate retains or reinserts the companion; check reachability, final index and duplicates after restart |
| P3.open #8/#10 | Visible gesture layer blocks click delegation; normal path reads tag and intent, supplies view bounds and can dispatch with a user handle | Exact profile and component rechecked before launch; try a disposable pin, then unavailable app and quiet profile |
| P3.react #10/#11 | Successful component launch passes package to presenter; when not silent, a music-stream order can reach the character service | Fixture stops on pause; no equivalent package cue in the checked dispatch. Compare muted, missing cue and repeat launches |
| P3.return #8/#10 | Successful bubble launch sets pressed; resume clears it and revisits the gates. New MAIN intent takes a separate interception path | Pause dismisses workspace menu; reaction requires resumed, focused, settled, unobstructed page. Compare Back, Home and repeated Home, including a folder or menu left open |

[verified] In the Home interception path, the base checks focus or `home_has_focus` and excludes flag `0x400000`. The presenter clears a true “already on Home” argument when the absolute elapsed-time difference from its pause stamp exceeds 150 ms. The gesture layer can consume the intent when a manager is showing. [unverified] Test either side of that threshold; it is not a measured animation duration. A submitted character order does not prove a voice played. Use synthetic apps only; do not collect package histories.

### P1 companion during a horizontal Home sweep

The [attached role travel path](companion-page-travel.md) keeps one
already published, paused role view clipped to its exact bound page
during a partial ordinary sweep. Audio and input remain settled-Home
only. A full exit, new owner, competing surface or resize clears the
old pose. Production callback/viewport host probes PASS; Android
TextureView retention and paired official 2.7.6 NOT_RUN.

### P3.home default workspace page

[verified, L3 static] `TopMenuBar.bq(View)` (189–249) writes the current screen ID when the button is not already selected and the ID is nonnegative. `setHomeButtonState` (564–596) and `ko()` (886–924) change the selected label when the visible page changes. `com.android.launcher3.bf.ak(Context)` (1727–1755) reads `sp_key_home_id` with a default of 1000; `bf.c(Context,long)` (2416–2441) stores it. `Workspace.getDefaultPage` (2640–2707) and `az(boolean)` (7983–8030) resolve that ID in the bound pages for Home navigation. The tutorial call (`def.azo.K`, 345–430) is step 7 of an explicitly started Overview task, not an automatic first-set prompt. The [task manager](../../reference/source/com/mimikko/mimikkoui/task/b.java) requires an existing event at progress 6 with no showing guide; the [Overview task](../../reference/source/com/mimikko/mimikkoui/task/TaskType.java) does not auto-start. The full task and overlay are not part of the candidate.

[inferred, candidate] On a settled overview page, **Set as Home** writes a stable ID to private launcher preferences and changes to **Home screen** without leaving the page. This button uses the single centered Home control in the maintained Overview top bar. Service and temporary pages cannot write; the candidate disables the action rather than showing the L3 negative-page toast. Warm saved or rebound page state remains separate; a valid saved service page can still be restored. Each load uses one reveal ID and resolves matching desktop-item priority in the same screen order. An existing warm page wins by ID even after reordering; a vanished warm page uses the chosen Home or companion. The target icons and widgets bind before the first-page reveal, while other pages keep the normal next-draw queue. Warm service restore is separate: that synthetic page has no desktop-item priority. An in-flight snap publishes its target by ID before the next load; changing pages while a scheduled bind waits cannot split the reveal from its queued items. Explicit Home navigation uses the same selected ID under the existing active-touch and return guards. A missing choice falls back to the companion (candidate ID 0); a full bind drops a stale choice before that numerical ID can be reused. This writes no workspace rows and does not change page deletion, layout, or the reserved companion.

[verified, host] API 35/JUnit preference controls and a synthetic host using the actual patched overview, Workspace Home, and `LoaderResults` methods cover cold priority, warm and explicit Home, stale IDs, reduced availability and input guards. The Classic M46 plan does not select a Home page or check this persistence. [unverified] Android overview placement, touch, keyboard, accessibility, system Home and paired L1 behavior NOT_RUN. L1 defaults UNKNOWN; retain P3.remove and P1.restore as separate comparisons.

### P3.return first Home closes the open surface

[Verified, L3 static] [Launcher.onNewIntent](../../reference/source/com/android/launcher3/Launcher.java#L1241-L1322)
captures the current Overview and active/pending Drawer predicates before it
returns to Workspace. The later default-page branch excludes those original
owners. A focused ordinary Workspace with no floating view and no active
touch can instead move to the existing selected Home page. An external Home
return keeps the original deferred Workspace and catalog/picker reset path.

The [customization presenter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java#L228-L237)
asks the [showing gesture manager](../../archived/decoded/smali_classes3/def/ayi.smali#L450-L485)
to close and consume Home before the inherited pager path. Its separate
150 ms check passes a close-animation argument, not permission to retarget
the pager. The [Bottom Panel's native return](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.java#L634-L638)
also closes the menu state before the ordinary Workspace return.

[Provisional] The native Home intent preserves the current page when its
first job is closing Overview, Drawer, a floating folder, an ordinary Old/New
Quick Menu, or the separate Bottom Panel. The maintained Activity still
delivers its native callbacks; Quick Menu and Bottom Panel are counted
from their current showing dialog, not from an old reference or the
underlying window's focus alone. Another Home from an idle desktop may
go to the saved default. The pager checks again after native callbacks
and when its posted work runs, so a newly shown dialog also keeps its
underlying page. Every MAIN delivery, including a modal-closing or
external Home, retires any older queued page move and its transient
resume suppression. The same newest receipt must still own both
scheduling after native callbacks and the eventual move; unrelated
intents do not replace the receipt. Existing drawer/folder, touch and
transition checks, live or pending picker ownership, and the native
callback veto are retained. No debounce, settings write, raw legacy
intent extra, new navigation route or change to Overview actions.

[Verified, host] The [actual callback probe](../../tests/analysis/run-home-intent-return-probe.py)
uses the applied pinned Launcher with surface, intent and pager doubles.
Previously first Home from Overview moved page 7 to saved-default page 4.
The candidate keeps page 7, then moves to page 4 on a subsequent settled Home.
Controls cover active/pending Drawer, folder, external and non-MAIN
returns, touch, state transition and late owner replacement. The same
probe executes the maintained dialog owner and dismissal methods. The
preceding source snapped underneath both showing dialogs. The maintained
one preserves the page, honors the next deliberate Home, ignores hidden
retired references and blocks a queued snap under a newly shown owner.
Standalone Home CI runs the probe on its pinned applied source. **Installed
Android and paired 2.7.6 NOT_RUN**. On a disposable device with a different
saved default, compare the first and subsequent Home from Overview, a
populated Drawer, a Folder, each Quick Menu and the Bottom Panel, then
repeat after returning from a test activity.

#### Close the Notebook drawer before moving to saved Home

[Verified, L3 static] [ayi.akf()](../../archived/decoded/smali_classes3/def/ayi.smali#L63-L107)
registers the left Notes drawer. [ayi.aki()](../../archived/decoded/smali_classes3/def/ayi.smali#L331-L367)
finds the showing manager and [ayi.dL(Z)](../../archived/decoded/smali_classes3/def/ayi.smali#L450-L485)
closes it and consumes Home. The Notes manager [tests isDrawerOpen](../../archived/decoded/smali_classes3/def/ayl.smali#L342-L383)
and [forwards the close](../../archived/decoded/smali_classes3/def/ayl.smali#L452-L491).
This is a committed drawer, not the edge preview.

[Provisional] The maintained Home callback snapshots the showing secure Notes
window before closing it. When Notes owns that Home, the desktop underneath
stays in place; a later ordinary Home can select the saved default. A Notes
window that becomes visible during native callbacks or before the posted snap
also keeps its underlying page. A neutral preview and a reference to a window
that is no longer showing do not block an ordinary Home. The existing external
Home reset and secure Notes mount, data, Back and close paths are unchanged.

[Verified, host] The [native Home-intent probe](../../tests/analysis/run-home-intent-return-probe.py)
runs the applied Launcher callback, Notes adapter and secure drawer visibility
check with recording window doubles. The predecessor both dismissed Notes and
moved the desktop when the window showed before Launcher focus updated.
Installed Home/focus timing, notebook protection on Android and paired official
2.7.6 are **NOT_RUN**.

### P3.remove automatic empty-page pruning

[verified, L3 static] [Workspace.mU](../../reference/source/com/android/launcher3/Workspace.java#L765-L807)
excludes the selected Home ID from bulk empty-page pruning; [Workspace.y](../../reference/source/com/android/launcher3/Workspace.java#L3687-L3712)
also rejects that ID when pruning just one page. This is separate from the
[Overview drop target](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.java#L291-L361)
and its occupied-page confirmation.

[provisional] The maintained Workspace protects the selected stable ID in both live
bulk cleanup and final-page recycling, including after dragging its last item away.
That drag still offers an extra destination rather than treating the selected page as
reusable. The loader applies the same rule to an already persisted blank page: the
selection does not synthesize an absent screen, suppress unrelated cleanup or alter
the rollback fallback. A warm last-viewed page is not a selected Home.

Host tests exercise selected, formerly selected, still occupied, reserved, missing and
extra-placeholder IDs. Retest on an isolated Android install: select an ordinary last
page, move or uninstall its final app, choose Home, then force-stop and reopen. Change
the default and confirm ordinary empty-page pruning resumes. Actual Android drag,
uninstall and L1 reference execution are NOT_RUN. No explicit page-drop or special-page
deletion is introduced.

### P3.remove explicit Overview removal

[verified, L3 static] The [TopMenuBar drop route](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.java#L293-L325)
rejects the selected Home page, proceeds directly for an empty page, and asks
before removing an occupied page. The [Workspace branch](../../reference/source/com/android/launcher3/Workspace.java#L3647-L3678)
removes the page and its owned entries, with separate widget cleanup, then
focuses the next page or the preceding page if the deleted page was last.

[provisional] In the candidate, **Overview → Remove page** reaches this
behavior for a settled ordinary page. The selected Home, companion and service
pages are not removable. An empty page proceeds directly; an occupied page
requires confirmation, and Cancel writes nothing. Confirmation revalidates
the same bound page and its entries. The model worker then checks the exact
persisted page closure, including folder children, before removing it in one
Launcher3 database transaction. Unbound, stale, shared or unsupported
ownership does not remove anything. The visible page order, neighbor focus and
owning widget host update only after commit. Apps are not uninstalled.

#### Occupied warning owns Cancel and Delete

The [original occupied-page branch](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.java#L293-L325)
offers Cancel and a separate Delete before operating on that page. The
maintained native warning now consumes its exact focused window and button
synchronously: Cancel retires the prompt and closes it; only Delete in that
same live prompt can submit the existing checked transaction. The selection,
page identity and row closure are still rechecked. A queued action after
Cancel, Android Back, dismissal, pause or replacement cannot submit through
that old warning. A covered prompt cannot submit while it lacks focus.
An accepted Delete still runs once, under
the existing worker and commit rules. Empty pages, labels, layout, animation,
widget release and model transactions are unchanged.

[Verified, host] The old controller admitted work with Cancel then already
queued Delete. The [platform alert](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/com/android/internal/app/AlertController.java)
posts its listener and dismissal separately, and
[Dialog](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/app/Dialog.java)
delivers OnDismiss after clearing the visible window. The exact controller
probe uses that ordering and synthetic rows. It now rejects the queued
callback, admits one ordinary Delete, and keeps native Back, stale page,
worker/fade and committed publication controls. Installed Android timing,
touch and paired official 2.7.6 remain **NOT_RUN**.

[verified, host] The [actual transaction probe](../../tests/ci/test_workspace_page_removal_store.py)
uses temporary SQLite to check atomicity, scope, rollback and reopen.
The [Overview controller probe](../../tests/ci/test_workspace_page_removal_ui.py)
checks the empty action, occupied confirmation, cancellation, stale selection,
and post-commit notification with Android doubles. The maintained patch
applies against the pinned Launcher3 source; these are not Android UI results.

[provisional] An ordinary held page can also be raised into the top delete target.
The [original pager](../../reference/source/com/android/launcher3/PagedView.java#L1200-L1211)
updates the held preview and target on UP before ending the reorder. The
maintained target uses the translated shortcuts container and its final UP sample,
even when that sample first reaches the target. It requires a prior eligible
single-finger MOVE from the same bound page and a valid approach from below.
The independent Remove page button, cancel, page/role checks, occupied-page
confirmation and existing transaction remain unchanged. The ordinary target
uses a platform delete mark.

[provisional] [L3 TopMenuBar.d/f](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.java#L322-L361)
fades the exact page's content and background to zero over 150 ms before
detaching it. The maintained Overview uses those two properties and duration
only after the validated transaction commits, before the existing neighbor
selection and reload. This intentional order prevents a failed write from
visually removing a page. Cancel or failure does not start a fade. A new page
binding, lost foreground/Overview, detachment or disabled animations proceeds
without or ends the visual delay. A pause also retires the submitted visit
before animation starts: if the worker returns after the same page regains
focus, it publishes the committed result once without a stale fade.
[provisional] For a committed removal with the same settled Overview still
visible, the existing [native pager](../../reference/source/com/android/launcher3/PagedView.java#L1455-L1513)
can travel to the already selected neighbor. L3 `Workspace.e` calls `ar`
with a 750 ms request and quintic interpolation in Overview. The selected
effect's shorter cap applies only for nonzero tension. The candidate records
the neighbor's identity before layout, but does not use the old array of
screen offsets to start a snap. One post-layout continuation revalidates the
exact attached page, selection, window and visit. It uses the refreshed
viewport offsets only while the origin and destination remain inside the
native pager's bounds. A replacement in the exact same slot (including a
former RTL offset now belonging to a different page) has no travel.

The removal snap works in logical viewport coordinates. Normal free-scroll
flings retain scaled coordinates; a 0.7 Overview scale must not divide a
logical handoff target by 0.7. The already selected page settles directly
if scale, geometry, touch, lifecycle, another page, or reduced motion prevent
the handoff. Active removal motion retires on interruption and cannot change
the selected Home page, special Companion removal, or persisted rows.

[verified, host] The [removal probe](../../tests/ci/test_workspace_page_removal_ui.py)
checks the exact fading page, both channels and duration, confirm-before-commit,
failure, Cancel, reduced motion, interchangeable callback order, stale replacement
and publication after interruption, with animator/Android doubles. A separate
probe executes the patched Workspace and pager methods: the RTL old-offset
case, seven timing choices in both directions, logical and scaled free-scroll
X, missing/retired neighbors, viewport bounds, and interrupted motion. Android
rendering, touch and paired official 2.7.6 remain NOT_RUN. On an isolated install
compare a crossing on MOVE and on UP, retreat, Cancel, the selected Home, an
empty page and a page with a folder and widget; verify the fade, neighbor
selection and cold reopen.

### Ordinary removal keeps the other Home surfaces bound

[Verified, L3 static] [Workspace.e](../../reference/source/com/android/launcher3/Workspace.java#L3647-L3685)
updates the bound page list, selects the neighboring page, then updates the
workspace order and owned entries. Only [TopMenuBar.f's special ID 1000
branch](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.java#L352-L358)
notifies the role-deletion callback. Ordinary removal does not rebuild all
bound pages in this trace.

[Provisional] After atomic deletion in the maintained store, the native model
worker checks that the loaded screen order and exact row closure still match
the transaction's original order and submitted page. It removes owned folder
children before roots and updates just the one screen. The UI unbinds those
views using native item teardown without another database write, removes the
exact still-attached page, and follows the existing neighbor selection. This
keeps the existing Services, structural Companion and other Home views bound
instead of starting a fresh loader immediately after every commit. A missing,
replaced or mismatched model/view, or unsupported teardown, takes the existing
reload fallback. Selected Home, the reserved Companion screen and Services
cannot be removed. No change to companion admission or media.

The package-removal and last-page prune routes submit only their explicit
empty page IDs, not a captured UI order. A worker transaction verifies each
still exists, is unselected and has no persisted item before deleting only
those rows. A newly populated or reselected page is preserved; if the UI
had detached it, the existing loader restores it. Unobserved background
additions are not prune targets. Queued reorder snapshots can neither
recreate a missing ID nor use omission to delete an unbound page. Actual
allocation and the reserved first-page bootstrap still explicitly admit
new IDs. Loader reconciliation remains a distinct complete store-based
path. The exact pending page is not pruned twice during the fade.

[Verified, host] The [Overview controller
probe](../../tests/ci/test_workspace_page_removal_ui.py) runs the real
controller/model publication code with Android and loader doubles, including
folder plus widget removal, unrelated Companion items, stale worker state,
retired views, widget cleanup, late ordinary order snapshots, and
new-page/structural admissions. The pinned worker method replay also
checks file SQLite after a normal package prune, a delayed prune and an
unbound new page with its new shortcut. The [SQLite store
probe](../../tests/ci/test_workspace_page_removal_store.py) checks the durable
closure and cold reopen. Android native rendering, app-widget timing, actual
Companion playback continuity and paired L1 remain NOT_RUN. Compare ordinary
page removal with Services and Companion already visited before removal, then
reopen Home cold and check both surviving pages.

## Service card grid

Priority 2: P9 and M147, #13. [verified] The L3 service page binds a vertical recycler with 8 dp horizontal padding. `sp_key_service_cards` falls back to the type/subtype keys below in this order. Empty parsed list requests the provider catalog; a nonempty list looks up individual pairs and can skip unresolved pairs. The manager takes the maximum provider span count, the adapter divides it by each positive provider count. [inferred] With these three providers present, expect a two-column grid with the first two cards full-width, then two pairs. Compare actual packing, provider availability and missing entries before treating this as a default.

| Key | L3 provider or target [verified] | Comparison partner and probe |
| --- | --- | --- |
| P9.0-0 | User card, span count 1 | #15 profile controls are not this card |
| P9.1-0 | Daily share, span count 1 | #17 compare content, failure and return without sharing |
| P9.2-0 | News center, span count 2 | #17 check news entry and offline state |
| P9.2-1 | Wallpaper main, span count 2 | #17 compare gallery and return without applying |
| P9.2-2 | Bangumi main, span count 2 | [Ordinary fresh-task native center](bangumi-center-search.md#from-the-home-services-card); #17 compare destination and Back |
| P9.2-3 | All schedule tasks, span count 2 | #14 duty roster list and calendar; compare edit and return |
| P9.2-4 | Games, conditional on `ath.bJu`, absent from fallback | #17 verify visibility in available catalog, not assumed on Home |

[verified, L3 static] The following aliases describe behavior, not recovered names. Paths below are relative to `com/mimikko/mimikkoui/launcher_info_assistant/ui/` in the indexed Java and matching L3 Smali. Resource names refer to the L3 default qualifier.

| Descriptor suffix and method | PROVISIONAL candidate and comparison |
| --- | --- |
| `servicepage/b;->anD()Ljava/util/List;`, `anC()V`, `bc(Ljava/util/List;)V`, `anE()Ljava/util/List;` | [ServiceGrid](../../app/src/main/java/org/mimikko/launcher/assistant/ServiceGrid.java) resolves before editing. Missing preference gives six keys; no parsed pairs gives the entire catalog. Preserve valid duplicates; skip unresolved pairs without repopulating. A real edit writes only the resulting models. Empty save re-resolves the catalog. Ignore corrupt integer pairs instead of throwing on Home. |
| `servicepage/a;->anz()V`, `a$1;->getSpanSize(I)I`, `a$2;->getItemOffsets` | [ServicePage](../../app/src/main/java/org/mimikko/launcher/assistant/ServicePage.java): first later item that fits fills a gap, skipped once at its prior position. Only the projection changes. Check 8 dp top except position zero, half the 6 dp spacing at inner edges, 73 dp quick entries (`h1`) and trailing full-width custom item (`gx`). Compare inset and outer scrolling separately. |
| `cardedit/ServiceCardEditActivity;->anx()Ljava/util/ArrayList;`, `lX(I)V`, `bA(II)V`, `any()V`, `cardedit/a;->anp()Z` | [ServiceEditor](../../app/src/main/java/org/mimikko/launcher/assistant/ServiceEditor.java): M147 `/serviceCard/edit`, `bo/gy/gz/h0`. Added models precede available ones. The user model is protected when added. Remove first equal, append from available or swap editable rows. Persist immediately; OK finishes. L3 `cardedit/c.onMove` and `ServiceCardEditAdapter.onMoved` both swap the adapter copy before the activity swaps the persisted list. Use one authoritative list here; compare transient drag order and Back. |
| `usercard/AnimationViewpager;->setTimeContainer()V`, `anL()V`, `usercard/UserCardPresenter;->anW()V`, `ajF()V`, `anT()V` | [Header](../../app/src/main/java/org/mimikko/launcher/assistant/ServiceHeading.java): `d3/hc` logged-out date and weekday via D `bgs.fX/fY`, tap for the D `bap.eM` six-period greeting fallback; return by tap or 5 seconds, deduct time detached. Compare changes at midnight, resume and time-zone changes. Distinct from the seven personalized greeting periods. |
| [`UserCardPresenter.init/aX`](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java) | Avatar and guest ID, Settings, Check-in, My Assistant, Store and Skin each keep an independent 500 ms leading tap window. Only the current, attached, visible user card on the settled Services page dispatches; an invalid tap does not start the window, and recycling or rebinding retires old callbacks. The existing local destinations and unavailable responses are unchanged. The host probe rejects the previous repeated Settings tap and tests mixed targets, 0/499/500 ms and stale binding. Android and paired 2.7.6 NOT_RUN. |
| `quickmenu/QuickMenuCardProvider;->eg(Landroid/content/Context;)Ljava/util/List;` | Type 2 subtype 3 dispatches to `/schedule/alltasks` without the other quick routes' flags. `smali_classes2/com/mimikko/schedule/activity/ScheduleAllTasksActivity.smali` confirms the target. Candidate opens the [provisional duty roster](../../app/README.md#desktop-tools-runtime-record), not the generic planner list. Games switch initially false (D `ath`); later changes unknown. |

[unverified] L1 defaults and visual fidelity remain open. See [runtime probes and missing content](../../app/README.md#widget-and-card-runtime-record). The separate development controls are not P9 providers.

### Open the local quick cards with the original window motion

**PROVISIONAL P9.2–P9.3 (#13/#33).** The [L3 quick-card dispatcher](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider.java#L54-L94)
uses the same explicit animation pair for the Schedule, News, Wallpaper and
Bangumi cards. The [native enter](../../archived/decoded/res/anim/p.xml)
slides the new activity in from the physical right over 300 ms. The
[exit](../../archived/decoded/res/anim/q.xml) shifts the caller a quarter
width left and fades it to 0.6 over 350 ms. Both decelerate.

**Services → Schedule** now requests that pair at its existing same-task
launch; other roster entrances remain unchanged. News, Wallpaper and
Bangumi keep their existing isolated task affinities and flags. They
request the pair on Android 10 and earlier; on Android 11 and later
they leave [cross-task animation to Android](https://developer.android.com/reference/android/app/Activity#overridePendingTransition(int,int)) rather than changing
tasks or adding a custom overlay. Return/Back, non-quick cards and denied
or stale launches do not gain new behavior. No permissions, account route,
media, or persistent state is added.

The [P9 production-callback probe](../../tests/ci/test_my_assistant_entry.py)
first failed on a missing animation request. It now checks the exact
two animation resources against their archived inputs, the four actual
route calls, older and newer platform policy, current/retired card
ownership, and the unchanged direct roster route. Android playback,
system reduced-motion behavior, and paired L1 timing/geometry are
**NOT_RUN**.

### Swipe between the date and greeting on the Services card (P9.0-0)

[Verified, L3 static] [AnimationViewpager](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager.java)
is a native support ViewPager with date and greeting faces and uses the
[accordion transformer](../../archived/decoded/smali_classes3/def/ban.smali)
and its [offset/opacity base](../../archived/decoded/smali_classes3/def/bao.smali).
[UserCardPresenter](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java#L76-L110)
schedules the five-second return for its explicit tap or presentation,
not for a native selection callback.

[Provisional] Swipe across the live Services heading itself to browse the
two faces. The same XML faces now mount on the native ViewPager; both drag
and programmatic turns use the original position-relative translation,
hinges and scale. The enclosing Home keeps its existing page gestures.
A heading-only input reserves enough of the stream to classify it, then
returns vertical, outward, multiple-pointer or retired gestures to the
existing parent. A native face change does not start another timer.
Tap, timed return, original greeting source, date clocks, adjacent user
actions and Services ownership stay in place.

[Verified, host] The [heading probes](../../tests/ci/test_service_heading.py)
fail the exact predecessor layout at `25c511f0` (FrameLayout, no pager);
they exercise the candidate's actual adapter and callbacks against synthetic
ViewPager and window contracts, exact donor fold math, eligible swipe
handoff, vertical and outward release, existing return deadlines, reattach
and owner retirement. Installed pager/RecyclerView/Workspace arbitration,
TalkBack, matching motion and paired official 2.7.6 remain **NOT_RUN**.
Classic replay does not enter the Services heading.

### Reveal the daily card and open its local reader (P9.1-0 → M242/M249)

[Verified, L3 static] The [type 1 provider](../../reference/source/com/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareCardProvider.java)
owns the full-width daily card. [DailyShareView.bi](../../reference/source/com/mimikko/mimikkoui/information_feature/function/dailyshare/DailyShareView.java)
flips the front on its first tap and requests data; a tap on the back calls
the [presenter](../../reference/source/com/mimikko/mimikkoui/information_feature/function/dailyshare/b.java).
Only a resolved article ID opens M242. The presenter compares Shanghai civil
days on refresh and flips old backs to the front.

The [daily layout](../../archived/decoded/res/layout/hz.xml) sets
`ho=aeb` (value 1 in [attrs](../../archived/decoded/res/values/attrs.xml)):
[EasyFlipView](../../reference/source/com/mimikko/mimikkoui/information_feature/widgets/EasyFlipView.java)
selects the vertical animator pair, overrides rotation duration to 400 ms
and changes visibility at half. [Incoming d](../../archived/decoded/res/animator/d.xml)
rotates from −180° to 0°, [outgoing e](../../archived/decoded/res/animator/e.xml)
from 0° to +180°, both on X with camera distance 8000 × density.
These are static inputs, not measured motion on 2.7.6.

[Provisional] From **Services → Daily share**, tap the front to reveal
today's existing offline-edition passage. The two maintained text faces
turn on X and switch visibility at mid-turn; a further tap opens the reader
only after that same back face has settled. A physical tap must also
start on an already settled face and finish on that same bound face and
civil day. A touch starting on the turning card leaves the outer list free
to scroll. A parent CANCEL or changed owner leaves no click to deliver
later. A valid physical release performs its click once before a later
face can receive it; keyboard and accessibility still use their normal
click action. Reduced motion reveals the back without animation. A covered,
detached, recycled, or no-longer-current
Services row retires the unfinished turn, and a date rollover cannot
publish yesterday's passage. Returning from the reader on the same day
keeps the still-bound settled card revealed. The later Shanghai day clears
the old face on focus or the next tap. An open reader does not change at
midnight; toolbar and system Back return to the calling task. No card-state
write.

The reader labels the offline source and requires a separate explicit text
Share action. It offers only the displayed existing passage through Android's
chooser; reveal, open, cancel, resume or Back do not share. The local text
faces are not the original character covers, and original articles, the
web reader, share experience and backend remain missing. No new passage,
permission, media or account access.

[Verified, host] The [P9 probe](../../tests/ci/test_my_assistant_entry.py) uses
the real binding, card, catalog, reader and share callbacks with clock and
Android doubles. The predecessor failed the first-reveal control. The probe
covers both presentation profiles, exact axis and crossover, repeated taps
before settlement, focus/page/holder retirement, reduced motion, denied launch,
Shanghai midnight, exact selection, return and explicit chooser behavior. Installed Android task behavior, focus,
layout, chooser delivery and paired official 2.7.6 are **NOT_RUN**.

### Open and search the local News Center (P9.2-0 → M245/M247/M246)

[Verified, L3 static] [QuickMenuCardProvider](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/quickmenu/QuickMenuCardProvider.java)
dispatches the ordinary News tile with flags 0x10008000 (new and clear task).
The [original manifest](../../archived/decoded/AndroidManifest.xml) keeps News
out of Home's task. [NewsActivity](../../reference/source/com/mimikko/mimikkoui/information_feature/function/news/NewsActivity.java)
starts with Daily Picks; [menu g](../../archived/decoded/res/menu/g.xml)
selects it or Discover without swiping the outer pager. The toolbar opens
[NewsSearchActivity](../../reference/source/com/mimikko/mimikkoui/information_feature/function/news_search/NewsSearchActivity.java).
Search submits explicitly and opens a particular result's detail. Original
feeds, discovery categories and article rendering depend on historical services.

[Provisional] **Services → News Center** opens a fresh private News task with
its own affinity, never clearing Home or the Bangumi task. Daily Picks and
Discover are two fixed controls. They present only the existing offline
edition's recommendation and news text, respectively, not new or original
articles. Its native search matches these two texts and opens the exact
selected article. Back from detail returns to its originating tab or current
search result list; Back from search returns to the current center tab.
A running search is local and explicit, with no history, account, external
route, background work, network access or new grants. The original feed,
content, category set, web reader, vendor share payload, rewards and exact
styling remain unavailable. The separate Discover surface is unchanged.

[Verified, host] The former live Services tile failed the new launch control.
The [P9 entry probe](../../tests/ci/test_my_assistant_entry.py) exercises the
actual row listener and isolated intent, refusal and stale owner. The
[local News probe](../../tests/ci/test_local_news.py) executes the production
center, search and exact text detail in Android doubles, checks stale results,
explicit submission, fail-closed IDs, restored tab/search state and the
same-task child/Back intent boundary. Since the scope links no original data,
a missing local match does not imply a historic search result was absent.
Android focus, Back/Recents, task transitions, keyboard and paired 2.7.6
remain **NOT_RUN**.

#### Share the local article from its detail (M246)

[Verified, L3 static] [NewsDetailActivity.abY and its Share listener](../../reference/source/com/mimikko/mimikkoui/information_feature/function/news/NewsDetailActivity.java#L54)
place a native Share action in the detail toolbar. It calls the original
article page for its share payload. Neither the payload nor the historical
article is recovered by the local reader.

[Provisional] Open a particular article from the News Center or its search
results, then press **Share text**. The detail opens Android's chooser for
only its displayed offline title and article text, prefixed with the local
edition label. No article URL, image, vendor share payload, recipient,
reward or account information is offered. The app does not send to a
destination. Center, search, invalid IDs and retired or covered detail
views cannot offer text. Repeated presses before the chooser takes focus
do not stack it. Cancel or an unavailable chooser leaves the same article;
Back preserves the originating tab or search results.

The [focused host test](../../tests/ci/test_local_news.py) opens both
different local articles through the real center and search routes and
checks the exact chooser text, denial/retry, stale/double presses and Back
with Android doubles. Installed chooser behavior and paired official 2.7.6
remain **NOT_RUN**.

### Customize the current Services page (M147)

**PROVISIONAL #13/#33, L3 static.** The [original entry and activity](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditActivity.java)
use [bo](../../archived/decoded/res/layout/bo.xml) for a full-height pane:
fixed OK below the recycler, 20 dp vertical list inset, separate
[heading gz](../../archived/decoded/res/layout/gz.xml),
[section h0](../../archived/decoded/res/layout/h0.xml) and
[item gy](../../archived/decoded/res/layout/gy.xml). The
[adapter](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/ServiceCardEditAdapter.java)
hides the handle for Available and both edit affordances for the protected
Added panel. [ItemDragCallBack](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/cardedit/c.java)
permits vertical swaps only between editable Added rows. The activity
writes after each swap, Add or Remove; OK just closes the editor. It does
not stage a separate deck for confirmation.

The [maintained editor](../../app/src/main/java/org/mimikko/launcher/assistant/ServiceEditor.java)
now inflates corresponding native panel, heading, section and item
layouts. Reused row types do not rebuild each control while list focus
moves. The button and labeled 48 dp action targets retain Android
keyboard/A11y behavior; the ordinary icon aliases, window/skin and RTL
margins are maintained-platform adaptations. Added retains exact catalog
order and IDs, Available appends via the existing model, and packing only
affects the visible deck. Neither exit route rewrites order. No provider
lookup, account, app permission, or legacy state import is added.

The attached, settled Services page and its current editor own the
edit from Customize to dismissal. A late Add, Remove, drag or nested
move from a detached, unfocused, recycled, or replaced owner cannot
change either persisted order or the live deck. A focused move picker
can still publish while its editor temporarily lacks window focus.
Back or OK returns to the current Services visit and preserves an
accepted edit. Focus restoration stays on the attached Customize row
after packing and never transfers to a replacement editor.

The focused Java transaction probe rejects a prior edit owner before
it touches the shared grid and verifies the next visit can still
drag, add, remove, exit, and reopen. The window-focus projection
covers both the parent and exact modal child; XML checks preserve
the static bounds and native control order. These use synthetic UI
doubles and source geometry, not installed Android. In an authorized
paired session, compare raw-vs-packed order, both exits after live
edits, long-press drag and scroll, TalkBack, rotation and cold reopen.
Actual native dispatch, density/font/RTL, window motion, and official
2.7.6 behavior are **NOT_RUN**. Classic M46 replay does not reach M147.

## Gesture and menu ownership

**P5 Notes drawer.** [The L3 chain and candidate](notes-drawer-recovery.md) trace the logical START edge, peek, horizontal drag and Back-first delegation. The provisional host uses a separate secure window and does not mount private content during peek. Compare on isolated Android with a blank Home cell, competing P6 and item gestures, system navigation, RTL, editor IME and closing/reopening; all physical and official behavior is NOT_RUN.

Priority 2: P6, #12 with #10 for competing touches. [verified] The candidate All Apps long press opens a flat dialog, also available from a card. Locked workspace, active drag, transition or visible All Apps block that dialog. This is not evidence of any of the following L3 paths.

| Key | L3 branch [verified] | Compare independently |
| --- | --- | --- |
| P6.edit | Eligible workspace long press requests overview and haptic feedback; hardware Menu path excludes 1000 and −1001 from its overview request | [PROVISIONAL hardware Menu → current ordinary Overview](workspace-menu-key.md). Also compare blank-area touch, icon drag and special pages |
| P6.pinch | Extra two-pointer interception with touch slop excludes negative next-page IDs and 1000. Separate touch handler requests overview below 0.7 distance ratio in normal state off service; above 2.5 requests workspace from overview | [PROVISIONAL candidate path and remaining checks](#p6-pinch-to-overview) |
| P6.fling | Resize and drag checks precede quick-menu controller in DragLayer; controller rejects service page. Move requires one pointer, vertical travel over 25 dp, absolute vertical speed over density-scaled 400 per second and horizontal travel below half vertical | Slow, diagonal, two-pointer, interrupted stream and open floating view. Test UP and CANCEL separately: same terminal branch |
| P6.direction | Up maps to callback 0 then slot 2; down to 1 then slot 3. Both slots registered on the same menu manager; an already visible layer can receive dismissal instead | Both directions, opposite direction to dismiss, repeat during opening |
| P6.type | Type read fallback 1 selects **shortcut**, otherwise **quick menu**; registration rechecked on resume | Switch via M167, return and reopen; do not equate a settings fallback with an observed selection |
| P6.back | After guide-task check, gesture layer offers Back to the showing manager before dismissal; shortcut modes 2 and 3 handle Back separately | Nested edit, item selection, normal menu, drag and floating view; compare order and single activation |
| P6.top | Help and system settings actions, Home selection and deletion; vertical slide/fade 200 ms with 56 dp fallback offset on show | Compare actual height, edit visibility, cancel and return to selected page |

### P6 blank Home hold, page reorder and return

**PROVISIONAL #12/#33.** The [L3 opened Home hold](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.java#L488-L536)
distinguishes an idle workspace hold, a page-background hold, and an
item drag. An ordinary hold requests Overview and native long-press
feedback. In Overview, a page hold invokes the pager's existing reorder
operation. [L3 Launcher](../../reference/source/com/android/launcher3/Launcher.java#L1682-L1710)
taps a page to return to that page, or taps the workspace background to
close without choosing a different page. The [L3 end callback](../../reference/source/com/android/launcher3/Workspace.java#L1556-L1593)
uses the actual child order; the maintained writer and removal transaction
are unchanged.

The native callback now keeps these actions with the resumed, focused
and attached workspace. A normal hold originates at the live workspace,
current visible Home cell layout or native dock background; a stale page,
Services or active pager/drag owner cannot open Overview. The structural
first Home page still allows an ordinary hold. In Overview, only actual
native reorder admission acknowledges a page hold and gives feedback;
a reserved page cannot pretend to start a drag. A thumbnail must still be
the attached native screen for its current index when tapped. The distinct
Add tile and existing keyboard, accessibility, persistent order, drag,
folder and Home selection owners stay separate. No new gesture or art
and no change to stored pages.

The [host callback probe](../../tests/analysis/run-overview-input-owner-probe.py)
takes the pinned applied `src/com/android/launcher3` directory. The old
callbacks opened Overview from an unrelated empty view, acknowledged a
rejected reserved-page hold and let a stale foreign thumbnail snap to an
unrelated page. The probe uses the actual native entry, tap and reorder
start methods with synthetic windows, a separate competing touch/drag
owner and reserved pages; it also checks hold, native reorder admission
and adjacent-page return. It does not execute drag settlement, persist
an order, or send input to Android. Hosted Welcome and the existing
candidate first-run and folder replays do not exercise this path. On a
disposable emulator with an offline working Home, hold an empty cell,
reorder a populated ordinary page and tap an adjacent thumbnail; check
Back, protected pages, drawer/folder and reopen separately. Installed
Android and paired official 2.7.6 remain **NOT_RUN**.

### P6 departure from the selected Overview Add tile

**Verified L3 static.** The [native transition caller](../../reference/source/com/android/launcher3/bi.java)
invokes the departure from [MimikkoWorkspace.mQ](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java)
before iterating page animations. The selected transient Add page asks the
pager to snap to its preceding page in 400 ms; the Add page remains bound
until a delayed 150 ms alpha/background-alpha fade ends. This is part of
the existing Workspace state transition, not a new modal or saved screen.

**Provisional candidate.** A normal animated departure admits this path
only from the same attached, focused and settled Add tile, with no competing
touch, item drag, reordering or floating window. An intervening temporary
drag slot is still skipped in favor of the exact bound predecessor. The
existing native free-scroll exit starts the 400 ms predecessor snap request
and uses that destination for normal page-alpha targets. The Add page's
two-channel fade belongs to the same native state AnimatorSet, avoiding a
second owner of its content and background. The transient tile cannot be
activated while departing. A parent cancel (even before the delayed child
starts), new state, cover, detach or rebind retires the exact owner; a late
callback cannot remove a replacement or redirect a newer Home selection.
Nonselected Add, incomplete movement, disabled animation and other exits
retain immediate cleanup. There are no new saved pages, writes or role
changes.

Early retirement captures the exact active native snap receipt. The
native direct-page setter clears the pending page before future scroll
ticks can conclude the transition, so it balances that captured Add
transition itself. A newer native snap, even to the same predecessor,
direct Home selection, a gesture or a reentrant page-switch callback
cannot be mistaken for the old snap. Native natural completion stays
independent; an unclaimed pager transition retains its existing behavior.

**Verified, host only.** The existing [applied Overview probe](../../tests/analysis/run-overview-add-probe.py)
now executes the real maintained Workspace transition and state-animation
hooks on synthetic pages and animation doubles. The exact parent removes
the selected Add before the state animator runs. Candidate controls
pass for predecessor identity with/without a drag slot, requested timings
and distinct alpha ownership, input gating, canceled parent, old/replaced
owners, newer navigation and ordinary fallbacks. The expanded probe
executes PagedView's actual snap, direct selection, abort, force-finish,
scroll completion and transition begin/end methods rather than assuming
a settled page. It reproduces the intermediate candidate's stranded
transition over four later ticks. The forward repair passes interruption,
natural completion, a finished clock with an unpublished target,
same-destination and different-destination successor snaps, direct Home
selection, reentrant Overview/navigation, active touch, unclaimed motion
and the existing fast-profile duration cap. All three affected native
patch sections apply and reverse against the pinned Launcher3 revision.
Actual Android frame duration, platform animation scaling, touch/accessibility
and paired official 2.7.6 remain **NOT_RUN**.

### P6 pinch to overview

[verified, source] [MimikkoWorkspace Smali](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.smali) lines 1900–2038 and 2074–2206 are separate paths. Idle interception uses the strict absolute touch-slop boundary and excludes negative IDs and the companion ID 1000. Direct touch uses the Euclidean span captured at the second pointer down, strict ratio **below 0.7** for normal-to-overview off service, and **above 2.5** for overview-to-normal.

[PROVISIONAL] The candidate disables the older Launcher3 interactive scale/velocity animation in the regular variant and uses the existing animated Overview and Home entry points from Workspace on the crossing move. A settled companion's child keeps its own gesture; Workspace itself can use the direct-touch branch. The candidate also rejects transient and service pages, stale or replaced pointers and competing gestures. The original Mimikko interception and ratio handlers run before stock
Workspace handling and do not test whether any accessibility service is
enabled. The maintained Workspace now yields to Android touch exploration
and an active accessible drag, instead of disabling pinch for all enabled
accessibility services. The same Home → Overview → Home gesture remains
available when an enabled service does not take touch exploration.
Long-press Overview and Back remain available. The
[host probe](../../tests/analysis/run-overview-touch-exploration-probe.py)
(run with the patched Workspace.java path) uses the real patched Workspace dispatch and recognizer to distinguish the
two service states. It also checks a mid-stream exploration change, strict
ratio endpoints, stale pages, companion child ownership and competing native
owners. Compare Android delivery with each type of service before claiming
matched accessibility behavior. No layout or preferences are written by the recognizer.

[unverified] Android and paired official 2.7.6 NOT_RUN. Compare the strict boundaries, sub-slop direct touches, companion/blank cells, open floating surfaces, drag, Notes edge/peek, rotation, RTL, interrupted gestures and the transition frames on matched isolated profiles. Exact L1 defaults UNKNOWN. Classic replay M46 covers icon entry, Back, second launch and cold reopen; it does not send a two-finger Home gesture.

### Reorder ordinary Home pages with the companion parked or trailing

**PROVISIONAL #12/#33.** The archived [Workspace.a/b reorder range](../../reference/source/com/android/launcher3/Workspace.java#L1538-L1548) accommodates special leading pages; ordinary Overview holds use the [launcher reorder dispatch](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.java#L513-L527) and publish the existing page order on completion. In the current dual topology, the exact held ordinary screen owns a contiguous range on its side of any reserved page. A parked companion is not a prerequisite, and a trailing companion does not disable ordinary editing. Both pointer hover and an accessible adjacent move refuse the companion, structural Home, Services, Add and temporary pages as destinations. The final hover callback rechecks its range before moving a page. The native single ordinary-page hold remains available to the existing removal owner.

The [native host check](../../tests/analysis/run-overview-input-owner-probe.py) reproduced two failed long-press starts before this fix and covers ordinary reorder on both physical directions, a bound role in three positions, parked and legacy layouts, the actual final writer callback, and its existing typed order projection. No screen is removed, selected, created, or written through a new path. The [queued hover check](../../tests/analysis/run-overview-reorder-probe.py) rejects a target retired while waiting. Android long-press/drag, TalkBack, a real disk reopen and paired official 2.7.6 remain **NOT_RUN**.

Pointer reorder exclusively owns the pager from its accepted hold until both native reposition callbacks finish. A stale accessible Move cannot change or submit the held order, and accessibility focus still reaches the platform without redirecting the owned pager. A settled accessible Move submits through the same native order writer without starting a pointer or delete session. The [native ownership probe](../../tests/analysis/run-overview-move-ownership-probe.py) reproduced and verifies those failures, and checks that ordinary Overview Back retires a queued hover and pending drop before returning, retaining already-applied order. This is host callback evidence; actual Android input dispatch and paired reference remain **NOT_RUN**.

### Separate bottom panel

[verified] P6.panel is a different surface. The bottom pager is centered at the bottom, 200 dp high with bottom inset margin; translation resource 24 dp. Child entrance uses 150 ms with index × 30 ms delay; exit uses 60 ms with (count − index) × 15 ms delay. The presenter configures three columns and six items per page. [unverified] Exact opening gesture and visible ordering remain to be captured; neither vertical direction above proves entry to this panel.

| P6.panel order / action | L3 label and route [verified] | Candidate comparison |
| --- | --- | --- |
| 1 / 2 | `小工具` (widgets) → add-widget handler | #13 dialog widget action |
| 2 / 3 | `桌面设置` (desktop settings) → M150 | #14 not M63 |
| 3 / 4 | `公告签到` (announcements and check-in) → `/checkin/sign` | #16 missing from workspace dialog |
| 4 / 11 | `隐藏应用` (hide apps) → `/apphider/password` | #12 visibility control; password route unverified |
| 5 / 8 | `系统设置` (system settings) → Android settings | #14 app management is a different target |
| 6 / 0 | `帮助` (help) → `/launcher_settings/help/main` | [Offline Help and Feedback](#p6-help-and-feedback) |

### P6 bottom-tile grid and press

**PROVISIONAL #12/#33.** [L3 d0](../../archived/decoded/res/layout/d0.xml)
and its [v21 variant](../../archived/decoded/res/layout-v21/d0.xml) bind
wrap-content condensed 12 sp labels, 4 dp icon spacing, uppercase text and
[p](../../archived/decoded/res/animator/p.xml) for pressed opacity. The
[adapter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/overpanel/b.java)
sets each tile centered in a weighted GridLayout cell.
[BottomPage.n/o](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/overpanel/BottomPage.java)
own entrance and exit across the six labels. These are static v19
observations, not installed official 2.7.6 evidence.

[The maintained panel](../../app/src/main/java/com/android/launcher3/DesktopBottomPage.java)
keeps three equal columns and two rows, centering the original-format
[interactive labels](../../app/src/main/res/layout/desktop_bottom_tile.xml)
instead of making full columns clickable. Blank cell space stays inside the
panel, not on the close scrim. The label owns the native press and cancel
state with 0.5/1 alpha, while its cell owns the existing slide and fade.
Before staggered entrance the label is inactive; reduced motion immediately
shows it. Exit clears pressed state and disables the label. Retiring motion
invalidates the old reveal before canceling, including a delayed start
dispatched inside cancel. No change to
trigger, action destinations, ordinary/profile artwork, or live underlay.
The 48 dp minimum target, keyboard focus outline and fixed dark-panel white
text are maintained-platform choices, not donor skin parity.

Host probes compare the pressed animator to its donor and exercise the
actual tile, motion and cleanup methods against isolated view doubles.
`python -m unittest discover -s tests/ci -p 'test_desktop_bottom_tiles.py'`.
Installed hit bounds, swipe cancellation, keyboard/TalkBack and matched
2.7.6 captures **NOT_RUN**. Check the gap between two tiles, hold and drag
off a tile, then activate each action by touch and keyboard on both narrow
and large-text displays. Verify no route when pressing before reveal or
repeatedly during exit, and confirm the ordinary profile still opens without
any comparison-only graphics.

### P6 Help and Feedback

[Verified, L3 static] Both the [Overview help button](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.java)
and [bottom presenter action 0](../../archived/decoded/smali_classes3/def/ayu.smali)
route to M154. The original [Help activity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity.java)
binds Feedback separately from the network-backed category, question and
header requests. The original [manifest](../../archived/decoded/AndroidManifest.xml)
uses label o5. The action label a80 maps to text_feedback. Its destination
is /user/feedback, not the default Home guide.

[Verified, L3 static] The [iw top bar](../../archived/decoded/res/layout/iw.xml)
places Help at logical start, Set as Home in the center, and system
Settings at logical end. Its listener opens system Settings, not M150.
The [top bar owner](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.java)
exchanges the three normal controls for the delete target while holding a
page. It uses a 200 ms slide/fade, and the 56 dp height is separate from the
lower action strip.

[PROVISIONAL #12/#17/#33] The ordinary and local-comparison Overview use the
same top action owner. Set as Home stays on the same page and uses the
existing stable choice; the system action uses the existing exact system
Settings resolver. No longer show a duplicate lower Home button. The lower
Remove action and the drag target still use the existing transaction and
commit fade. A competing floating owner, lost focus, an unrevealed action,
reordering or a stale exit cannot launch a normal top action. Ordinary icons
are maintained/native approximations of the left, center and right marks.
From either Overview header or the sixth Bottom panel tile, open Help. With no original service, [the private
screen](../../app/src/main/java/com/android/launcher3/LauncherHelpActivity.java)
explains the unavailable articles instead of inventing content or retrying
a request. Feedback opens the existing [local draft](local-feedback-draft.md)
directly; it does not impersonate the original history, submit or log in.
Back or Keep in the editor returns to Help. Back from the Help index
finishes Help. No original list, hero, refresh, web feed or exact skin is claimed.

The pinned official APK manifest requests portrait (1) for Help, Question
and the Feedback editor. Feedback also requests initial IME hidden with
panning (0x22). The private Help and Feedback activities now make those
requests, including when opening an offline topic within Help. They do not
change Home orientation, programmatically hide an active keyboard, or
force these policies on multi-window or large-screen devices. The source
manifest and native navigation callbacks have host coverage; actual IME
panning, rotation and paired-device behavior have not been measured.

#### Read a topic from the Help index (M154 → M156)

[Verified, L3 static] [HelpActivity.c](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity.java)
distinguishes a category (type 2, M155) from a direct question (type 1,
M156); the title and summary travel together for the latter.
[QuestionActivity.abY](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity.java)
sets the title and loads the received body in a separate screen. Neither
original question bodies nor the original category responses are bundled.

[Provisional] The ordinary Help index keeps the original-content
unavailable notice and independent Feedback action. An explicitly
labeled **Offline help for this build** section links the two existing
local Discovery guides. Either topic opens the title and readable
maintained text on its own pane: one offers the existing Desktop
settings screen, the other Android's standard Home Settings. No
handoff occurs until its explicit action is pressed. Missing handlers
leave the same topic visible. Back from a topic restores the same
index without remounting the list. Recreation restores only a known
topic identifier, never an action. There is no role change or request,
network client, WebView, M155 data or substitute original content.
The equivalent article lives in the same Activity, not the original
Activity stack. M157's separate missing-Home-Settings fallback is
unchanged.

[Host only] DesktopBottomPageStateTest and test_launcher_help.py exercise
one-shot selection, retirement, label identity, both Help handlers,
focus loss, replacement, unavailable destinations, recreation and Back
with synthetic owners. The focused header probe covers all three callbacks,
the 200 ms transition and rapid re-entry, reduced motion, exclusive delete
target and the live top-owner guard. On a disposable Android target compare both entries,
swipe cancellation, drag interruption, large text, task reentry, draft
retention and the two Back steps. Installed and paired 2.7.6: NOT_RUN.

#### Carry the committed Settings skin into Help (M203 → P6 → M154/M156)

[Verified, L3 static] [HelpActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpActivity.java),
[HelpListActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/HelpListActivity.java)
and [QuestionActivity](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity.java)
use [BaseSkinActivity.aeq](../../reference/source/com/mimikko/mimikkoui/ui_toolkit_library/view/base/activities/BaseSkinActivity.java#L65-L106).
The base chooses Default or applies the current local Custom bitmap before
the screen's color hook. The original question body is transparent with
skin-dependent text ([QuestionActivity.abY](../../reference/source/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/QuestionActivity.java#L31-L53)).
That inheritance does not restore the original Help catalog.

[Provisional] Apply a private Custom theme in Settings, return to ordinary
Home, and open Help from Overview or the Bottom panel. The native index and
both existing offline topics now share the same committed photo, opacity,
blur and accent used in the maintained Settings shell. Opening a topic,
returning from a child Settings or Feedback window, and Back to the index
do not change the theme record or reload a topic. A separately reopened Help
window reads the saved theme again. Fresh Default keeps the unchanged
plain shell, controls and Back. Labels still use the maintained high-contrast
paint, not the donor's WebView CSS or an original pixel claim.

Only the current attached, resumed and focused Help window can publish.
Leaving or covering it synchronously withdraws the private drawable;
retired decode results cannot paint. Once a window has displayed a private
photo, it stays capture-protected until that window closes, including while
Android replaces its previously submitted frame. A new Default window
does not acquire protection. No expanded photo access, persisted grant,
attachment read, automatic system action, Help web content or write.

[Host only] With the same source-derived Settings theme/Help fixtures, the
baseline failed the exact focused index receipt after a real synthetic
local commit. The fixed branch tests that index, shared article, Settings
return in either focus/resume order, independent Feedback, read-only
reopen, Default change and retired worker. Scoped native Java compiles
against Android API 35 and normal resources link with AAPT2. Neither the
existing Welcome fixture nor the installed two-app folder fixture exercises
this route. Installed capture, actual window/pixel/Back behavior, M155
catalog and paired 2.7.6 are **NOT_RUN**.

### P6 trigger and M167 version

[verified] Further L3 inspection against [the P6 base](https://github.com/Mustayot/Mimikko/commit/18979fe12d745b2a8c6d0bb7998f43da778b4994) distinguishes three surfaces. This supplements the earlier candidate snapshot. None of these joins proves the official default or actual pixels.

1. **Vertical gestures.** `MimikkoLauncher.setContentView` wraps the content through `ayi.bo`. `GestureDrawerLayout` installs the controller on DragLayer and registers the callback. The L3 guide (`n6`, `na`) describes opening outside the service page and exiting in either direction. MOVE samples the active pointer; thresholds round positive dp values to pixels. The common UP/CANCEL branch checks final displacement against the last MOVE velocity. Do not infer that cancellation should open a menu in the maintained app.
2. **M167.** `axj` presents `老版` (Old, 0) then `新版` (New, 1); changing the selection saves K59. The L3 resource IDs 0x7f120480–0x7f120482 join to `a4i`–`a4k`. Old uses the quick manager with linear lists. New is the read fallback and uses the shortcut manager with four grid spans, including a span-size lookup. The animation-speed setting K61 is not the opening speed threshold. [M167 recovery](quick-menu-settings-recovery.md) applies the recovered speed factors and app-name control to New. The [candidate](../../app/README.md#vertical-menus-and-overview) uses a uniform grid or one column, not recovered tile spans, pool entries or edit modes.
3. **Overview.** `MimikkoLauncher` delegates creation and `jm` setup to Launcher. In the default L3 resources, Launcher inflates `hs` (0x7f0d013a). Its initially hidden `yz` (0x7f0a03b1) includes `k4` (0x7f0d0190), a horizontal bottom row. `jn` binds the actions below. The ordinary blank-area long press reaches `ad` → `e` → OVERVIEW. The workspace transition obtains this group through `jv`; `be.IW` tests the OVERVIEW destination for its target alpha. Check actual visibility after transition rather than reading the initial visibility as a permanent exclusion.

| P6.overview, L3 order | Resource / handler | PROVISIONAL candidate destination |
| --- | --- | --- |
| 1 桌面设置 (desktop settings) | `a5r` / `Launcher$38` → M150 | [M150 Launcher settings](launcher-settings-recovery.md), including M167 menu options and local icon packs; Desktop tools is a separate footer destination |
| 2 隐藏应用 (hide apps) | `b5` / `Launcher$40` → password route | Drawer visibility only, no password protection |
| 3 小工具 (widgets) | `afm` / `Launcher$39` → add widget | Existing widget picker |
| 4 公告签到 (announcements and check-in) | `a69` / `Launcher$2` → check-in | Local journal; no announcements or original service |
| 5 批量整理 (batch organize) | `bs` / `Launcher$3`, GONE and empty handler | No control |

[verified] The separate `k5` (0x7f0d0191) declares a BottomPage. `MimikkoLauncher.dD` can request LAUNCHER_MENU, whose transition in `ayb` casts the group returned by `jv` to BottomPage. [unverified] A matching inflation or replacement of the default horizontal group and a reachable trigger for this path have not been established. Do not assign the six panel actions above to either fling, or assume the guide's earlier help and system-settings hints prove that this pager appeared. Verify resource variants, state, actual order and the caller on each track.

#### Dismiss the normal menu from its scrollable rows

[Verified, L3 static] [GestureDrawerLayout](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout.smali#L501-L617)
intercepts the active vertical manager (2/3) and supplies the controller and
the same showing child with its stream. Its direction callbacks close the
showing manager for either direction. [Old](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/d.smali#L276)
uses the replacement editing flag; [New](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/d.smali#L128)
excludes modes other than normal mode 1. Neither manager's touch exclusion
checks coordinates or vertical scrollability. [Controller d](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/core/a.smali#L78-L263)
samples MOVE velocity and tests final distance, speed and alignment in both
directions. These are L3 static observations, not an installed replay.

[Provisional candidate] The normal Old/New window no longer disables that
existing vertical detector solely because DOWN is on a scrollable list or
grid. On a qualifying MOVE it cancels the old child exactly once; the
qualifying UP then uses the existing Old dismissal or New directional
exit. Slow vertical scrolling and horizontal row actions remain native.
Old replacement and New edit/pool streams keep their own owners. The
showing menu now also observes a later MOVE after an initial slow
vertical scroll or horizontal row movement, as the L3 controller does.
A later qualifying vertically aligned MOVE can capture; until then the
native child keeps each event. Home opening still yields its failed
first crossing and does not retain that menu-only watch. Covering window
focus loss, replacement, Edit and explicit Settings entry retire the
watch; only a fresh DOWN can rearm after cover. CANCEL, extra pointers,
an uncaptured sparse UP and a retreat within the distance threshold do
not close the menu. No changes to entries, launch routes, choices,
preferences, thresholds or Home opening gestures. The historical
release-on-CANCEL and qualification on UP without an earlier qualifying
MOVE remain outside this bounded repair.

[Verified, host] In the exact predecessor, the actual dispatcher and
shared motion detector failed to capture a qualifying fast first MOVE
on a scrollable Old list and a scrollable New grid. The candidate's
[test](../../tests/ci/test_old_quick_menu_inline.py) drives both real
dispatch/exit and motion methods, using Android view/velocity/animation
doubles. Both directions, one/both scroll scroll directions, ordinary slow
scrolling, horizontal movement, sparse UP, cancellation, multi-pointer
turnover, reversal, no-motion exit, fresh taps and the replacement/editor
owners pass. The later exact predecessor at `6f6157e3` separately
discarded the watcher on a first 60 px slow MOVE and failed to capture a
subsequent qualifying fast MOVE in both Old and New. The current probe
extracts the actual dialog policy choice, verifies late vertical capture
in both directions after slow or horizontal movement, terminal negatives,
and exact unchanged Home first-crossing yield. The added focus turnover
discriminator requires no stale close and a fresh eligible close; inline
Replace turnover and nested entry cancellation remain covered. Nine
inline/dispatch tests pass, along with the exact pinned native Home
gesture owner, two Old horizontal reveal and three New modal controls. Android gesture
delivery, real RecyclerView physics, TalkBack and paired 2.7.6 **NOT_RUN**.
Retest a long New menu and Old in a short window, including slow list
scroll, fast up/down close from a tile, Back, Replace and Edit.

#### Open the selected P6 menu from an ordinary Home app icon

[Verified, L3 static] [DragLayer](../../reference/source/com/android/launcher3/dragndrop/DragLayer.java#L172-L203)
checks widget resize and drag before the registered Quick Menu controller.
[That controller](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/core/a.smali#L264-L459)
uses the current workspace, excludes Services and competing foreground owners,
and tests vertical travel, the active pointer and its speed without checking
for an empty launch cell. [GestureDrawerLayout](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/core/GestureDrawerLayout.java#L157-L195)
routes the two directions to the existing menu manager.

[Provisional] A native, handled DOWN from an enabled, bound app icon on the exact
settled ordinary Home page can now start the existing vertical Quick Menu
gesture. The app icon does not handle movement on behalf of DragLayer: a tap,
long press, slow pull and horizontal navigation keep their existing routes.
The app-icon stream retires on detach or replacement, invalid placement, lost
Home ownership or cancellation. The initial recovery kept dock gestures
separate; the [native dock follow-up](#open-the-selected-p6-menu-from-a-dock-app)
covers ordinary dock applications, not folders, widgets, the app drawer,
companion-owned cells or Services. The existing thresholds, direction,
menu version and rejection of CANCEL are unchanged.
No catalog query, new app launch, preference or permission was added.

[Verified, host] [The focused replay](../../tests/ci/test_home_menu_icon_touch.py)
uses actual gesture owners and API doubles. With the pinned applied Launcher3
directory supplied as `MIMIKKO_PINNED_GESTURE_SOURCE`, it additionally executes
the actual BubbleTextView DOWN and DragLayer intercept methods. The preceding
candidate lost the app-icon stream before it could qualify. The fixed replay
covers both directions, ordinary tap, slow/diagonal/native competing inputs,
the still-working blank-cell path and rejected retired or out-of-scope sources.
Pinned API 35 Java and ordinary resource linking pass. Actual Android dispatch,
input timing and paired official 2.7.6 are **NOT_RUN**. The existing hosted
fixture does not fling from a bound Home icon.

#### Open the selected P6 menu from a dock app

[Verified, L3 static] The [Dock/Hotseat](../../reference/source/com/android/launcher3/Hotseat.java#L73-L89)
maps the saved rank into the row or the vertical column. It yields native
contact in its [normal workspace state](../../reference/source/com/android/launcher3/Hotseat.java#L129-L132).
The [root DragLayer](../../reference/source/com/android/launcher3/dragndrop/DragLayer.java#L172-L203)
also feeds that stream to the registered vertical controller after resize
and drag. The [controller](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/core/a.smali#L264-L459)
checks page, foreground, distance and velocity, not a workspace cell hit.
This is static evidence rather than installed official input behavior.

[Provisional] A fast one-finger swipe starting on a real, enabled app icon
in the current dock now opens the existing selected Quick Menu in either
direction. The native child still owns DOWN. The bound app, exact dock
layout and rank-mapped native cell, and the same settled ordinary workspace
page must remain current through release. Native portrait or vertical
hotseat mapping supplies the cell, not the item's persisted x/y.
Normal app taps, native drag/Notes/resize priority, slow drawer motion,
the actual All Apps button, empty dock cells and non-app icons keep their
previous paths. A canceled release, rebound icon, changed workspace,
displaced dock or companion/Services page cannot open the menu.
There is no new placement, setting, role or app-launch route.

[Verified, host] The [same focused replay](../../tests/ci/test_home_menu_icon_touch.py)
runs the applied pinned child DOWN, DragLayer and Hotseat interception,
Workspace bind handoff and Hotseat rank methods. The previous eligible dock DOWN let the competing drawer
controller take the stream before the qualifying move. Both directions
and mapped orientations, normal taps, slow swipe, native drag priority,
CANCEL, changed rank/layout/page and non-app inputs are covered.
The gesture owners and native rank methods compile against API 35.
Installed native hit testing, long press, touch timing, display/RTL,
accessibility and paired official 2.7.6 are **NOT_RUN**. The current
emulator comparison does not fling from a bound dock icon.

#### Open the selected P6 menu from a closed folder icon

[Verified, L3 static] [Original DragLayer interception](../../reference/source/com/android/launcher3/dragndrop/DragLayer.java#L172-L203)
offers input to the registered vertical controller after native resize and drag.
[The controller](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/core/a.smali#L264-L459)
checks the current Home, competing foreground, pointer, distance and velocity,
not the type of a closed icon under the finger. [Original FolderIcon touch](../../archived/decoded/smali/com/android/launcher3/folder/FolderIcon.smali)
still owns the child's ordinary ingress and long-press cancellation.

[Provisional] A closed native FolderIcon that handled its own finger DOWN can
now start the existing Quick Menu fling on the active ordinary Home page or in
the dock. Taps still open the folder; native drag and resize still take priority.
The exact folder, item, cell or native dock rank, and settled Home page must remain
bound through release. Opening, dissolution, replacement, detach and CANCEL
retire the stream. The menu routes, thresholds, ordinary app icons, folder
contents and placement writes are unchanged.

[Verified, host] Use the existing [gesture probe](../../tests/ci/test_home_menu_icon_touch.py)
with `MIMIKKO_PINNED_GESTURE_SOURCE` pointed at the patched pinned Launcher3 package
directory including `folder/FolderIcon.java`. The predecessor lost the closed
folder's DOWN to the competing drawer before the qualifying move. The candidate
passes both directions on the desktop and portrait/vertical dock; ordinary
tap/long-press drag, stale folder and dock ownership, canceled and unsupported
sources remain distinct, with no action from an already open folder. On-device
section hit testing, actual tap/open and long-press dispatch, gesture feel,
accessibility and paired official 2.7.6 are **NOT_RUN**.

#### Open the selected P6 menu from the dock on the Companion desktop

[Verified, L3 static] [The Companion is a real bound page at ID 1000](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java#L533-L544).
[The normal Hotseat admits native child touches](../../reference/source/com/android/launcher3/Hotseat.java#L73-L89)
and [does not intercept them in normal Workspace](../../reference/source/com/android/launcher3/Hotseat.java#L129-L132).
[DragLayer](../../reference/source/com/android/launcher3/dragndrop/DragLayer.java#L172-L203)
offers the stream to the registered Quick Menu controller after resize and drag.
[That controller](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/core/a.smali#L264-L459)
excludes Services (−1001), non-normal Workspace, and open floating views when starting a menu;
it does not exclude the bound Companion page beneath the dock.

[Provisional] After a real app icon or closed folder icon in the dock handles a
finger DOWN, the same fast upward or downward swipe works from the dock on
the settled Companion desktop. The dock rank, exact icon and the same desktop
must remain current until release. This does not admit icons or role input in
the Companion desktop workspace itself, change the All Apps button, or give the
menu priority over widgets, native drag or Notes. Taps, slow drawer travel,
the selected menu version and workspace storage are unchanged.

[Verified, host] The focused [P6 probe](../../tests/ci/test_home_menu_icon_touch.py)
reproduces the previous handoff of the first move to the drawer, both with the
stock-touch peers and with the exact applied pinned Launcher3 methods. It checks
the surviving dock hold, exact-once release in both directions and dock layouts,
native app/folder taps, page replacement and cancellation. Installed gesture
routing with a real Companion, device UI and paired official 2.7.6 are **NOT_RUN**.

#### Open the selected P6 menu from a native Companion desktop cell

[Verified, L3 static] The [Companion workspace entry](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java#L533-L544)
binds a desktop, not the Services surface. [DragLayer's native controller
order](../../reference/source/com/android/launcher3/dragndrop/DragLayer.java#L172-L203)
offers its input after native resize and drag. The [L3 vertical controller](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/core/a.smali#L264-L459)
excludes Services (−1001) rather than the Companion (1000). There is no
occupied-cell exception in that controller. This is static evidence, not a
device observation.

[Provisional] A real installed app icon or closed folder on the settled
Companion desktop can lend its native finger DOWN to the same selected
Quick Menu as on ordinary Home. This is the occupied desktop cell, not
the dock or the role figure. The exact item, cell and bound desktop must
survive until release, including whether that desktop currently owns the
Companion. Taps still launch or open the same item; slow drawer motion,
drag, Notes, competing views and canceled input retain their existing
priority. This does not add a role input route, admit an arbitrary view
or widget as a launcher icon, or write a placement or preference.

[Verified, host] The [existing P6 probe](../../tests/ci/test_home_menu_icon_touch.py)
runs the applied pinned Launcher3 BubbleTextView, FolderIcon, DragLayer,
Hotseat and Workspace binding methods. Exact main `82f53982` loses the
Companion cell's upward hold to a recording drawer competitor; with no
competing drawer, it never arms the downward P6 move. The candidate
opens in both directions from exact native app and folder bindings,
including current Home ID 0 and a separate ID 1000. The probe also
checks a tap, slow drawer handoff, native drag priority, an occupied
widget cell, changed page or role ownership, and canceled release.
The companion observer, actual Android dispatch and paired official
2.7.6 are not measured here. The existing Classic replay does not
fling from a bound Companion desktop cell.

## Settings routes

Priority 3: #14 with #12 for desktop effects. [verified] Distinguish package-scoped application preferences (M63), the panel’s `/launcher_settings/main` (M150), and Android system settings. Candidate workspace settings route to private Launcher3 settings with a setup preference. System settings > Backup and restore opens the local snapshot tools; the separate Desktop tools page offers style flags, Planner, Photo studio and application management. The [M150 launcher settings slice](launcher-settings-recovery.md) restores the original section order and supported routes, including [local icon packs](icon-pack-recovery.md) and [M162 drawer layout](drawer-recovery.md), but not every row or the historical skin.

| Key | L3 route or predicate [verified] | Required observation |
| --- | --- | --- |
| M150.desktop | Icon pack and cache → desktop M163 → dock dialog → drawer M162 → scroll M165 | Compare list order and [individual settings](classic-surfaces.md#settings-and-menu-leads), preview, cancel and persistence |
| M150.optional | Float M164 requires enabled provider, Home lock uses device predicate, quick menu M167 precedes conditional eye shield | Record absent and present rows, not just switch defaults |
| M167.entry | Both menu containers reference quick-menu settings; shortcut has a mode-2 branch | Compare entry from edit versus root settings and return to same layer |
| M150.default | Resolver and false-result route to M157 default guide | Refusal, OEM fallback and return without retry loop |
| M152/M153 | Before API 23 or with both fine and coarse grants → home Wi-Fi; otherwise location permission | Test denial and approximate-only separately without real location or network data |
| M150.system | Backup list M159, lab M166, conditional notice and developer M158 entries | Check visibility before testing entry; no forced developer state |
| M150.app | Application information and About M151 | #17 compare destination, offline and Back |

Use matched disposable configurations and separate before/after records for each key. First resolve L1 entry, guide and package-gate behavior, then the special-page layout and action ownership, then individual settings. Preserve safe modern role selection, profile isolation and offline operation. Reconcile every visible compromise through the [exception register](classic-reference.md#exception-register); no exceptions proposed here.

## Sources

- [Reference pins and verdicts](classic-reference.md), [lineage](version-lineage.md) lines 234–248, 267, 284–315 and the first-line descriptors of each listed difference, [reference procedure](../development/build-and-test.md#isolated-reference-passes).
- Candidate [manifest](../../app/src/main/AndroidManifest.xml) lines 19–65, [setup](../../app/src/main/java/org/mimikko/launcher/SetupActivity.java) lines 23–90 and [layout](../../app/src/main/res/layout/home_setup.xml) lines 1–57.
- L3 [manifest](../../archived/decoded/AndroidManifest.xml) lines 46–63, 143–144. Under `smali_classes2/com/mimikko/mimikkoui/`: `launcher3/MimikkoStartActivity.smali` lines 40–92, `task/b.smali` lines 1073–1098, `servant_library/utils/b.smali` lines 358–415, `toolkit/widget/NoScrollableViewPager.smali` lines 11–34, 61–100. L `MimikkoLauncher.smali` lines 1971–1994, 2972–2989, 3015–3097.
- Under `smali/com/mimikko/`: `common/utils/b.smali` lines 687–697, 833–1010, `mimikkoui/desktopresolver/b.smali` lines 216–228, `mimikkoui/launcher3/customization/c.smali` lines 967–1035. D `avq.smali` lines 213–245, 1201–1469.
- Under `smali/com/mimikko/mimikkoui/feature_launcher_init/activity/`: [GuideActivity](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_init/activity/GuideActivity.smali) lines 11, 50–281, 336–367, 434–470, 479–529; `NewFeaturesActivity.smali` lines 14, 35–38, 118–251, 278–386, 439–470, 493–510, `NewFeaturesActivity$1.smali` lines 45–119, 150–225 and `NewFeaturesActivity$a.smali` lines 63–129.
- D fragment files and lines in the table; `awr.smali` lines 43–121, 184–225, 262–313, 350–422, `aws.smali` lines 81–156, 271–367, `awv.smali` lines 60–88; `smali/def/bjl.smali` lines 147–167.
- D `awf$l.smali` lines 74–76, 138–154, `awf$m.smali` line 558; `res/values/public.xml` lines 5145–5146, 5285–5293, 6904, `strings.xml` lines 914, 1060, 1422–1424, 1459, 1468–1469, 1553, 1561, `styles.xml` lines 3041–3050, `dimens.xml` line 170, `colors.xml` line 386. `res/layout/b0.xml` lines 2–6, `az.xml` lines 2–12 and fragment layouts in the table.
- Candidate [launcher patch](../../app/launcher3.patch) lines 85–93, 237–270, 456–468, 641–658, 1214–1250, 2284; under `app/src/main/java/org/mimikko/launcher/`: `AppLaunch.java` lines 14–39, `ExactLaunch.java` lines 12–19, `companion/HomePages.java` lines 6–22, `companion/HomeCompanion.java` lines 40–59, 119–140, `assistant/ServiceGrid.java`, `assistant/ServiceCards.java`, `assistant/ServiceEditor.java`, `assistant/ServicePage.java`. Under `app/src/main/java/com/android/launcher3/`: `WorkspaceMenu.java` lines 123–193 and `DesktopTools.java` lines 26–28, 56–75, 93–113.
- L `MimikkoLauncher.smali` lines 78–96, 314–318, 1102–1123, 1273–1350, 1423–1485, 1627–1711, 1785–1792, 1963–2108, 2236–2273, 2556–2864, 2994–3097; `model/f.smali` lines 4278–4376, `workspace/MimikkoWorkspace.smali` lines 96–138, 908–917, 953–961, 1359–1376, 1509–1541, 1900–2024, 2074–2194 and `workspace/MimikkoWorkspace$1.smali` lines 62–119; D `azf.smali` lines 66–108, 269–311.
- Under `smali/com/android/launcher3/`: `bf.smali` lines 1722–1757, 2432–2445, `Launcher.smali` lines 3782–3969, 4293–4382, 4435–4454, 5909–5952, 6146, 8669–8722, 8785–8821, 10115–10178, 10941–10978, 11137–11144, `Workspace.smali` lines 14267–14326, 14664–14670, `SettingsActivity.smali` lines 37–64 and `dragndrop/DragLayer.smali` lines 2242–2319, 2536, 2705–2709. Launcher presenter `c.smali` above lines 1214–1258, 1435–1481, 1613–1646 and servant utility `b.smali` above lines 101–115, 243–286, 343–353, 632–645.
- Under `smali/com/mimikko/mimikkoui/launcher_info_assistant/ui/servicepage/`: `ServicePageImpl.smali` lines 12, 65–92, 131, 167, 235–275; D `bak$l.smali` line 278, `res/values/public.xml` line 5524 and `res/layout/l8.xml` lines 2–4.
- Under `smali_classes2/com/mimikko/mimikkoui/`: `launcher_info_assistent/providers/b.smali` lines 29–68 and `information_feature/function/dailyshare/DailyShareCardProvider.smali` lines 174–251. Relative to `launcher_info_assistant/ui/` there: `servicepage/a.smali` lines 83–101, 119–198, 300–452, 546–563, `servicepage/a$1.smali` lines 35–64, `servicepage/b.smali` lines 119–185, 240–365, 554–665, 703–846, `servicepage/b$a.smali` lines 18–48, 157–200, `usercard/UserCardProviderImpl.smali` lines 100–177, `quickmenu/QuickMenuCardProvider.smali` lines 103–126, 305–470 and `quickmenu/QuickMenuCardProvider$a.smali` lines 24–28.
- D `ayi.smali` lines 109–238, 310–359, 404–484, 565–611, 743–851; L `gesture/core/a.smali` lines 32–58, 78–261, 264–523, `gesture/core/GestureDrawerLayout.smali` lines 87–337, 407–411, 496–608 and `gesture/core/GestureDrawerLayout$1.smali` lines 58–83. Under L `gesture/drawer/`: `shortcut/d.smali` lines 172, 245, 336–345, `shortcut/ShortcutMenuContainer.smali` lines 380–492, 543–577, 762–796, 2614–2650, `quickmenu/d.smali` lines 317, 417, 481–508, `quickmenu/QuickMenuContainer.smali` lines 126–145, 1296–1318.
- L `topmenu/TopMenuBar.smali` lines 157–238, 274, 480–498, 722–759, 949–1004, 1262–1324. Under L `overpanel/`: `BottomPage.smali` lines 342–488, 546–597, 645–653, 857–896, `CellBottomPanel.smali` lines 2–56, `a.smali` lines 139–193, 239–251, `b.smali` lines 83–150, 288–290, `b$1.smali` lines 53–63, `c.smali` lines 17–45. D `ayu.smali` lines 87–221, 247–272, 296–498.
- Under `smali/com/android/launcher3/`: `ba$g.smali` lines 230–232, 952, `ba$q.smali` lines 218–230; `res/values/public.xml` lines 1696–1697, 2152, 5831–5837, `dimens.xml` lines 139–140, 595, `strings.xml` lines 233–239.
- L3 manifest lines 63–68, 150–167; under `smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/`: `LauncherSettingActivity.smali` lines 8, 56–60, `QuickMenuSettingActivity.smali` and `SetDefaultGuideActivity.smali` line 8 each. D `axh.smali` lines 431–780, 808–1055, 1200–1240, 1270–1319, 2151–2191, 2671–2677 and `axj.smali` lines 293–355; `smali/com/mimikko/common/utils/e.smali` lines 80–125.
- P6 follow-up, L3 paths under `archived/decoded/`: L `MimikkoLauncher.smali` lines 1102–1123, 1355–1395, 1557–1567, 1797–1839, 2279–2405, 2659–2864, 3163–3188; `gesture/core/GestureDrawerLayout.smali` lines 427–496. D `bgt.smali` lines 16–36, `axj.smali` lines 82–149, 304–319, 359–445, 522–540, 594–605. Under L `gesture/drawer/`: `quickmenu/d.smali` lines 259–265, `quickmenu/QuickMenuContainer.smali` lines 840–872, `shortcut/d.smali` lines 111–117, `shortcut/ShortcutMenuContainer.smali` lines 1474–1504, 2277–2397, `shortcut/ShortcutMenuContainer$2.smali` lines 2–32.
- Under `smali/com/android/launcher3/`: `Launcher.smali` lines 4448–4454, 5909–5954, 7667, 7766–7868, 7934–7938, 9175–9188 and 9340; `Launcher$2.smali`, `Launcher$3.smali`, `Launcher$38.smali` to `Launcher$40.smali`, method `l`; `be.smali` lines 208–220, `bi.smali` lines 1017–1070; D `ayb.smali` lines 1550–1632. Resource joins: `ba$j.smali`, `ba$m.smali`, `smali/com/mimikko/mimikkoui/feature_launcher_settings/b$m.smali`, `res/values/public.xml`, `res/values/strings.xml` lines 232–239, 567–595 and 1303–1305, `res/layout/hs.xml`, `k4.xml` and `k5.xml`.
