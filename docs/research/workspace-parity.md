# First-use workspace and folder comparison

**The preset XML does not predict the first desktop.** [verified] In patched v19 (L3), a built-in layout can seed dock targets and grouped apps. The loader then has a separate first-use path that can move items and add a system-app folder. The maintained app now separates these steps, with a different resolver and safeguards for reserved or full pages. Compare the finished desktop, not only the seed rows.

[Pinned source](https://github.com/Mustayot/Mimikko/commit/2df95480695b6d919cf6cb9d9fc5526dce503ffe) for [#12](https://github.com/Mustayot/Mimikko/issues/12) (workspace logic) and [#33](https://github.com/Mustayot/Mimikko/issues/33) (visuals and interaction). All keys inherit the [ledger verdicts](classic-reference.md#verdicts): official 2.7.6 (L1) defaults UNKNOWN, L1/L3/candidate runtime NOT_RUN, paired fidelity BLOCKED. [reported] The [historical smali comparison](version-lineage.md) did not list these launcher classes among the differences, but disabled resource decoding. It cannot authenticate these layouts as L1. Use these leads provisionally; verify resources and behavior under #31 before accepting a match.

## Profile and layout selection

[verified] L3 reads `settings_key_desktop_grid_size_id` with fallback 2 and maps nonpositive values to 2. A positive ID absent from the custom profiles takes a separate display-based path. The numeric custom profile names give **rows first**. The table gives **columns × rows** from the attributes, before any partner override.

| Key | L3 resource path [verified] | What to distinguish |
| --- | --- | --- |
| P3.grid | `g.xml`: IDs 1, 2, 3, 4, 5, 6 give 4×4, 4×5, 5×4, 5×5, 4×6, 5×6 respectively | The preference fallback is 4×5, not the 4×2 preset footprint |
| P3.layout | IDs 1/2/3/5 select `j`, 4/6 select `k`. Both include `n` then `h` | Same preset order despite different grid sizes |
| P3.alternate | `m.xml` references `j`, `k` and `l`; `l` includes `o` then `h`. The separate 3×3 resource `i` does not include `h` | No `i` selection in either profile XML. Do not infer a 3×3 default from an allocator test |

[verified] To reproduce the join, index `ba$s` data block `:array_32` with the `InvariantDeviceProfile` field constants, then resolve the IDs through `public.xml`: layout `fa`, grid ID `i8`, name `pd`, columns `pm`, folder columns/rows `pn`/`po`, dock slots `pp`, rows `pq`. Partner settings can override both workspace dimensions when positive. Separately, with the empty-database flag set, the provider tries restricted-profile configuration, auto-install and partner layouts before the built-in parser. A nonpositive external load result can fall back to the built-in layout. Record the actual grid and layout on each image.

## Seeding and final placement

[verified] These L3 paths are conditional. Use the [F keys](classic-reference.md#journeys-beyond-activity-names) for exact component, label and source position, not a second package list. The checks below apply to the [workspace record](../../app/README.md#workspace-runtime-record) on normal and narrow displays.

| Key | L3 static path [verified] | Compare on matched images |
| --- | --- | --- |
| P3.dock.phone | `n` ranks 0–4: dial, messaging, All Apps, browser, camera | Missing handler versus missing icon; check each rank after rotation and reload |
| P3.dock.tablet | `o` ranks 0–6: messaging, email, browser, All Apps, music, gallery, camera | Check only if this layout is selected. All Apps is a view at half the slot count rounded down, not an XML favorite |
| P3.dock.resolve | A resolve group stops on the first nonnegative insert result. If the resolved activity is absent from the query list, the parser looks for one system activity, then needs a package launch intent | Record the selected label and icon, ambiguous handlers and gaps. Do not invoke sample URIs |
| P3.seed | Each F entry uses its exact component. A lookup miss retries the canonical package with the same class. Successful children advance rank | Missing class with another launcher activity in the same package is not an exact match |
| P3.collapse | With fewer than two children the parser removes the provisional folder. A lone child takes its container, screen and coordinates. The outer group returns 1 even with no matches | Separate zero matches, singleton and populated folder from empty-page survival |
| P3.compact | With the flag still set, `alB()` scans mapped pages row first. A hole can take a later 1×1 item on that page. Moved rows go to the model writer | Check whether a late singleton moves into an earlier gap. Repeat after manually making a gap and cold-opening |
| P3.system | After compaction, the loader tries a folder titled `系统应用` (“System apps”, `r9`, `0x7f120295`) before requesting flag removal | Record separately from F, including when no F entries resolve. Check placement, contents, duplication and persistence |

[verified] P3.system checks for nonnegative page and coordinates, gets the current-user activity list through the compatibility layer and skips component names already present in the model. It tests package flags against mask `0x1` and requests folder and child writes for a nonempty result. [unverified] The returned coordinates are not proof of a vacancy. Check the no-mapped-page and full-page cases separately, and whether a single system child remains in a folder after binding. Do not assume the XML singleton rule applies to this later write.

[verified] At the pinned revision the independent 16-package preset had no literal package overlap with F. The [current implementation](../../app/README.md#workspace-and-drawer) instead uses the normalized F component identities, Chinese category names and P3 dock roles. The identifiers are matching keys only, including the apparent multiplication sign in the F tools package. No historical resource or resource ID is linked.

**PROVISIONAL.** The candidate selects dock order by slot count, not the historical layout parser. Queries do not launch the sample URIs. Missing, invisible or ambiguous targets may leave holes. Current launcher visibility and exact activity validation can differ from the historical lookup. See the [first-use transaction](#first-use-transaction) for the system group and its exceptional destinations. Compare final positions after initial packing and after manual edits. Larger and short workspace sizes, English title translations, device scaling, folder edits and page transitions still require paired review. Correct each rule when L1 evidence arrives.

### Resolve first-use dock roles with the original default-handler filter

[Verified, L3 static] [DefaultLayoutParser's meta-favorite parser](../../archived/decoded/smali/com/android/launcher3/j%24a.smali#L247-L267)
passes `0x10000` (`MATCH_DEFAULT_ONLY`) to both resolve and query. Its [group parser](../../archived/decoded/smali/com/android/launcher3/j%24e.smali)
stops after the first successful child. [Phone n.xml](../../archived/decoded/res/xml/n.xml) uses
`tel:123` after DIAL; both that file and [tablet o.xml](../../archived/decoded/res/xml/o.xml)
use `http://www.example.com/` after the browser category. These are lookup inputs,
not shortcuts to the sample number or website.

[Provisional candidate] The native first-use store uses the same PackageManager
filter for both calls before its existing unique-system or resolved-handler rule.
The two sample URIs restore an intent filter match when the primary probe cannot
yield a launchable package. Only the existing same-profile, visible LauncherApps
component may become a dock pin. There is no URI dispatch, additional package
visibility, rank change, or modification to a populated desktop.

[Verified, host] The [first-use dock probe](../../tests/ci/test_first_use_dock_resolution.py)
executes the maintained `HomeDefaults.load` and `StarterLayout` using disposable
PackageManager and LauncherApps doubles. It distinguishes a non-DEFAULT system
camera handler from the real default, exercises the source-specific Dial and
browser fallbacks, and keeps ties, locked profiles and the drawer rank separate.
Installed PackageManager, cold SQLite binding and paired official 2.7.6 **NOT_RUN**
for this probe.

### Preserve separate explicit placement of one launchable component

[Verified, L3 static] In n/o, each resolve group has its own dock rank. The
[meta-favorite parser](../../archived/decoded/smali/com/android/launcher3/j%24a.smali)
calls the shared [favorite writer](../../archived/decoded/smali/com/android/launcher3/f.smali#L955-L1050)
after resolving a package launch intent; that writer allocates a new row ID for
each insertion. An exact F component in the
[custom folder-app parser](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/a%24a.smali)
also reaches this writer. The
[provider](../../archived/decoded/smali/com/android/launcher3/LauncherProvider.smali#L157-L190)
requires an item ID and inserts the values without a component-wide precheck.
Only the later [residual system-app pass](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/f.smali#L116-L195)
collects model component identities to exclude already represented apps.

[Provisional] A multifunction app may match two distinct dock roles, or a dock
role and an exact F member. The seed now retains each explicit XML placement,
including the original F folder's children and rank. Only residual system
selection suppresses a component already selected. This is first-use only;
manual drawer pin admission and unrelated existing layouts are unchanged.
All explicit custom profiles select j/k (both n), while the display fallback
m.xml selects j/k with five ranks or l with seven; the rank count does not
distinguish those actual layouts. Unknown external/partner layout selection
and original device observations remain unresolved.

[Verified, host] The [resolver probe](../../tests/ci/test_first_use_dock_resolution.py)
exercises the actual HomeDefaults and StarterLayout for both phone and tablet,
with two distinct role intents resolving to one visible launchable component
that is also a member of a two-entry F folder. Previously one dock rank and
one folder child disappeared. Both controls now preserve two dock rows, both
folder children, and exactly the residual component. The
[file SQLite store probe](../../tests/ci/test_first_use_desktop_store.py)
reproduced four instead of seven rows; it now persists seven distinct rows
and preserves an intervening manual folder move after cold reopen and a stale
first-use flag. These are synthetic catalog controls, not installed product
or paired L1 runtime evidence. Android launcher binding, actual app launch,
visual layout and paired 2.7.6 remain **NOT_RUN**.

## First-use transaction

[verified, L3 static] In `Lcom/mimikko/mimikkoui/launcher3/customization/model/f;`, indexed [Java](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/model/f.java) has a throw stub for `rD()V`. [Smali](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/f.smali) lines 4455–4504 branch around **all three** calls when the empty-DB flag is false. When true:

1. `alB()Landroid/util/Pair;` maps screen IDs to occupied spans, skips unmapped screens and scans in screen order. At a hole, `a(Z[I[I[[Lcom/android/launcher3/aa;II)Z` searches forward; `x(Lcom/android/launcher3/aa;)Z` accepts only 1×1. Move that item into the hole, never across pages. Submit changed rows to `Lcom/android/launcher3/model/j;->o(Ljava/util/ArrayList;)V`. The pair retains the last mapped screen and its first unfilled hole. With no mapped screen or a full final screen, the initialized zero coordinates are **not** proof of free space.
2. `a(Landroid/util/Pair;)V` skips negative destinations and empty results. Otherwise write the system folder even for one child, then its children. This is not P3.collapse. [Folder binding](../../archived/decoded/smali/com/android/launcher3/folder/Folder.smali) lines 2614–2766 posts [Folder$13.run](../../archived/decoded/smali/com/android/launcher3/folder/Folder$13.smali); a count ≤1 calls `qj()V`. [Folder$5](../../archived/decoded/smali/com/android/launcher3/folder/Folder$5.smali) rechecks before replacement. The pinned Launcher3 `Folder.bind` already posts this check; keep its existing placement batch.
3. Request `clear_empty_db_flag` even if the system set was empty. [LauncherProvider](../../archived/decoded/smali/com/android/launcher3/LauncherProvider.smali) removes `EMPTY_DATABASE_CREATED` (lines 858–909, 1471–1481, 1731–1744).

### First-use profile on a short viewport

[Verified, static] The archived [K41 reader](../../archived/decoded/smali/com/android/launcher3/y.smali#L251-L330) selects ID 2 for an absent or nonpositive value, before the separate unmatched-positive-ID display lookup. ID 2 in [g.xml](../../archived/decoded/res/xml/g.xml) is 4 columns by 5 rows with five dock ranks and the `j` layout (`n` then `h`). The [official static comparison](classic-reference.md#first-run-resource-comparison) records matching L1 g/h resources; the archived executable branch is L3 evidence, not an observed L1 install. The small `i.xml` resource is not the ID 2 seed and does not establish a shipped 3×3 default.

[Verified, isolated candidate] At the exact [pinned Launcher3 profiles](https://android.googlesource.com/platform/packages/apps/Launcher3/+/51722a312d590cd591ae53a87dcf13c113e8407d/res/xml/device_profiles.xml), the 255×300dp profile has 3 columns, 2 rows and 3 dock ranks. Previously, the candidate's fresh startup supplied no stored profile; only stock 4×4/5-rank shapes took the provisional phone override. At the short shape, current `WorkspaceStore` therefore had six slots for eight matching h.xml category roots, overflowed two to a second ordinary page and did not run the five-rank dock resolver. That is a mismatch in initial profile selection, not evidence to change the forward page-local compactor.

[Provisional candidate] The normal Home AppState selects ID 2 only for an unselected store with Launcher3's native empty-database flag, a SQLite marker emitted only by the normal helper's first native creation when the database file was absent and no restore was pending, neither layout table containing rows, and no detected Launcher3 partner profile. The existing native provider opens the database before AppState builds the invariant profile; the existing starter transaction commits the ID with the screen, exact profile-tagged favorites and residual System apps rows, including a valid zero-match bootstrap. The same transaction consumes the marker before the provider clears its flag. Rollback keeps the marker and the still-empty first-use case retryable. Upgrade/downgrade wipes, explicit empty-database recreation and failed restore fallback set the same native flag but never set the marker. A successful restored database also cannot retain a pending first-creation marker. The separate named helper, an existing version-zero file and a second creation callback cannot donate that marker. A cold process uses the committed ID; an explicit selection wins, and an established unmarked or detected partner profile follows the prior layout behavior. Nothing re-seeds or compacts a manual layout on reload. Direct standalone profile construction stays on its existing stock path. The rule does not depend on optional local art, a fixture, or a vendor service.

[Verified, isolated] The production store and allocator host controls use injected resolved components and disposable file SQLite: the eight roots remain in source cell order, classic dock ranks 0/1/3/4 preserve the drawer's rank 2, residual System apps starts at (0,2), the profile and newly seeded rows commit with consumption of the first-creation marker or roll back together, recovery without provenance retains the narrow stock allocator, and cold reopen preserves a manual gap. The [pinned native callback probe](../../tests/analysis/run-first-creation-provider-probe.py) verifies fresh creation, existing unversioned and specialized helpers, upgrade/downgrade/recreate and both restore outcomes, retry, and preference-versus-transaction order. Run it with the applied, pinned `app/.launcher3/src/com/android/launcher3/LauncherProvider.java` as its argument. The [grid dialog probe](../../tests/analysis/run-desktop-grid-cancel-probe.py) exercises both cancel buttons and a positive control. The unchanged grid migration controls cover occupied spans, existing overflow and retained companion/dock roles. Android and paired L1 **NOT_RUN**: compare a narrow fresh profile and an established or explicitly changed layout with true icon fitting, folder pagination, production handler resolution, role return and restored item coordinates.

**PROVISIONAL candidate.** [WorkspaceStore](../../app/src/main/java/com/android/launcher3/WorkspaceStore.java) requires the flag and empty tables, including a second check in the transaction. It uses raw F positions, runs existing valid-cell and overflow repair, then compacts only populated ordinary pages. It writes moves and the residual folder in the same transaction. The provider clears the flag after success; the persisted companion screen prevents replay on a stale flag. This uses a single pre-lock activity snapshot, candidate child ranks and coordinates, not a second live query against the bound model. Full or absent final page: allocate a new ordinary page rather than risk an occupied cell or the reserved companion. Compare these adaptations, pre-bind rows and post-bind singleton replacement separately on matched images. An unavailable owner or inventory defers bootstrap; a successfully observed empty catalog completes it.

### Loader retry

A first load with a locked, quiet or mismatched current user, missing user services, or a failed activity-list request cannot establish that the dock and original folders have no matches. Previously, the provider could persist the fallback screen and clear first creation, so even a cold reopen after access returned could not seed them. The store now leaves both first-use markers untouched in this case; the loader can still bind an in-memory Home. On the next load with a readable inventory and still-empty storage the original seed transaction runs. Owner identity, unlock and quiet-mode eligibility are rechecked after enumeration and again after resolution, before publishing the catalog; this is not an atomic Android inventory lease. A real zero-match result commits as before. An ordinary page created while waiting prevents first-use reseeding over that layout; subsequent ordinary loader pruning rules still apply. This is a candidate recovery rule, not evidence about the original's behavior when locked.

The [dock resolver](../../tests/ci/test_first_use_dock_resolution.py), [file SQLite store](../../tests/ci/test_first_use_desktop_store.py) and [applied native provider callback](../../tests/analysis/run-first-creation-provider-probe.py) cover refusal, readable-empty, cold retry and an intervening ordinary page numbered 1000. Installed Android lifecycle and paired official behavior remain **NOT_RUN**.

[verified, isolated] On [7642882](https://github.com/Mustayot/Mimikko/commit/764288276278c0a94df8efaf2d243b7342673c48), a failed seed left both tables empty, but the loader then persisted the fallback companion screen. On reopen that row correctly prevented a second seed, leaving an empty desktop. The [repair](https://github.com/Mustayot/Mimikko/commit/e81c368b8d550aa5c872bdd099855d63ec4afdbe) passes the provider result to the loader. After failed or unconfirmed preparation, [screen reconciliation](../../app/src/main/java/org/mimikko/launcher/companion/HomePages.java) supplies the page in memory without pruning or writing screen order. A successful zero-match seed still commits screen 0. Existing rows, including any edits before retry, still prevent reseeding. Previously persisted empty desktops cannot safely be distinguished from intentional ones and are not reset.

- [Page tests](../../app/src/test/java/org/mimikko/launcher/companion/HomePagesTest.java) cover binding versus writing. A separate Linux/JDK 21 host probe ran the provider case, preparation, loader screen blocks and model order writer against file SQLite with API doubles, synchronous execution and synthetic rows, not full Android binding.
- On a fresh 4×5 grid, resolve one preset and two residual system apps. Abort insertion of the second system child. The model held screen 0 on both revisions. Persisted screens: one before, zero after. Remove the fault and reopen: zero favorites before, four after (preset, folder, two children). Another reopen retained four distinct rows. Also checked zero matches, non-first-use repair, a stale flag after a move and an edit between failure and retry.
- [unverified] Repeat on an isolated offline Android target through Home, including role return and cold restart. Observe actual preferences, provider calls and bound pages separately. This is a candidate recovery rule, not L1 or L3 failure-path evidence.

## Folder editing

| Key | L3 static path [verified] | Compare before and after cold reopen |
| --- | --- | --- |
| P3.folder.page | Custom profiles declare 4×4 folder dimensions, but `FolderPagedView` sets 3×3 and paginates at nine | Inspect the ninth and tenth items, page indicator and order across a page boundary |
| P3.rename | Select-all on focus. Editor action 6, focus loss and pre-IME Back key-up can reach the same title write | Check text, hint and focus after each exit. Do not presume Back discards the edit |
| P3.reorder | A changed target can schedule a 250 ms alarm. The accessibility announcement uses target rank plus one. A translation branch requests 230 ms | Compare short hover, sustained hover, moving again, cancel and drop. Neither constant is a measured delay |
| P3.dissolve | Removal to one or fewer can close or schedule replacement. The callback rechecks the count and can return a lone child to the folder position and request focus | Check drag-out versus cancellation, final icon location, focus and duplicate pins |

[verified] The candidate patch rejects already-pinned drawer copies by user and component and wraps folder moves, drops and dissolution callbacks in placement batches. [unverified] This does not establish visual timing, naming behavior or crash-atomicity of a whole drag. Use the [paired procedure](../development/build-and-test.md#isolated-reference-passes) and [Home return checks](core-screen-parity.md#home-and-app-return). Use only disposable, permitted inputs; leave unavailable matches blocked rather than installing third-party packages or collecting an app inventory.

### Dissolve a folder after moving an app out (P3.dissolve)

[Verified, L3 static] [Folder.qj](../../reference/source/com/android/launcher3/folder/Folder.java#L1019-L1053)
runs its final callback after the preview, checks the live folder contents again, and if only
one child remains moves that child to the same desktop or dock coordinates before replacing
the folder icon. It requests focus on the remaining icon. If zero remain, it removes only
the empty folder. Completion, removing an entry, and end-of-close can all arrive at this
decision. The already preserved move/cancel and native gesture paths keep those entry points.

[Provisional] The ordinary Folder now lets only one pending preview finish the work for
the still-bound folder icon. Another close/drop callback cannot queue the same removal,
and a late preview or posted cold-bind cleanup cannot act on a rebound, detached or
foreign slot. If an app returns before the preview finishes, the existing folder remains
usable. The native placement writer still groups moving the original remaining shortcut
and removing its former folder. The native bind places the shortcut at the former
home cell or dock rank and focuses it, rather than repinning or launching the app.
There is no new delete route, package uninstall, or change to folder gesture policy.

[Verified, host] The [dissolution probe](../../tests/analysis/run-folder-dissolution-probe.py)
strictly applies the pinned patch and drives the actual delayed method and posted owner
logic with synthetic native slot/writer/animation doubles. The preceding patch scheduled
two callbacks for overlapping terminal triggers. This one schedules one, with positive
ordinary Home and dock placements, one native writer transaction per removal, retained
same-slot focus, zero writes on stale bind/window/foreign callbacks, and an empty initial
bind without a replacement. It does not start Android's drag controller or write an
actual workspace DB. Installed gestures, cancel/re-entry, storage after a real cold
start and paired 2.7.6 remain **NOT_RUN**. Repeat with a two-app folder on a normal
page and in the dock: cancel the drag first, then move one app out, reopen Home after
a process restart and compare both resulting icons, exact rank and focus.

### Rename the open folder (P3.rename)

[Verified, L3 static] The [original Folder](../../reference/source/com/android/launcher3/folder/Folder.java#L350-L378)
and [ExtendedEditText](../../reference/source/com/android/launcher3/ExtendedEditText.java#L48-L95)
use the native select-all name field. IME Done, the first Back while editing,
and focus loss commit the exact entered title to the same folder. An active
edit is also [finished on close](../../reference/source/com/android/launcher3/folder/Folder.java#L620-L635).
The first Back ends editing, not the open folder. Empty and space-containing
strings are not normalized in this donor path.

[Provisional] The maintained Folder starts ownership synchronously for the
focused editor in the attached open folder. It drops ownership before the
existing writer/announcement and before focus callbacks can re-enter. The
original close still commits; a detached view or replacement bind instead
retires its transient draft without writing to either folder. This is a
lifecycle correction in the existing title owner, not a new persistence
scheme. Shortcut order, item placement, workspace gestures and keyboard
implementation are unchanged.

[Verified, host] The [native name probe](../../tests/analysis/run-folder-name-owner-probe.py)
executes the applied pinned callbacks on synthetic focus and writer doubles.
The predecessor's normal Done path issued two writes and two announcements.
The candidate performs one per completed name edit with the same saved
folder identity. It also covers Back, ordinary focus loss, exact Unicode,
space and empty input, a close before posted work, model rebind, and detach.
Installed Android IME/Back, process-cold persistence, TalkBack and paired
2.7.6 remain **NOT_RUN**. Verify on a disposable folder of at least two apps:
Done, first Back, outside close, reopen by icon, and process-cold reopen
must show the expected saved label on the same folder and its closed icon.

### Accessible Move to Home from an open folder

[Verified, L3 static] The [native donor action](../../reference/source/com/android/launcher3/accessibility/LauncherAccessibilityDelegate.java#L162-L178)
moves the selected folder shortcut to a desktop slot and binds that row
on return. [The donor allocator](../../reference/source/com/android/launcher3/accessibility/LauncherAccessibilityDelegate.java#L331-L349)
tries the current workspace before visiting other pages. The previous
maintained action skipped the bound companion desktop and reported the
request unhandled even after queuing a move.

[Provisional] A valid ordinary **Move to Home** consumes one action for the
same saved child of the currently open folder. The bound companion
desktop can now be the first destination when a real cell is vacant.
When it cannot receive the item, keep the existing ordinary page
fallback. Confirm the destination before removing the item; the native
placement writer moves the existing record rather than copying it.
The deferred visible binding must still belong to that exact screen
and cell. Unowned, no-space and detached actions leave the original
folder/item untouched. Other allocator callers, folder drag, drawer
batch placement, widgets and Overview removal are unchanged.

[Verified, host] The [native action probe](../../tests/analysis/run-accessible-folder-move-probe.py)
ran the actual predecessor and candidate on synthetic folder and layout
owners. It checked native action consumption, screen 0 placement and
existing ordinary fallback, exact saved row and single placement edit,
post-layout bind/announcement, and retired, unavailable-target and
owner-loss cases. Android TalkBack dispatch, device persistence and
paired official 2.7.6 remain **NOT_RUN**.

### Keep the current workspace when a package changes (P3.package)

The archived [Launcher callback](../../archived/decoded/smali/com/android/launcher3/Launcher.smali)
`a(Lcom/android/launcher3/util/k;)V` waits for resume, forwards the package/component matcher to
[Workspace](../../archived/decoded/smali/com/android/launcher3/Workspace.smali)
`b(Lcom/android/launcher3/util/k;)V`, then notifies the drag controller. Workspace removes
matching views and folder children; it does not prune unrelated empty desktops. The maintained
package callback now follows that boundary while retaining the existing widget binding check.
Explicit desktop removal, drag completion and cold-loader pruning remain separate.

The [native callback probe](../../tests/analysis/run-workspace-package-removal-probe.py)
runs against a strictly materialized Launcher3 source root. Its covered/resumed, nonmatching
profile and folder-child controls use synthetic view, matcher and service peers; they do not
represent an installed package broadcast or a real database. Installed Android, cold reopen
and paired official 2.7.6 observations are **NOT_RUN**.

### Remove an item without leaving its desktop (P3.remove-item)

[Verified, L3 static] [Accessibility Remove](../../reference/source/com/android/launcher3/accessibility/LauncherAccessibilityDelegate.java#L124-L128)
calls the [native DeleteDropTarget helper](../../archived/decoded/smali/com/android/launcher3/DeleteDropTarget.smali).
That helper removes the supplied shortcut, folder or widget through the
[Launcher item owner](../../reference/source/com/android/launcher3/Launcher.java#L1593-L1623)
and announces the removal. It does not immediately prune workspace pages.
The pinned Launcher3 helper made an additional bulk prune call on that
same direct action. This is a source difference, not a paired official
2.7.6 observation.

[Provisional] Direct accessible Remove now deletes the same item and
announces once without pruning the visible desktop. A settled ordinary
page remains in place when it becomes empty. Accepted drag drops keep
their existing workspace cleanup and announcement order. Subsequent
workspace-owned empty-page cleanup, widget host reconciliation, folder
policy and explicit Overview page removal are unchanged.

[Verified, host] [The native item removal probe](../../tests/analysis/run-native-item-remove-probe.py)
applies the candidate to the pinned Launcher3 source and runs its actual
accessibility branch, item removal, and page-pruning bodies. The old path
removed the last item and the visible non-default page; the candidate
removes only the item and leaves that page available. Controls cover a
hosted widget, a folder child, later native pruning, an accepted drop and
a drawer-source Cancel. Android, TalkBack and paired 2.7.6 are **NOT_RUN**.
Retest in an isolated profile with an ordinary non-default page and one
eligible synthetic shortcut: use direct Remove, verify one announcement
and the same current page, and compare pointer drop and later independent
pruning separately.

### Closed folder preview (P3.folder)

[Verified, L3 static] [FolderIcon.init](../../reference/source/com/android/launcher3/folder/FolderIcon.java#L143-L150) directly creates [the grid rule](../../archived/decoded/smali/com/android/launcher3/folder/e.smali), not the upstream clipped four-icon rule. [The preview verifier](../../reference/source/com/android/launcher3/folder/c.java) admits the first nine bound ranks of each page. The rule uses fixed physical row-major 3×3 positions independent of item count; the Smali stores the RTL flag but does not use it to reverse columns. The profile and resource join supply [a full icon-size preview](../../reference/source/com/android/launcher3/k.java#L235-L238), `i0` 5 dp inset, `hz` 1 dp item gap, and [the default rounded background](../../reference/source/com/android/launcher3/folder/f.java#L66-L70) with `hy` 13 dp corner. Index 9 is an off-preview drop landing point, not a tenth tile. The intercepted enter and exit indices both resolve to 0. Pinned Launcher3 previously used a maximum of four with a quadrant filter for larger folders.

[PROVISIONAL candidate] The actual FolderIcon, preview verifier, draw layer and existing open/close/drag consumers share the recovered rule in the maintained launcher. The rounded fill and hardware/software crop use the same bounds, without the old circular shadow/stroke. Badges, the explicit legacy stack branch, the normal shrink/return animations and the opened folder's paging, persistence and input ownership remain on their existing paths. The preview uses its actual page rather than pulling items across page boundaries. The same Classic path uses the fixed nine-slot open page below; the explicit native legacy path can still expose fewer.

The [original background painter](../../reference/source/com/android/launcher3/folder/f.java#L103-L131) initializes white, with [qF and qM](../../reference/source/com/android/launcher3/folder/f.java#L188-L194) using the same alpha (`min(225, int(77 × multiplier))`). The closed Classic paint and the existing drag-multiplier path use that rule, not the launcher theme's primary color and 160 base alpha. The native folder animator starts/ends with the source-backed Classic colors, sharing the open-surface color with its XML. The explicit legacy stack still uses the native theme tint, 160 base alpha and stock animator endpoints. K7's alternate circle reader is present in L3, but a reachable original Settings writer was not found in the checked archive. No selector or legacy preference import is added. Intermediate animation geometry, alpha timing and installed pixels are not claimed. The same native preview now follows [the saved K45 icon size](desktop-dock-sizing.md#closed-home-and-dock-folders), as do the caption spacing and the full-icon creation/dissolution endpoint; this does not change rank or title font.

[Verified, isolated] [Run the scope probe](../../tests/analysis/run-closed-folder-preview-probe.py) with the unmodified pinned Launcher3 source root. The actual patched preview selector, shape, drag endpoint, return callback and child-click forwarder run with synthetic page/canvas/animation doubles. Checks cover empty, 1/4/9/10, reorder and native short pages, resize, RTL, ninth versus tenth drop, reveal, later-page close returning to page one, theme rebind, Classic fill/alpha at rest, during drag and at its cap, and both animation endpoints on the Classic and explicit legacy paths. The focused dimension resource compile uses AAPT2. [Unverified] On Android, use disposable permitted apps: put 1, 4, 9 and 10 entries in a folder, reorder the first/ninth/tenth, cancel one drag and commit another, close from page two, launch a child and return, resize or rotate, change theme, then cold reopen. Check slot/corner readability, unchanged ranks and labels, transient preview ownership, keyboard/accessibility and hardware/official pixels. **Installed Android and paired 2.7.6 NOT_RUN.**

### Open folder presentation (P3.folder)

[verified, L3 static] [Folder](../../reference/source/com/android/launcher3/folder/Folder.java) inflates `user_folder`, joined through [the original resource table](../../archived/decoded/res/values/public.xml) to [ln](../../archived/decoded/res/layout/ln.xml). The background [as](../../archived/decoded/res/drawable/as.xml) is 13 dp rounded with `f7` (#33ffffff), rather than stock opaque 2 dp. The content is padded 12 dp horizontally and 16 dp at the top; the footer has a 14 sp condensed white name and hint with 4 dp top and 12 dp bottom padding. The separate [ek](../../archived/decoded/res/layout/ek.xml) row specifies white app titles without extra font padding. In [PageIndicatorDots](../../reference/source/com/android/launcher3/pageindicators/PageIndicatorDots.java), `white` is #ffffffff and `contentBackgroundCustom` joins to `d_` (#34ffffff). These are marker colors, not a different paging algorithm.

[provisional] [ClassicFolderAppearance](../../app/src/main/java/com/android/launcher3/folder/ClassicFolderAppearance.java) applies the original geometry, [surface](../../app/src/main/res/drawable/classic_open_folder_background.xml), title, bound app labels and folder-only marker palette after the [real Folder](../../app/launcher3.patch) inflates either of its existing layouts. Icon normalization still selects the same default layout. Both animation implementations keep their existing movement and timing. The native rounded-reveal path uses the [Classic contours described below](#contour-continuity-on-open-and-close). The native gradient path uses L3’s `f7` open-surface color and the closed-preview alpha at the small endpoint; the [original animator](../../reference/source/com/android/launcher3/folder/b.java#L63-L75) references the same `folder_background_color` and samples qM. The intermediate interpolation is still the maintained one, not a paired result. On completion or cancellation without an active successor, the parent animator restores the stable folder-only color, corner and label endpoints on the same drawable instance. An older animation's listener cannot repaint a newer one. It preserves the normal Launcher3 content/view IDs, system selection highlight, existing name field and IME, 3×3 cap, color and paging behavior outside the folder, and model/placement transactions. Workspace and closed-folder appearance, widget touch ownership and the rename persistence implementation are unchanged. No independent folder database or recreated overlay.

[unverified] Compare a short and a 10-item folder on matched Android profiles, including swipe and indicator progression, labels over bright and dark wallpapers, blank title, rename via Done and focus loss, return and cold reopen. L1 pairing, exact intermediate open/close frames and the complete isolated Android Launcher route are NOT_RUN. Intermediate opacity and label timing are not claimed to reproduce the original.


#### Contour continuity on open and close

[Verified, L3 static] The live [Folder open](../../archived/decoded/smali/com/android/launcher3/folder/Folder.smali#L2835-L2932)
and [close](../../archived/decoded/smali/com/android/launcher3/folder/Folder.smali#L567-L635)
both use the same [native material animator](../../archived/decoded/smali/com/android/launcher3/folder/b.smali#L1084-L1132).
It projects the scaled closed corner into the folder's initial coordinate scale and
reveals to the panel's 13 dp corner; closing plays the same outline in reverse.
Its current-page caption reset comes from white, not the launcher-wide secondary text alpha.

[Provisional] The same in-place Folder animation now starts the outline from the
actual rounded preview corner, including the preview's measured small-frame clamp
and live background scale, and ends at the already-bound panel drawable's radius.
Previously it used a circular start and a 2 dp end clip on top of those two
rounded surfaces. Its caption animator also uses the source white reset. The
explicit legacy stack keeps the circle, 2 dp end and theme caption alpha.
No change to motion interpolators or timing, launch/accessibility, model ranks,
drag/drop, the Home draw mask, or the window and focus lifecycle.

[Verified, host] The [native source probe](../../tests/analysis/run-closed-folder-preview-probe.py)
runs the real radius calculations, native outline progress and caption reset
with synthetic bounds and animation values. The prior source failed the first
narrow-shape sample; the corrected source passes 361 controls per path for
opening and closing, several measured frames, background and panel scales
and inherited legacy behavior. This is not a compositor sample. The existing
[candidate desktop replay](../../tests/device/README.md) covers opening and
closing through rename and repeat child launch, but does not sample moving
pixels. This replay, installed rapid Back/reopen, matched Android frames and
paired official 2.7.6 remain **NOT_RUN**.

### Fixed open-folder pages (P3.folder.page)

[Verified, L3 static] The [FolderPagedView constructor](../../archived/decoded/smali/com/android/launcher3/folder/FolderPagedView.smali#L107-L124) fixes both maximum dimensions to 3 and multiplies them for its nine-place page. [setupContentDimensions](../../archived/decoded/smali/com/android/launcher3/folder/FolderPagedView.smali#L2426-L2486) calls the inherited calculator but assigns the maximum columns and rows to the actual cell layout, not the calculated outputs. The pinned current FolderPagedView took its maxima from the device profile and used the adaptive calculation. It therefore laid out four children as 2×2 on ordinary profiles, and could place the seventh on a second page on a short stock profile with only two folder rows.

[Provisional] Native FolderPagedView now keeps a fixed 3×3 page on the same active path as the [Classic closed preview](#closed-folder-preview-p3folder). Items keep their authoritative rank and identity: page `rank / 9`, column `rank % 3`, row `(rank % 9) / 3`. The existing layout may recompute a child's in-memory view coordinates from its rank when binding an older folder, but binding still takes the non-writing path. Explicit rearrangement, drop/return handling and rank writes use the existing native owners; there is no migration or change to Home's workspace grid, dock, profile selection, or folder name handling. The explicit legacy stack still uses the native adaptive profile sizes.

[Verified, isolated] [Run the native page probe](../../tests/analysis/run-fixed-folder-page-probe.py) with the unmodified pinned Launcher3 source root. The stock method was red on fixed geometry. The applied methods exercise 0/1/4/8/9/10 rows, narrow three-column/two-row profile input, RTL hit-to-rank and a partially filled page, a temporary tenth-slot reservation and cancel cleanup, cross-page rank reorder and simulated bind/reopen without writes. The probe calls the real page reservation and placement methods with synthetic container/view/writer doubles; it does not run the platform drag controller, Android Activity, or disk persistence. Android and paired official 2.7.6 **NOT_RUN**. Compare a sparse folder and the ninth/tenth transition on a matched short display, including IME/rename, accessibility, canceled drag, child launch and cold reopen; verify three rows fit without clipping.

### First open of a multi-page folder (P3.folder.page)

[Verified, L3 static] [Folder.animateOpen](../../reference/source/com/android/launcher3/folder/Folder.java#L570-L592)
centers the title when a second page first exists, with opposite sign in RTL, and prepares
the dots. Completing the open returns the title over 633 ms while the dots enter in sequence.
The original stores the one-time option on native open completion unless this is a drag;
that path uses its existing later drop receipt. This is distinct from the spacing, shape,
and opacity of the folder itself.

[Provisional] The same native Classic footer owns that intro for one opening of the
current, attached, visible folder. Canceling before completion, closing, detaching, or
rebinding no longer consumes another folder's option or suppresses a future first visible
intro. Once native opening completes, the existing flag and timing still apply; retiring
that footer cancels only its title and entry-dot animations. Normal page indicator motion,
native drag/drop writes, ranks and the ordinary legacy intro are unchanged. Retired dot
callbacks cannot paint into or clear a successor's count and radius samples.

[Verified, host] The [folder footer probe](../../tests/analysis/run-folder-footer-owner-probe.py)
drives the exact native footer and dot callbacks. The predecessor spent one intro on Cancel,
wrote the rebound folder, and painted into a new dot animation. Scoped controls cover all
three, an attached successor, a covered/unattached owner, normal and RTL entry, and the
existing drag/single-page/legacy choices. The existing device fixture creates only a
two-app folder. Installed multi-page Android behavior and paired official 2.7.6 are
**NOT_RUN**; use at least ten isolated fixture apps and compare Back during open, quick
reopen, successful first entry, the next open, and page scrubbing during/after the reveal.

### Centered open folder and Home underlay (P3.folder.scene)

[Verified, L3 static] [Folder.qh](../../archived/decoded/smali/com/android/launcher3/folder/Folder.smali#L1585-L1757) centers the measured folder using the full device-profile width and height while retaining the source icon center as the animation origin. [Opening](../../archived/decoded/smali/com/android/launcher3/folder/Folder.smali#L3059-L3088) enters the dedicated `NORMAL_REALLY_HIDDEN` workspace state. Its [transition classification](../../reference/source/com/android/launcher3/be.java#L29-L46) and [rendering branch](../../reference/source/com/android/launcher3/bi.java#L125-L228) hide ordinary shortcut/widget contents, and [the existing workspace alpha fan-out](../../reference/source/com/android/launcher3/Workspace.java#L1175-L1189) also covers the dock and workspace page indicator. [Close](../../reference/source/com/android/launcher3/folder/Folder.java#L611-L695) restores the ordinary workspace unless spring-loaded drag owns the transition. The [pinned upstream Folder](https://android.googlesource.com/platform/packages/apps/Launcher3/+/51722a312d590cd591ae53a87dcf13c113e8407d/src/com/android/launcher3/folder/Folder.java) instead anchors near the icon and leaves ordinary Home contents visible. Its similarly named normal-hidden state belongs to the drawer, not the folder.

[Provisional candidate] The native Classic folder centers with the profile while retaining the original target for the stock open/close animator. The same ordinary folder temporarily masks drawing of the mapped ordinary shortcut/widget containers, dock and workspace marker during native opening, then holds them fully masked once opening settles. At the opening midpoint, the source-derived remaining page alpha is (27/34)^6 and the dock and workspace marker retain half their alpha. The mask owns its own draw transformation, not the targets' alpha, visibility, listeners or input. Existing view animations win; release removes only its own mask. On an ordinary animated close, the exact already-masked Home content returns alongside the native close. [Folder.aI](../../reference/source/com/android/launcher3/folder/Folder.java#L641-L669) starts a separate NORMAL transition; [bi](../../reference/source/com/android/launcher3/bi.java#L64-L89) uses the 300 ms overlay integer (legacy `y`), and the native material Folder animation uses its own 200 ms integer (legacy `s`). At the return midpoint the grid has revealed `1 − (27/34)^6` of its native alpha; dock and marker are halfway back on the default accelerate/decelerate curve. An interrupted opening returns from the already-drawn fractions. The reveal survives the exact natural Folder detach, but not a replacement folder, unexpected detach, invalid page, rival animation or unavailable Home window. There is no new animation with reduced motion, non-animated close or spring-loaded drag. While open, a competing owner or incompatible workspace/drag state releases the masks; the same still-open folder can reapply on return. Service/edit-only pages, companion underlay, launcher mode and adaptive legacy fallback are not changed. The stock folder still owns rename and focus, child launch, Back/outside, accessibility, drag, native animation flags and placement writes. This does not port the original launcher state enum or its scrim.

**Open-state admission.** [L3 Folder.animateOpen](../../archived/decoded/smali/com/android/launcher3/folder/Folder.smali#L2835-L2854)
returns before any mount, animation or state change except from NONE (−1)
or SMALL (0). The native Launcher icon click checks that the folder is
not open, but the closing animation clears that flag before it completes.
A queued click could therefore re-enter the maintained opening method
and cancel the still-current close. Restore the source gate before
retiring the existing footer and Home underlay or adding the folder to
the drag layer. A closed folder can open normally after the prior close
finishes; an opening, closing or settled folder cannot restart itself.
The same gate is shared by the standard native folder path and the
legacy fallback. Existing spring-loaded drag preparation, close,
dissolution, rename, page order, and saved flags are unchanged. The
scene probe executes the native Launcher icon-click method and actual
Folder admission/mount prefix, existing open/close listener and
animation methods with host view and platform-clock doubles. The
exact parent fails at the queued click during a live close; corrected
Classic and fallback controls preserve that owner, then reopen normally.
The independent footer probe still passes its cancel, rebind, indicator
and ordinary cases. Installed Android input/drawing and paired official
2.7.6 remain NOT_RUN.

[Verified, isolated] [Run the pinned folder scene probe](../../tests/analysis/run-classic-folder-scene-probe.py) with applied pinned `Folder.java` and maintained `ClassicFolderUnderlay.java`; `--baseline` gives the previous near-icon failure, and `--compare-before` compares the untouched native methods. It checks normal and short-window centering, source pivot, legacy bounds, intermediate opening curves, cancellation and replacement during opening, underlay exclusion and ownership, drag/cancel eligibility, window loss/return, rebind, replacement and close/detach with view/animation doubles. The native close probe is red on the previous instant unmask, then checks both midpoint curves, valid detach before the workspace clock ends, canceled and stale clocks, root loss, changed page, competing view/folder ownership, reduced motion and spring-load. **Installed Android and paired 2.7.6 NOT_RUN**: open folders from desktop corners and the dock, rename by Done and Back, close by Back and outside tap, launch a disposable child and return, cancel then commit a drag, and reopen from Home and after process restart. Compare the underlay throughout, focus and TalkBack routing, hardware rendering and labels with bright/dark wallpaper and a narrow viewport.

## Dock travel into Services (P3.dock, P2.bind)

[Verified, L3 static] [MimikkoHotSeat](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/hotseat/MimikkoHotSeat.java) installs its [presenter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/hotseat/b.java#L19-L61). On workspace scroll, the [held-area monitor](../../reference/source/def/CellLayoutHoldAreaMonitor.java#L65-L131) reports 0 or 1 for one page and combines visible held widths for two or three pages, clamped to the viewport. [CellLayout.hy](../../reference/source/com/android/launcher3/CellLayout.java#L546-L552) selects only full-screen pages whose second flag is false. The [service construction](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java#L390-L401) uses that pairing; [the servant restoration path](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java#L452-L458) passes true. The presenter moves the dock's inner cell layout downward by its height times that fraction, and hides the cell layout only at full coverage. This is distinct from ancestor translation, alpha and page-indicator behavior.

[PROVISIONAL candidate] The real Workspace draw path samples only the attached Services page against the physical viewport and moves the existing hotseat cells. A right-side service enters by the same coverage rule; a narrow/inset service reaches full coverage when fully inside. When leaving Services, the dock becomes visible before the transition completes and restores its prior local pose. Removal, a dock replacement, or an incompatible launcher state releases the pose. No item positions, touch dispatch, outer alpha, indicator, or preference settings change. The companion does not drive this effect. Candidate insets, interrupted gestures and animation timing are not established matches.

[Verified, isolated] Four JVM geometry cases and eleven additional source-extracted Workspace binding checks using View doubles passed. The existing Home and service reachability checks do not verify the dock pose or its accessibility. **Android and paired 2.7.6: NOT_RUN.** On a disposable matched device, start on the companion and swipe partway toward Services; cancel, enter fully, then return. Compare dock position, touch and focus at rest, halfway and settled. Repeat after a cold reopen to Services, app-drawer entry and Back, rotation and RTL. Verify the ordinary page, dock button, gestures and page indicator remain usable.

## Sources

- [Reference pins](classic-reference.md#reference-pins) and [lineage](version-lineage.md) lines 234–238, 284–310. Paths below use `archived/decoded/` with A = `smali/com/android/launcher3/` and L = `smali_classes2/com/mimikko/mimikkoui/launcher3/`.
- A `ba$s.smali` lines 1338–1370, 3035–3042, 4353–4372; `ba$t.smali` lines 20–36; `ba$q.smali` lines 712–728. `res/values/public.xml` lines 320, 428, 693, 702–706, 6263, 7871–7879; `res/values/strings.xml` lines 772–780. Under `res/xml/`: [custom profiles](../../archived/decoded/res/xml/g.xml) lines 3–8, `m.xml` lines 3–9, `i.xml` lines 4–36, `j.xml`, `k.xml` and `l.xml` lines 4–5, `n.xml` lines 4–23, `o.xml` lines 4–27, [presets](../../archived/decoded/res/xml/h.xml) lines 4–140.
- A `y.smali` lines 124–154, 247–330, 402–434, 490, 822–840, 952–954, 1016–1109, 1234–1236, 1393–1402, 1710–1718; `au.smali` lines 126–250; `Hotseat.smali` lines 245–299, 317–380, 443–499. `LauncherProvider.smali` lines 220–278, 290–347, 858–909, 919–1072, 1418–1429, 1470–1481, 1640–1641, 1731–1744, 1829–1843.
- A `f.smali` lines 220–251, 583–610, 634–690, 722–747, 758–898; `j.smali` lines 113–157, 201–237, `f$a.smali` lines 38–66, 210–216, `j$a.smali` lines 33–104, 124–196, 201–356, `j$e.smali` lines 63–124. L `a.smali` lines 180–259, `a$a.smali` lines 47–134, 137–212, `a$b.smali` lines 101–178, 203–213; A `f$c.smali` lines 87–148, 246–379, 392–458.
- L [loader](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/model/f.smali) lines 44–154, 172–264, 267–343, 364–482, 504–638, 642–735, 737–894, 900–957, 1044–1055, 4455–4504. A `model/c.smali` lines 1426–1457, `aa.smali` lines 153–255, 611–631, `compat/r.smali` lines 51–93, `model/j.smali` lines 617–637, 868–890, 914–1022; `smali_classes3/def/bgp.smali` lines 95–136.
- A `folder/FolderPagedView.smali` lines 107–124, 391–486, 889–938, 1062–1121, 2426–2478; `folder/Folder.smali` lines 299–303, 787–814, 2270–2364, 3154–3208, 4169–4261, 4320–4339, 4389–4421, 4477–4498, 4825–4851; `folder/Folder$2.smali` lines 38–63, `folder/Folder$5.smali` lines 42–156, 180–199, `a.smali` lines 74–129, `ExtendedEditText.smali` lines 209–245, 256–284.
- [Original candidate comparison](https://github.com/Mustayot/Mimikko/blob/2df95480695b6d919cf6cb9d9fc5526dce503ffe/app/src/main/java/com/android/launcher3/StarterLayout.java). Current [launcher patch](../../app/launcher3.patch), [first-use resolution](../../app/src/main/java/com/android/launcher3/HomeDefaults.java), [groups and dock](../../app/src/main/java/com/android/launcher3/StarterLayout.java), [workspace transaction](../../app/src/main/java/com/android/launcher3/WorkspaceStore.java) and [allocator](../../app/src/main/java/com/android/launcher3/WorkspaceGrid.java).
