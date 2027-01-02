# Drawer layout and alphabetical rail recovery

[Partial #12](https://github.com/Mustayot/Mimikko/issues/12) and [#14](https://github.com/Mustayot/Mimikko/issues/14). PROVISIONAL **M150 → M162 / K9**, **P4**. See [reference pins](classic-reference.md#reference-pins). L1 defaults UNKNOWN, Android NOT_RUN for L1, L3 and this candidate. Nothing in this slice imports settings, app lists, passwords or images.

## Method recovery

| L3 descriptor and method | Verified static branch | Maintained route |
| --- | --- | --- |
| `Ldef/axf;->abU()V`, `fG(Ljava/lang/String;)V`, `a(Ljava/lang/String;Landroid/content/DialogInterface;I)V` | Build one drawer-grid row with a count; open 3, 4, 5 in that order. A different selection writes and dismisses; selecting the same value or canceling leaves storage unchanged | [DrawerLayoutSettings](../../app/src/main/java/com/android/launcher3/allapps/DrawerLayoutSettings.java) binds the row on a private Drawer layout screen opened from the existing Desktop tools entry. Back returns to settings. Native single-choice dialog replaces unavailable skin classes; use the original count labels without linking legacy IDs |
| `Lcom/mimikko/mimikkoui/feature_launcher_settings/utils/b;->agg()Ljava/lang/String;`, `kI(I)V`; `Lcom/mimikko/mimikkoui/launcher3/customization/allapps/e;->ajt()I`, `setAppIconsPerRow(I)V` | Settings delegates to the registered app-list service. Count read fallback is 4. Write the changed count and request application in the live container | [DrawerColumns](../../app/src/main/java/com/android/launcher3/allapps/DrawerColumns.java) replaces the delegate with one private count; no IPC or legacy preference import. Invalid numeric values fall back to 4 |
| `Lcom/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView;->setColumnsPerRow(I)V`, `onMeasure(II)V`, `setIconsCountPerPage(II)V` | Set regular and predicted columns together, then feed list, adapter and recycler. The two-argument per-page setter does nothing | The patched All Apps view rereads the count on remeasure after returning from settings and updates all three consumers. Keep vertical drawer scrolling, search and the existing Home/hotseat/folders. If a narrow cell cannot fit the icon, shrink only that drawer icon and use its measured size for the drag scale |
| `Lcom/mimikko/mimikkoui/launcher3/customization/allapps/c;->ajk()Ljava/util/List;`, `MimikkoAllAppRecyclerView$2;->refresh()V`, `MimikkoAllAppRecyclerView;->getVisibleSectionNames()Ljava/util/List;` | Rebuild letters from actual section records, not a fixed alphabet, and highlight sections in view | [DrawerSectionRail](../../app/src/main/java/com/android/launcher3/allapps/DrawerSectionRail.java) takes the current visible catalog in existing sort order. It omits blank prediction headings, deduplicates labels and withdraws during search |
| `Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z`, `MimikkoAllAppRecyclerView;->a(ZF)V`, `ba(F)V` | Down and move map Y into index bands; leave invalid bands alone; release does not request a second scroll | Finger scrubs the rail and keyboard or accessibility can activate each section. Resolve the selected label against the current adapter on each jump rather than reusing an old row. Native drawer scroll remains available. [Rail travel](#p4-animated-rail-travel) follows the L3 frame rule; installed style and timing are not claimed |

The generated [DrawerSettingFragment](../../reference/source/def/DrawerSettingFragment.java) preserves the recovered dialog structure but references obfuscated symbols, the old binder dependency and skin classes. Port only the dialog and count branch plus rail behavior supported by bytecode. Do not expose a rows-per-page control based on the key name alone.

## Original control surface

[verified, L3 static] [DrawerSettingFragment](../../reference/source/def/DrawerSettingFragment.java) creates a zero-icon horizontal preference through [PreferenceItem.c](../../reference/source/def/PreferenceItem.java), bound by [kc](../../archived/decoded/res/layout/kc.xml) to one title, a distinct trailing value and a navigation marker. The title resolves to `it` (抽屉网格列数). The private comparison uses that digest-bound layout and [dk](../../archived/decoded/res/drawable/dk.xml) marker, with the absent icon omitted, semantic local view IDs and a platform pressed state. The ordinary M150 route uses the same layered title/count semantics with maintained resources. Neither route changes the column choices, count storage, actual adapter ownership or the independence of the Home grid.

The ordinary count opens the [shared native M162/M165 picker](workspace-scroll-recovery.md#shared-native-m162m165-choice-panel). It retains 3/4/5 order, the saved checked count, one immediate changed selection and a write-free Cancel or Back.

## Runtime record and retest

| Stage | Candidate observation | Remaining qualification |
| --- | --- | --- |
| Desktop settings → Drawer layout → selected count, then cancel or change | [Host controls](../../app/src/test/java/com/android/launcher3/allapps/DrawerLayoutTest.java) cover fallback, exact choices, unchanged selection and persisted count decisions | Launch overview → Desktop settings on a disposable offline API 27 and current target. Verify fresh count, selected row, Back and Cancel, then 3→5→4 and cold reopen. M150 siblings and exact M162 window/skin remain unrecovered |
| Home → All Apps or swipe → apps and predictions | The patched onMeasure consumes the same count for the recycler, adapter and list. Only drawer icon bounds and matching drag scale can adapt | Verify real cells on normal and narrow displays in both orientations; check navigation insets, labels, predictions, search and drag onto Home. Verify Home, dock and widget positions remain intact |
| Populated catalog → rail; filter, hide, reopen or sort | Host checks cover empty, filtered, deduplicated and reversed labels, coordinate bounds and narrow icon fit. Hidden choices still filter the exact component/profile map **before** deriving sections | Test rail tap/scrub, release and empty states. Search hides the rail and never reveals hidden targets. Hide the only app in a letter, reverse order and reinstall a disposable app, then return from its activity. Check accessible focus, RTL and label readability in a short landscape window with many sections. Repeat on each reference separately; reject mismatches rather than inferring parity |

### P4 drawer drag source and rebind

[Verified, L3 static] [The original drawer long-click](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView.smali#L1344) registers [an exact source-view listener](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView%243.smali#L46-L75) before native drag. It hides the dragged tile at actual start and restores it on termination. The pinned Launcher3 drawer already did the same in an ordinary drag; this is not a newly restored placement rule.

[Verified, host] The current drawer's recycled icon can be rebound to a different app between those callbacks. Its native app-icon binding changes item data without resetting visibility. The [pinned drawer probe](../../tests/analysis/run-drawer-drag-source-probe.py) executes the actual long-click, native start/end listener dispatch and app-icon bind branch with View/drag doubles. The old view stays hidden after rebind, and the old terminal callback can overwrite a new owner. The repaired drawer masks only the matched source while its real drag is active; rebind or detach retires the mask, and release cannot clear another animation or change the tile's visibility. Failed or unrelated starts cannot take the source. Existing popup/pre-drag behavior, placement, batch selection and all favorite writes remain native. Android cancellation, RecyclerView rendering, accessibility and paired 2.7.6 **NOT_RUN**. Verify with disposable apps: hold and cancel, drag to Home and reopen All Apps, repeat after a catalog update/rebind and a short/reflowed drawer.

[Verified, host] The popup-backed branch also matters: native pre-drag end runs before the drawer listener and used to set the icon invisible even after its holder was rebound. The same scoped drawer owner now lends only its drawing mask to that popup and retires its own dot/icon/text presentation before rebind, without removing the popup during a native active drag. Ordinary non-drawer popups, drag thresholds, placement and storage are unchanged. The pinned probe executes the real popup pre-drag and terminal callbacks for completed/canceled drag, same/different holder rebind, detach and a later rival. Android rendering, accessibility and the paired comparison remain NOT_RUN.

### P4 elastic draw and return at an admitted scroll edge

[Verified, L3 static] The [ordinary drawer j6](../../archived/decoded/res/layout/j6.xml)
instantiates [MimikkoAllAppRecyclerView](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView.java),
which extends [ElasticityRecyclerView](../../reference/source/com/aleaf/eleastictyview/ElasticityRecyclerView.java).
The [helper](../../archived/decoded/smali/com/aleaf/eleastictyview/e.smali#L319)
uses a default maximum scale of 1.1 and a viewport-length offset ratio of
1; j6 has no elasticity override. [Its draw](../../archived/decoded/smali/com/aleaf/eleastictyview/e.smali#L697)
scales only the scrolling axis around the upper or lower edge, after the
default decelerate interpolation. At half the viewport offset the scale is
1.075; full travel is capped at 1.1. [Its drag return](../../reference/source/com/aleaf/eleastictyview/e.java)
uses a 250 ms animation with cosine interpolation for the remaining raw
offset, then returns to identity. This is distinct from the donor's
velocity-derived fling absorb and the native grid's own cell geometry.

[Provisional candidate] The real native drawer keeps the existing stock
SwipeDetector and scroll-edge admission (including the resting-top case
used by the drawer-close gesture), but renders an admitted foreground
drag as that vertical canvas stretch instead of Launcher3's damped
translation. The native recycler's child layout, item count, adapter,
search field, index rail, scrolling and launch/drag paths are unchanged.
The [local draw owner](../../app/src/main/java/com/android/launcher3/allapps/DrawerElasticStretch.java)
caps only its drawn offset and applies the donor's 250 ms return without
starting a separate view-transform or child spring. An ordinary native
fling keeps its existing implementation. The previous explicit content
translation property is retained for its other callers.

The paint owner releases its own clock on cover, detach, resize,
search/top reset, later native scroll or fresh DOWN. None of these paint
retirements reset or veto the native SwipeDetector overscroll helper.
An already-admitted pointer may continue its existing native scroll
arbitration after resize, search or cover, but its retired stretch stays
neutral. Native reversal and terminal callbacks retain their existing
admission/reset paths. A stale return cannot change the next pull; a
fresh eligible paint stream takes its own first admitted raw sample as
the draw origin, even if the native helper still carries a previous
displacement. Reduced motion restores identity directly. This uses the
maintained native first-crossing and direction ownership, including a
neutral fresh touch instead of the donor's interruption pickup. The donor's complete
top-edge admission, exact interruption and
pointer-turnover physics are not promoted by this draw repair.

[Provisional candidate, native fling impact] The original constructor explicitly
re-enables overscroll after the layout's `never`. Its
[`absorbGlows`](../../reference/source/com/aleaf/eleastictyview/e.java)
uses signed residual edge velocity, integer-truncated viewport displacement
scaled by the configured maximum fling velocity, and a separate 250 ms
sine pulse, neutral at both ends. The drawer now listens to the actual
Support 28 edge factory callback for an admitted vertical fling; the
platform edge neither paints a glow on pull nor starts a second spring.
A consumed partial final scroll still reaches the list before it becomes
idle. Ordinary native scrolling and fling admission are not replaced.
The same native UP can both release an already stretched touch drag and
start a RecyclerView fling. Preserve the existing cosine return on that
UP; a late/duplicate native absorb cannot replace it. The native fling
return value and state remain unchanged. A fresh touch begins neutral
rather than carrying the old pulse's offset.

[Verified, isolated host] At height 400, configured maximum 8000, and
incoming edge speed 4001 (not the release speed 7000), both edges reach
1.075 at 125 ms, pivoted at opposite ends. Partial final scroll/idle,
duplicate impact, both same-UP recoil edges (with/without intercept-first),
refusal, retirements, fresh-touch impact, drag return and ordinary non-fling
cell spring are covered by the native drawer probe. Separately the
repository-checksummed Support 28 AAR's actual `ViewFlinger.run` and
`RecyclerView.absorbGlows` bytecode were exercised on deterministic
platform/layout peers: with ±9 px offered, ±3 px consumed, and speed
4001.75, the respective edge received magnitude 4001; the consumed ±3
was still dispatched and native state returned to idle. No impact was
delivered for interior consumption, a nested parent accepting the scroll,
starting at an edge with no consumed pixel on the first frame, or the
parent's original NEVER setting. Android installation, actual device
physics and paired official comparison remain unexecuted for this change.

[Verified, host] At a 400 px viewport, an already-admitted 200 px bottom
pull in the exact parent drew scale 1.0 and translation −24 px. The
[actual native draw/listener probe](../../tests/analysis/run-drawer-elastic-stretch-probe.py)
is RED there and GREEN on 1.075 scale/zero translation, both pivots,
correct cap, cosine midpoint/running and terminal identity. Reversal,
resting-top refusal, thumb capture exclusion, current search/top reset,
new DOWN, covered/stale clocks, ordinary list movement, resize,
visibility loss, detach, multi-terminal cancellation and disabled
motion controls pass. Independent review also reproduced the first
stretch revision's unintended native admission loss on a continued
bottom drag after resize (400 to 360 px) or search reset: that revision
returned listener/intercept false/false instead of the exact native
parent's true/true. The forward candidate restores true/true for both,
as well as focus/visibility turnover, keeps the retired canvas neutral,
and releases native ownership on the original UP/CANCEL. A fresh paint
stream with a retained native displacement starts neutral and draws
1.075 at its own later 200 px pull. This comparison concerns native
return values separately from the original stock translation. The exact
pinned adjacent search result/IME/clear and drawer rail retarget/owner
probes also pass. The altered native
patch section applies and reverse-checks against its exact public pin;
other sections are unchanged. Actual Android canvas pixels, real touch
arbitration/physics, TalkBack, APK and paired 2.7.6 **NOT_RUN**. Retest
at the bottom of a long drawer, scroll from a later row through the top,
reverse during a pull, release, rapidly return to another row, search
and scrub the separate rail. Verify the resting top still closes, and
compare both drags and flings separately against the reference.

### P4 ordinary search foreground

[verified, L3 static] The visible [j6 drawer](../../archived/decoded/res/layout/j6.xml) includes the [j9 bar](../../archived/decoded/res/layout/j9.xml). In the normal mode [MimikkoSearchBarPresenter](../../reference/source/def/MimikkoSearchBarPresenter.java) applies the 20 dp [gr search mark](../../archived/decoded/res/drawable/gr.xml), [o0 four-dp search box](../../archived/decoded/res/drawable/o0.xml) with #1a000000 fill, white 14 sp input and #99ffffff hint, and selects the Search IME action. The field is 30 dp. The standalone j9 height is 69 dp, but j6 explicitly supplies both width and height to its include, overriding that height with wrap_content; the outer bar has a #33000000 tint over the drawer's own backdrop. The presenter also registers separately gated batch/hide/folder modes. Neither of its normal-mode right-hand icons is a generic search or reset button.

[provisional, local comparison] The existing [All Apps input](../../app/launcher3.patch) keeps its controller, catalog, key handling, search results, navigation state and scroll/rail ownership. [The foreground binder](../../app/src/main/java/com/android/launcher3/allapps/ClassicDrawerSearchChrome.java) maps j9's logical-start icon, spacing and box onto that single field rather than adding another input or clickable icon. The field is at least 30 dp with room for larger fonts; localizing the original hint does not change the query. On API 29+ the cursor uses [nz](../../archived/decoded/res/drawable/nz.xml) geometry; older versions keep their installed input cursor. [The local layout overlay](../../app/local-layout-art.gradle) verifies the exact gr vector when present; without it the standard search view is untouched. In the same qualified layout the included shell wraps the row as described below. Wallpaper blur is **not reproduced** here; the two mode controls below are wired within the maintained native search header. Verify light/dark wallpaper contrast, RTL, hardware input, IME, cancellation and reopen on matched Android. No device or 2.7.6 parity claim.

[Verified, L3 static] In [j9](../../archived/decoded/res/layout/j9.xml), a padded horizontal row wraps 30 dp children with 8 dp above and below. [The original drawer's inset handler](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView.java) supplies the top inset to that bar in the normal layout, or moves the whole drawer below the inset in the vertical-bar layout. These are static layout inputs, not an observed 2.7.6 height.

[Provisional, local comparison] Reuse the existing single search field, query clearing, Add and Create controls. Release the stock fixed height, shadow overlap, divider and outer edge padding; the foreground already supplies the 8 dp start. Center the input in a row no smaller than the existing 48 dp touch targets (a deliberate 2 dp increase over the nominal 46 dp content); expand for enlarged text. Keep the invisible input measured in selection modes so the first app row does not jump. Use the same field top for drawer travel. At this earlier checkpoint the ordinary build kept its prior native layout; the ordinary path below now uses the included geometry.

[Verified, host only] The [header probe](../../tests/analysis/run-drawer-header-probe.py) takes the applied Launcher3 Java source directory. It runs the sizing, measurement, scroll-offset and adjacent button calculations with layout doubles. The previous shell failed the included-row condition. Check ordinary and local variants on Android with narrow and large-text profiles, a status cutout, rotation, both layout directions and the keyboard. Enter Add and Create, type a name, cancel, search, clear and return Home; check the first visible app, rail alignment, focus, action targets and drawer travel against 2.7.6. Real view measurement, blur, exact pixels and paired Android remain **NOT_RUN**.

**Ordinary P4 foreground.** Ordinary Home now uses the same included j9 row
geometry on the original native field: 20 dp leading magnifier, 8 dp gap,
30 dp minimum input, donor Search IME action and a wrap-content header.
The drawer theme continues to own text, hint and surface colors; the
maintained mark uses the field palette. Classic keeps its isolated,
digest-bound art and cursor. The ordinary mark is a native outline of the
source form, not a claim of the original pixels or blurred background.

In the same drawer, the two logical-end 48 dp buttons present the
source-backed overlapping-plus (Add apps) and folder-plus (Create folder)
forms, with explicit native accessibility labels and tooltips. Existing
modes keep one search controller: Add substitutes remaining capacity;
Create edits a separate, transient folder name. The native confirmation
mark changes in place. Clear still acts only on the ordinary query. Cancel,
system Back, focus return, valid confirmation, catalog, placement and all
existing session owners are the same paths. No vendor image, permission,
preference, query matching algorithm or placement policy changes. These
new ordinary marks approximate the donor contours where exact comparison
art is absent. The [focused host controls](../../tests/ci/test_drawer_ordinary_chrome.py)
exercise the exact maintained Clear and selection callbacks with synthetic
inputs, including Add on one free cell, Create with a distinct exact name
and ordered apps, write-free canceled modes and native-focus return to each
originating action. The positive confirmation stops at the existing
placement boundary; no actual app, folder, policy or stored state is used.
Installed header sizing, keyboard/IME, native touch,
accessibility and paired 2.7.6 remain **NOT_RUN**.

### P4: keep confirmation with the active selection

**PROVISIONAL #12/#33.** The [L3 header presenter](../../reference/source/def/MimikkoSearchBarPresenter.java#L111-L140)
routes the normal right-hand action into mode 4, then routes a deliberate
confirmation from mode 4 or 16 to the corresponding Add or Create consumer.
The same native drawer grid, current-page qualification, capacity and
checked order remain in charge of the published placement.

[Android View](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/view/View.java#L17927-L17935)
can post a click and later [invoke the view's current listener](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/view/View.java#L8018-L8030).
The maintained header gives each selection visit its own confirmation
button in the existing slot, with the same ID, geometry, label and icon.
Normal Add never confirms; a retired Confirm never opens Add or applies
a newer selection. Hidden, defocused or disabled controls cannot confirm.
Retiring a visit removes action authority and accessibility immediately,
and releases the old view after the platform's visibility/detach traversal.
Neither the editable name nor the Add/Create placement transaction changes.

Add, Create and the ordinary standalone Cancel retain their native buttons
and actions across visits. A view or ancestor becoming hidden, the window
becoming hidden, or window focus loss now retires their queued touch clicks
and unfinished presses: simply hiding/re-showing an attached View does not
remove its posted callback. The public pending-input operation removes
`PerformClick` and the delayed pre-press on
[API 28](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-9.0.0_r1/core/java/android/view/View.java#L18455-L18487)
and
[API 35](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/view/View.java#L22983-L23015);
clearing the pressed state also denies a later UP from that earlier visit.
Native key/accessibility input and the distinct current Confirm are not
replaced. Cancel requires its own live, visible selection-bar button;
system Back retains the existing separate cancellation/return path.

The [host check](../../tests/ci/test_drawer_ordinary_chrome.py) exercises the
entire real header with a native-click queue double. The exact earlier
callbacks allowed queued Add to confirm, retired Confirm to reopen Add,
and one mode's confirmation to apply a newer folder. Ordinary and Classic
controls now reject those events and retain current one-click confirmation,
the native slot, keyboard return and repeated selection. The regression
also covers queued ordinary Add/Create across a keyboard mode and Back,
queued Cancel across Back and a successor, old press/new UP, window
coverage, ancestor/window hide-and-return, detach and fresh actions on
the same attached buttons. No apps were placed on a device. The existing [folder device journey](../../tools/verification/desktop_fixture.py)
can check the ordinary happy path but not forced queue interleavings.
Installed touch, keyboard and paired official 2.7.6 remain **NOT_RUN**.

#### Finish an empty Add Apps or Create Folder visit

[Verified, L3 static] [The original right action](../../archived/decoded/smali/def/ayg.smali#L126-L182)
routes modes 4 and 16 to the shared [confirmation](../../archived/decoded/smali/def/ayf.smali#L91-L159).
That presenter requests Home and resets the search and list modes **before**
reading the checked rows. No selection means no placement consumer call.
Create Folder still requires a free cell to enter; Add Apps on a full Home
may enter and finish empty without allowing any app to be marked.

[Provisional] An empty explicit Confirm on an owned visit returns to the same
Home without creating a shortcut, saving a typed name, or carrying marks to the
next mode. A covered, replaced or retired destination cannot redirect Home, and
the existing distinct current button cannot accept earlier queued clicks. The
native Back, ordinary explicit Cancel, full-page admission and checked-app
placement remain separate. The prior projected callbacks failed separately at
both the disabled button and the empty return; the candidate
[header and route probes](../../tests/ci/test_drawer_ordinary_chrome.py) cover
both art profiles, toggling back to zero, full ordinary and Companion pages,
replaced/covered owners and the prior selected-app path. The candidate-only
desktop fixture tests that two earlier marks are not retained, then confirms a
typed empty folder and finds no corresponding named folder on Home.
Installed Android and paired official 2.7.6 are **NOT_RUN**.

### P4 batch-add apps to the current page

[verified, L3 static] The right normal-mode control in [MimikkoSearchBarPresenter](../../reference/source/def/MimikkoSearchBarPresenter.java) posts mode 4. The [all-apps presenter](../../reference/source/def/MimikkoAllAppContainerPresenter.java) switches to list mode 12 and a confirmation action, then dispatches selected entries to `aw` in [the launcher delegate](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/c.java). [MimikkoShortcutManager](../../reference/source/def/MimikkoShortcutManager.java) `aE → aF` resolves the current ordinary workspace page and inserts 1×1 shortcuts in vacant cells on that page. It neither creates a new page nor turns that operation into a folder. The original checks vacancy before each insertion, so it can leave a successfully added prefix if later items no longer fit. The candidate deliberately uses a stricter checked batch; this is not parity for that failure case. Add-folder and Hide apps are separate routes.

[verified, L3 static] The batch presenter disables search-field touches and displays the free-cell count instead of the ordinary search prompt. [MimikkoAppListAdapter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/d.java) uses mode 12 to cap active selections against the current page count and copies its ordered choices before dismissing. [RadioContainer](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/RadioContainer.java) intercepts normal cell activation while selecting, and displays a check mark beside the icon. These are modes of one drawer, not another app catalog.

[provisional] [Add apps](../../app/src/main/java/com/android/launcher3/allapps/DrawerBatchEntry.java) changes the existing header to an inline remaining-count, Confirm and Cancel control. It clears and temporarily disables the existing search field; Cancel restores that field without writing. Touch, keyboard or accessibility activation of a drawer icon toggles its selection instead of launching the app, and a long press cannot start a drag in selection mode. During selection the existing accessibility delegate keeps standard focus, scrolling into view and click-to-toggle on those drawer cells; custom launcher actions resume when selection ends. The same native recycler and current catalog stay bound. A catalog update or hidden/detached header cancels the selection. The borderless controls and circular marks are maintained adaptations, not the original glyphs or measured geometry.

[provisional] [DrawerBatchAdd](../../app/src/main/java/com/android/launcher3/DrawerBatchAdd.java) uses the same current visible catalog and exact component/profile lookup as the earlier picker, then rechecks the same page instance, vacancy and all selected launch targets before queuing the existing placement transaction. A stale or unavailable selection, an unbound/special page, or no free cell fails closed. An existing pin is not an exclusion for an explicitly selected Add or Create Folder operation. When the still-owned page has fewer vacancies, Add keeps the ordered prefix that fits on that page. Create Folder uses one real cell and preserves its complete checked list; multi-hide is a separate route.

[verified, isolated] Three JVM selection cases cover ordered selection, shared vacancy limits, release, absence and reopen. The existing planner checks remain in place. Native header sizing, focus, TalkBack, Back, launch suppression, scroll/recycling, widget span occupancy, confirmation/rollback and cold reopen are **Android NOT_RUN**; paired 2.7.6 is **NOT_RUN**. Verify with synthetic apps in two profiles, a hidden and an uninstalled app, a spanned widget, narrow and RTL profiles, and one vacant cell. Compare icon and header art separately.

### P4 drawer selection and return (modes 1, 4 and 16)

[Verified, L3 static] [ayf.a](../../archived/decoded/smali/def/ayf.smali#L91-L151)
requests Home and resets both presentation modes before dispatching an accepted
selection. [ayr.i](../../archived/decoded/smali_classes3/def/ayr.smali#L1082)
can return with no folder if the page no longer has a vacancy; aF likewise
visits the current vacancies. A completed Confirm therefore does not depend
on a successful placement to leave All Apps.

[Provisional] The maintained drawer retains its live destination checks and
native checked placement transaction. Once an explicit Confirm consumes a
still-owned Add or Create Folder visit, no selection, no remaining vacancy or
an unavailable selected app returns to the same Home, without writing
unqualified items. If a page/drawer owner was retired or a new visit starts,
the old confirmation cannot navigate or place anything. Both valid
placement and no-write completion close once. Native model write ordering,
actual drawer transition timing and the existing refusal notification are
candidate adaptations.

[Verified, host] The [native placement probe](../../tests/analysis/run-drawer-batch-placement-probe.py)
now executes the actual confirm/dismiss bodies, submit, native ModelWriter
and PlacementBatch together using synthetic Android peers. The predecessor
failed on a nonempty selected batch whose formerly vacant page became full.
The candidate covers both modes and artwork configurations, unavailable
selected app, ordinary success, duplicate confirmation, late inflation
occupancy, replacement page and a new visit or page during presentation
reset. Existing ordered prefix, pinned copy, folder and owner negatives
remain in the same probe. The adjacent mode/Back/Cancel probe also passes.
No actual Android navigation, cold restart of an installed app or paired
L1 transition measurement is claimed (**NOT_RUN**).

[verified, L3 static] In j9, `bu` (0x7f0a005d, `batch_add_icon`) follows search.
The outer control is `a20` (0x7f0a0422, `right_icon`). The presenter binds
the former to `bm` and the latter to `bl`.
`MimikkoSearchBarPresenter.bl` posts mode 4 (Add apps); `bm` checks vacancy
and posts 16 (Create folder). Both use the original confirm icon go. Mode 4
shows the remaining-cell hint with gn; mode 16 offers the editable folder name
with gp. The j8 RadioContainer switches between unchecked wk and checked wj,
separate from the app icon. The mode 8 hide picker retains its own secure owner.

[verified, L1 and private debug on offline MuMu] At 1080 × 1920, 420 dpi,
the normal row ended at y=184. The magnifier, input, folder and add controls
occupied [21,97][74,150], [95,84][883,163], [896,84][975,163] and
[980,84][1059,163] respectively in both runs. This supersedes the earlier
48 dp adaptation for local Classic. The L1 resource table maps 0x7f0801e0
to both gr.xml and xxhdpi gr.png. Staging both restored the full 53 px
magnifier footprint. The candidate excludes its own setup component and
showed the same eight visible app titles in order. The backdrop, row height,
icon size, section rail and full hierarchy differ. The normal row observations
do not establish picker, drag, search or transition parity.

[provisional] The maintained drawer mounts these two normal actions in that
logical order and enters mode-specific controls on the same recycler. In the
local art variant, the original marks are digest-bound; ordinary builds use the maintained native action marks and keep the existing circle
indicator. Explicit Cancel keeps the drawer open and restores keyboard focus
to the originating control without opening the search IME. System Back leaves
the drawer. Asynchronous withdrawal (pause, model update or detach) does not
restore focus.
Both ordinary and local Classic now admit already pinned apps in the explicit
Add and Create Folder modes. The recorded L1 Browser dock-to-Home copy and the
two-app folder, together with [ayr.aF](../../archived/decoded/smali_classes3/def/ayr.smali#L764-L839),
support this behavior. Confirm still rechecks the exact live catalog, original
page and free cells. Other profiles and distinct activities remain separate.
The existing dock shortcut stays in place; a selected copy gets its own native
ID. Automatic placement, drag, accessibility and widget behavior are unchanged.
Actual parent entry and native placement probes rejected the pinned Browser;
both now pass in ordinary and local Classic, including full/foreign pages,
duplicate or stale keys, unavailable entries, cancel, one-use confirmation
and ordered folder children. These are synthetic host checks, not an updated
installed or paired replay.

[provisional, #12/#18] L3 [ayg.bl](../../archived/decoded/smali/def/ayg.smali#L126)
and [ayf.lo](../../archived/decoded/smali/def/ayf.smali#L196) enter Add Apps
without checking vacancy first, then [ayg.ajN](../../archived/decoded/smali/def/ayg.smali#L83)
shows the live count. [ayg.bm](../../archived/decoded/smali/def/ayg.smali#L202)
instead refuses Create Folder at zero. A full, valid Home page now opens
Add Apps with zero remaining; no app can be checked or placed, and Back
returns to Home. Create Folder, a missing or detached destination, and empty
catalog behavior are unchanged. The existing drawer modes probe reproduced
the previous refusal and passed after the fix on both ordinary and bound
Companion Home pages. Installed Android and paired official 2.7.6 are
**NOT_RUN**; the full-page entry was checked on the host only.

[verified, L1] On the same offline guest, tapping Create Folder allowed
selection of Browser despite its dock pin. Back returned to Home. Add Apps
offered 20 spaces. Selecting Browser showed 19 and confirming placed it
in the first cell while the dock copy remained. Creating 默认文件夹 with
Browser and Settings occupied the adjacent cell. Opening the folder showed
both apps in that order. The original retained a check across one mode
change. The full selection lifetime and a paired capacity-shrink observation remain open.

[verified, private debug] APK `559d6595966605e63624ade153f2dc54e0a28a65c7af6f5bb0438a8a38e138b3`
repeated this route. The counter changed from 20 to 19 with the same Chinese
text and bounds. The new shortcut and folder occupied the first two cells.
The two folder labels and order matched. The candidate cleared the previous
mode's check. The first cell was [36,84][288,387] versus L1 [8,84][274,397].
The first open folder item was [255,603][445,823] versus L1 [249,608][443,828].
Widget classes, geometry and pixels therefore remain open.

[provisional, P4 selection handoff] In the donor
[adapter](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/d.smali),
`lh` changes presentation without clearing the ordered checked apps; `ajn` copies
and consumes them for confirmation. The [presenter](../../archived/decoded/smali/def/ayf.smali)
separately handles mode changes and confirmation. Classic already retained
marks across Back; the ordinary profile now also returns Home from either
placement mode and offers the marks at the next placement entry on the same
bound page. Explicitly selected pinned entries can retain their exact marks. Back never places an app
by itself, carries a folder name, relaunches an app, or saves a draft to
disk. The next mode takes the whole selection only when every prior app
object is still eligible with the same component/profile key and they all
fit. Explicit Cancel stays in the drawer and drops the marks; catalog
invalidation, focus loss, page rebind and a consumed entry or submission
also retire the carry. The L1 observation above identifies a retained mark,
not every route, counter or invalidation rule.

[verified, host] `python3 -B tests/analysis/run-drawer-batch-modes-probe.py`
failed on ordinary Folder → Back → Home with the old callback, then passed
with the same ordinary and Classic control matrix. The probe checks the
exact work-profile mark, remaining count, reverse Add → Folder handoff,
exactly one explicit submission, explicit Cancel, over-capacity without
a partial transfer, and invalidated page, catalog and pin ownership. Updated
Android/paired L1 **NOT_RUN**: the candidate-only desktop fixture now expects
Back to reach Home, then reopens the drawer and verifies the same marked app
in Add before explicit Cancel. Run that fixture on a qualified disposable
profile and separately verify the submission and consumption on the matched
reference. The four Welcome checkpoints do not cover the drawer.

[verified, host] The exact entry, toggle and owned cancel policies run with
synthetic apps, vacancy, page and header doubles, including a same-component
different-profile control. The original logical button placement is projected
from the maintained layout math in original-art and ordinary modes. Existing
clear and hardware-key probes cover search interruption boundaries. Android
IME and hardware focus traversal remain NOT_RUN on the paired device.

### P4 placement on the bound companion desktop

[Verified, L3 static] The [Add and Create callers](../../archived/decoded/smali_classes3/def/ayr.smali)
check `CellLayout.hx()` for the current page before visiting vacancy and
placement. [hx and hz](../../reference/source/com/android/launcher3/CellLayout.java#L542-L556)
accept ordinary workspace cells and a type-3 layout bound to the exact
[ServantUIService action](../../reference/source/def/FullScreenConstant.java).
The separate Services layout is not an eligible full-screen widget.
The maintained candidate previously excluded its companion desktop (ID 0)
before checking a single free cell.

[Provisional] P4 Add apps and Create folder can use a free cell on the
same live companion Home page. A nonnegative ID must resolve to the same
attached native pager child; companion placement also requires its actual
attached Home underlay to belong to that child. Negative special/temporary
pages, detached/foreign bindings, a full page and stale exact app/profile
entries do not write. The existing writer owns the current screen and
chosen cells: Add queues one row per selected app; Create queues one named
parent plus the selected children in their selected order. No companion
rendering, first-run, default-role or Overview removal policy changes.

[Verified, host] The [entry probe](../../tests/analysis/run-drawer-batch-modes-probe.py)
runs the real Launcher guard and both mode callbacks. The baseline failed
admission on the bound companion page. The [placement probe](../../tests/analysis/run-drawer-batch-placement-probe.py)
runs the maintained submission, pinned ModelWriter/ItemInfo and actual
PlacementBatch against a synthetic ContentResolver. It checks the exact
single Add and three-row Folder batches for screen 0 with ordered
personal/work selections, plus full, foreign, changed owner and already
pinned negatives. This verifies queued insert values, not installed Android
events, database persistence on-device or official 2.7.6 pairing; those
remain **NOT_RUN**.

### Keep the ordered Add prefix when Home has fewer free cells

[Verified, L3 static] [ayr.aF and its one-item placement](../../archived/decoded/smali_classes3/def/ayr.smali#L764-L839)
capture the current eligible page, iterate the selected apps in order and ask for
a vacancy on that same page for each item. [CellLayout.a([III)Z](../../archived/decoded/smali/com/android/launcher3/CellLayout.smali#L5577-L5596)
consults the native occupancy map. After the available cells fill, the later
items do not create a new page or a folder.

[Provisional, P4] Ordinary and local Classic Add keep the same checked
order and exact bound Home page. Confirm verifies the whole selection,
including any suffix that no longer fits, and rechecks the page,
catalog/profile and current native occupancy after preparing preview
views. A reserved cell is not available merely because it has no bound
child. The valid prefix uses the existing placement writer as one
transaction, without displacing an item or creating a page. No valid
vacancy or a changed owner/catalog means no write. Explicit selected copies
are allowed in both profiles. The indivisible Create Folder path and other
placement routes stay separate. A database failure is not treated as
a successful prefix; the writer retains its existing recovery behavior.

[Verified, host] The [placement probe](../../tests/analysis/run-drawer-batch-placement-probe.py)
runs the actual native `CellLayout.isOccupied`, production submit,
`PlacementBatch`, and pinned `ModelWriter`/`ItemInfo` methods on synthetic
app/profile, page and provider doubles. The prior source rejected the
two-app selection when only one attached cell remained. The control
checks the first work-profile app in the surviving native row, a
reservation without a bound child, an occupancy change during preview
inflation, stale or duplicate keys, a replaced page/catalog, the
exact selected copies in both profiles and a full two-child folder in one
free cell. The explicit copy fixture retains the original dock row and native
ID while inserting an independently identified Home copy and ordered folder
children. The ordinary header/cancel probe
does not prove placement. Installed Android, concurrent external
writer behavior, cold reopen and paired official 2.7.6 capacity-shrink
behavior are **NOT_RUN**. Compare two checked apps against one actual
unreserved vacancy on the attached reference page; verify cancellation,
slot ordering and persistence on the same matched profile.

### P4 accessible Add from the bound Companion desktop

[Verified, L3 static] The original [native Add action](../../reference/source/com/android/launcher3/accessibility/LauncherAccessibilityDelegate.java#L135-L159)
uses [the current page first](../../reference/source/com/android/launcher3/accessibility/LauncherAccessibilityDelegate.java#L331-L349)
before ordered fallback. The maintained app-only accessibility path deferred vacancy selection correctly
until Home returned, but its ordinary allocator excluded structural screen 0 even while the
real Companion desktop was bound. Pointer and batch placement already distinguish the bound
desktop from an unowned structural screen.

[Provisional] Open the ordinary Drawer while on the bound Companion desktop and invoke
**Add to Home** on an app. On the native Home return, the same live desktop receives the
app in its first vacant cell, without moving neighbors. When this exact page is full,
the existing ordinary fallback still applies. A retired or newly bound Companion layout
cannot change the destination of a pending add. Unbound structural screen 0 still cannot
receive a shortcut through this path. Existing duplicate detection, after-return placement,
pending widgets, other allocators and application identity are unchanged.

[Verified, host] `python3 -B tests/analysis/run-accessible-drawer-pin-probe.py <pinned-launcher3>`
strictly applies the native source patch. The new bound-page check failed on the prior
revision; the candidate passed 56 controls including exact one-time placement and announcement,
neighbor occupation at return, retained full-page fallback, unbound and changed owners,
ordinary placement and the pending widget handoff. The probe uses Android and model doubles.
Installed TalkBack, app placement and cold persistence on a device, and paired official
2.7.6 remain **NOT_RUN**.

### P4 deliberate accessible Add across separate Drawer visits

[Verified, L3 static] The original [native Add (Ni)](../../reference/source/com/android/launcher3/accessibility/LauncherAccessibilityDelegate.java#L139-L159)
creates a new shortcut from each explicitly selected app, writes it on return
to Home and binds it. It does not reject because a previous copy exists. The
ordinary single-copy admission guard on other paths remains independent.

[Provisional] On a settled Drawer visit, Add to Home owns one exact visible
native cell, catalog/profile and current page. A second deliberate Add from a
later completed visit can create a second independently identified copy. The
native PULLUP animation suppresses its callback on cancellation; the exact
completion receipt is posted to the main queue because the animation's
callback precedes the controller's final progress/visibility cleanup. The
receipt is consumed only once with settled Home, the same source page and
profile, a still-eligible catalog entry and unchanged same-target pin IDs.
A competing return, reopen, overview, focus loss, page transition, drag, rebind
or cancellation retires it. Placement then selects a fresh real vacancy on
the original page or the existing native ordinary fallback, without widening
the external shortcut/widget or selection/pointer scope.

[Provisional, keyboard] The pinned Ctrl+O path opens the native
CustomActionsPopup; a focusable platform PopupMenu invokes its item
action before dismissal. The direct/TalkBack focus gate remains unchanged.
Before that exact menu opens, a distinct keyboard receipt captures the
ordinary focused cell, exact menu Add item, catalog, page, profile and local
pin IDs. The actual selected Add only records a one-use selection. The
matching dismissal and restored Launcher/anchor focus can arrive in either
order; after both, one main-queue check requalifies the same attached
visible icon and settled Drawer and consumes that receipt before invoking
the ordinary delegate. Cancel, a different menu action, competing input or
navigation, new popup, recycled/detached anchor, catalog or Home binding
change, and a later focus loss discard it. An unarmed recycled AppInfo menu
cannot borrow the widget action. No interval-based retry or global focus
exception is used.

[Verified, host] The
[applied native probe](../../tests/analysis/run-accessible-drawer-pin-probe.py)
reproduced a refused second deliberate Add on the parent. It executes the
actual Launcher admission/showWorkspace/showAppsOrWidgets, native PULLUP
cancel/complete listener, Workspace pin-ID reader, accessibility allocation
and ordinary ModelWriter insertion, using host Android/model peers and a
disposable file-backed SQLite provider. The separate visits survive a fresh
connection with two distinct IDs and exact positions. Controls cover queued
repeats, canceled, stale and posted completions, competing Home/overview,
focus/page retirement, catalog/profile changes, non-owner cells, contested
vacancy, new page fallback and unchanged pending widget handoff. Android
SDK scoped compilation and the neighboring native Drawer/drag/keyboard
probes provide additional compile and behavior checks. The first candidate
also failed its actual native Ctrl+O menu selection while the modal owned
focus (admitted=false, no rows). The forward actual creator, click,
dismiss/focus ordering and native return probe recovers two independently
persisted keyboard copies, cancellation and stale/competing menu controls,
plus same-turn focused dismissal and an unarmed recycled-anchor refusal.
The final host probe passed 230 controls and scoped actual Android API 35
compilation, including native PopupMenu source. The eight Standalone
native probes and adjacent key, folder, transition and catalog checks passed.
This does not execute installed keyboard/TalkBack, Android provider cold process/reopen, or the paired
official 2.7.6 run; these remain **NOT_RUN**.

### P4 rail size and press feedback

[verified, L1 static] In the [pinned 2.7.6](classic-reference.md#reference-pins) resource table, layout 0x7f0d016d resolves to `r/s/j6.xml`. The SlideBar uses vertically centered wrap content, 13 sp, an 8 dp letter interval and style 1. Ordinary and visible-section foregrounds resolve to #FFC1C1C1 and #FFFFFFFF. In `classes2.dex`, under `Lcom/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar;`, inspect `onMeasure(II)V` (code item 0x172cdc), `dispatchTouchEvent(Landroid/view/MotionEvent;)Z` (0x172638) and `onDraw(Landroid/graphics/Canvas;)V` (0x172a50). Visible-list membership selects the color. The press flag independently controls fake bold for all letters.

[verified, L3 static] The same layout in `res/layout/j6.xml` and `SlideBar.smali` lines 418–628, 647–1020 and 1035–1145 show the touch, drawing and measurement rules. Use the height of the # glyph plus the interval for each section, capped by available height. Style 1 means NONE in `SlideBar$ChosenStyle.smali`: no additional scrub background.

[provisional] The maintained rail centers the weighted labels between the search and navigation insets. Scrubbing uses each laid-out label’s actual half-open bounds, excluding empty or unlaid labels and blank space. Dividing the whole strip would disagree with keyboard and accessible click targets when weighted layout rounds rows unevenly. A visible section changes color even without a press. Scrubbing bolds all labels until release, cancellation, loss of the owning pointer, catalog replacement or detachment. Preserve accessible child clicks and theme colors when the page uses dark text. The [native full-width follow-up](#p4-classic-rail-footprint) removes the 32 dp gutter for the actual P4 list, not the separate pickers. Typography and light-surface colors are not verified original values.

[verified, host only] Seven DrawerLayout JVM tests and 19 private API-double assertions passed. With three labels, a synthetic 10 px glyph and 8 px interval in 420 usable pixels, the prior host stretched the strip to the entire column; the candidate used [183, 237). Also tested a cramped height, selection during a scrub, release without a second jump, pointer loss and replacement during a press. In an 89 px model of Android’s iterative weighted allocation, uniform division disagreed with 19 of 26 actual label centers. The corrected host matched accessible clicks at all 26 centers; JUnit covers exact edges, gaps and zero-height children. The double simulates weighted layout, not the Android layout engine. On both reference tracks and the candidate, compare actual text contrast and clipping, drag across bounds, search, rotation, accessibility and navigation insets. Android and pixel comparison NOT_RUN.

**Covered rail press.** The original SlideBar resets its press flag and
index on release; its visible-section ink is independent of the press.
The maintained rail previously kept the pressed weight and finger when a
still-attached drawer lost window focus or became hidden. The native
parent already cancels rail travel on focus loss. Retire the rail's own
scrub at those visibility/focus boundaries too; an old MOVE/UP cannot
restart travel after return, while a fresh gesture still jumps normally.
The existing real-method [overlay test](../../tests/ci/test_classic_drawer_overlay.py)
reproduces the old retained press in a synthetic attached drawer and
exercises both ordinary and comparison overlays, including ancestor hide
and window hide. No actual Android window, touch delivery, accessibility or
paired official 2.7.6 assertion is made. Classic geometry, labels, app
visibility and all persistent state are unchanged.

### P4 animated rail travel

[Verified, L3 static] [The donor recycler](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppRecyclerView.java#L161-L180)
stops inertia before passing the selected section to [its fast-scroll helper](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/a.smali).
The first section targets the origin; a later section targets its
current row capped by scroll height. The helper uses ten
`postOnAnimation` slots with a signed ceiling-sized travel step, not a
new adapter snap or the platform thumb's focus effects.

[Provisional] The ordinary rail now drives the existing native recycler
toward the exact live adapter row over at most ten rendered frames.
The final partial step stops exactly at the destination. A new label
retargets from the recycler's observed position, and replaced catalog
rows, search, direct scrolling, app drag, focus loss, reset and detach
retire the previous destination. Reduced motion and an unmeasured
recycler keep the direct native section action. The existing 13 sp
labels, touch bands, accessibility clicks, selected-state palette and
fallback thumb are unchanged. No launch, layout persistence or catalog
visibility policy changes.

[Verified, host] The [applied native caller probe](../../tests/analysis/run-drawer-rail-motion-probe.py)
reproduced the preceding instant jump and passed exact frame travel,
short-step landing, first/last section, rapid reversal, stale item,
rival scrolling/drag, drawer reset and reduced motion using view
doubles. Installed recycling, actual frame timing, TalkBack and paired
official 2.7.6 remain **NOT_RUN**.

### P4 Classic rail footprint

[verified, L3 static] In [j6](../../archived/decoded/res/layout/j6.xml)
the list occupies the section frame width. The right rail is a sibling
over it, wrapped to its content and centered vertically below the header.
[SlideBar.onMeasure](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/SlideBar.smali)
uses the 13sp `#` glyph bounds, an 8dp interval and 8dp right padding.
The measured width includes the right padding; the draw code centers ink
in that whole width. Default and visible-section ink are #ffc1c1c1 and white.

[provisional] The ordinary P4 list now gets the same available width as
qualified Classic. Both replace the stock 32 dp list reservation with the
original short, physical-right overlay, centered beneath the actual search
header and above the bottom navigation inset. Its wrapper does not own touch
outside its measured rail and does not add an accessibility node. Existing
section labels, native search and fast-scroll callbacks keep their owners.
The ordinary drawer keeps readable theme ink; qualified Classic keeps white
and gray. The separate placement rules, which can admit existing pinned
apps in qualified Classic, stay gated exactly as before. A different
layout/anchor and the Hidden Apps picker do not adopt the P4 overlay.
No art, catalog data or preferences were added or changed.

[verified, host] `python3 -B -m unittest discover -s tests/ci -p test_classic_drawer_overlay.py`
reproduces the reserved-width rule in the previous ordinary drawer and
exercises current and qualified Classic bounds, insets, tight size caps,
sibling order, fallback anchors, repeated binding and the actual rail's
scrub, release and cancel methods with view doubles. The changed Java
and its section helper compile against Android API 35 with AAPT2-linked
resources and verified native layout IDs.
The existing [disposable folder journey](../../tools/verification/desktop_fixture.py)
can reach the ordinary grid, but does not compare rail geometry or scrub.
Installed Android touch routing, accessibility, RTL, font baselines,
individual icon bounds, full RGB and fresh paired 2.7.6: **NOT_RUN**.
On matched disposable profiles, scrub the short rail, then tap the same
rightmost column above and below it; repeat with a short window, RTL,
search, Add/Create and native dismissal.

### P4 localized Han sections

[Verified, L3 static] The [original catalog rebuild and locale gate](../../archived/decoded/smali/com/android/launcher3/allapps/e.smali#L1135-L1401)
coalesce the Chinese-region (CN, HK, TW, MO) groups after normal app-title
sorting. The [original section predicate](../../archived/decoded/smali/com/android/launcher3/compat/a.smali#L143-L278)
uses the first Pinyin letter for a recognized leading Han character only in those
locales, or `#` outside that gate. It also normalizes the truncated miscellaneous
label to `#`. The [custom list](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/c.java)
feeds these populated groups to the real rail. This is not a search alias rule.

[Provisional] The maintained All Apps model now builds those localized groups
from its already-filtered rows. Chinese-region sorting starts each group from the
same native per-title order. Two app rows can share a title if their exact
components belong to separate profiles; hidden or removed rows cannot keep a
section alive. An eligible local Classic setup uses the actual qualified original
Pinyin table; if it is unavailable, the public Android ICU Chinese index supplies
candidate leading letters rather than installing a hidden API or claiming the
same readings. `〇` retains the original `L` heading. Outside those regions,
mapped Han leaders go to `#`; ordinary native headings still serve other scripts.
The native Reverse option, prediction entries, active typed filter, selection,
drop handlers and rail gestures are unchanged. Cached headings are rebuilt when
the visible list refreshes so an old locale or hidden title does not linger.

[Verified, host] [The localized rail probe](../../tests/analysis/run-native-drawer-section-probe.py)
strictly applies the pinned launcher patch, compiles the active rebuild,
cached-heading logic, exact filtered lookup and populated rail-section loop,
and includes the actual generated/read original base table. It verifies
CN/HK/TW/MO groups, non-Chinese `#`, Reverse, a search filter, exact profile
copies, hidden and removed entries, and unavailable/recovered qualified input.
The previous native grouping exposed `…/Z/〇/北/重` instead of the expected
populated letter groups on the synthetic Taiwan route. Public ICU and Android view inputs
in the probe are deterministic host doubles. Installed rail labels, real ICU
locale variants, rare or multi-character readings, accessibility and paired
2.7.6 remain **NOT_RUN**.


### P4 native drawer section rows

[Verified, L3 static] [The original container](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/MimikkoAllAppsContainerView.smali#L446-L488)
installs a section-level linear adapter. [Its list](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/c.smali#L212-L291)
slices the live adapter at each section's first app and
[resets the column count for each section](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/c.smali#L376-L463).
[The adapter](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/d.smali#L649-L745)
binds the icons and the heading to that same group. Original
[j7](../../archived/decoded/res/layout/j7.xml) places the heading beside the
first icon, in a 24 dp column before the icon grid, with an 8 dp trailing
inset; [c5](../../archived/decoded/res/values/dimens.xml) is 20 sp. The
[base list](../../archived/decoded/smali/com/android/launcher3/allapps/e.smali#L1594-L1688)
builds the same contiguous groups from its filtered or unfiltered catalog.

[Provisional] The native per-icon RecyclerView still owns app focus, drag,
launch, selection and filtering. A non-interactive span fills only unused
columns before the next section so its first app begins at column zero,
without inserting an empty vertical row or another app. The heading
follows its first current bound icon in the start gutter. The decorated
drawer alone owns its relative 24/8 dp padding: both the native
DeviceProfile layout and drawer inset path preserve it. An undecorated
recycler retains its stock symmetric device-profile padding. Rail and
scrollbar offsets follow the regrouped icon rows. Search keeps the exact component
order and still hides the rail; predictions and non-app search controls
retain their existing dividers. Collection coordinates keep the visual
icon rows but do not count spare cells as apps. The gutter mirrors for
RTL and uses the current theme ink; original absolute-right padding,
font alignment and per-mode color are not asserted by these checks.

[Verified, host] The [native grid probe](../../tests/analysis/run-native-drawer-grid-probe.py)
reproduces the original port's Beta icon packed into the preceding A
row. Against the candidate, it runs the pinned list refill, grid span
sizer, recycler offset, accessibility metadata and the app's heading
decoration with Android API doubles. It covers 3/4/5-column recomposition,
full and partial sections, exact rail anchors and component/profile
order, search transitions, predictions, empty/re-created rows, stale
bindings and mirrored heading placement. Executing the pinned native
padding writers also reproduced the prior first layout overwriting 24/8
with 19/19 host pixels. Startup, repeat layout, separate inset delivery,
direction changes without relayout, density conversion and stock
fallback pass through those same writers. Installed GridLayoutManager
geometry, Android inset delivery, TalkBack, drag gestures, theme/font
pixels and paired official 2.7.6 are **NOT_RUN**.

### Drawer touch dispatch

[verified, isolated] Narrowing the recycler beside the rail changed Launcher3's background-tap bounds. The parent sees DOWN before a rail or search child. A tap in the part of either child beyond the recycler was previously treated as a tap outside the drawer. With touch exploration enabled the label did not intercept, so the parent could return to Home on UP without activating the label. A normal scrub can also prevent the parent from receiving UP.

The candidate separates outside-dismiss hit-testing from the recycler's touch delegate. It checks the actual visible search and rail rectangles relative to their content container. A new DOWN replaces any pending state; matching UP consumes it once, and cancellation or a second pointer clears it. The stock horizontal recycler test remains the primary inside test. This preserves dismissal beyond the actual controls.

[JVM state controls](../../app/src/test/java/com/android/launcher3/BackgroundTapTest.java) and a private host dispatcher using the staged base and drawer methods passed. In five dispatcher scenarios with Android API doubles, the preceding candidate failed four: rail click, offset search bounds, a new child stream after scrubbing, and duplicate close on a background UP. Actual ViewGroup routing, accessibility services and transitions still need Android verification.

### P4 App Info routing

[verified, L1 static] The [pinned 2.7.6](classic-reference.md#reference-pins) `classes.dex` popup listener `Lcom/android/launcher3/popup/b$a$1;->onClick(Landroid/view/View;)V` calls the details target with view bounds and launch options. `Lcom/android/launcher3/InfoDropTarget;->a(Lcom/android/launcher3/aa;Lcom/android/launcher3/Launcher;Lcom/android/launcher3/UninstallDropTarget$a;Landroid/graphics/Rect;Landroid/os/Bundle;)Z` (code item 0x326804) opens package Settings with the selected component and profile. It handles an unavailable Settings activity and reports failure. Its separate pending-install branch uses a store intent; pre-add and placed widgets have distinct resolution. [L3](../../archived/decoded/smali/com/android/launcher3/InfoDropTarget.smali#L129) agrees on these decisions but uses its plugin manager for provider mapping.

[provisional] The launcher keeps the inherited popup, optional developer drag target and accessibility actions. For an installed app or a standard Home application shortcut, [AppLaunch](../../app/src/main/java/org/mimikko/launcher/AppLaunch.java) now rechecks that the selected profile is available and lists the exact component before calling the system details API. Missing identities, providers or a dispatch failure show the existing unavailable message. No fallback to another profile, activity or store. Pending installs, deep/custom shortcuts and widget-provider routes remain separate and unchanged in selection; no new action, package query permission or widget ID changes.

[verified, host only] The patched App Info shared target and application launch adapter passed 21 checks against API doubles; the unmodified target failed the exact work-profile listing check. On an isolated Android target, use the same disposable app in the owner and a managed profile. Open its long-press App Info and compare both profile badges and return to Home. Repeat with a standard Home app shortcut and the developer drag target when available. Remove the work component, pause the work profile and test handler loss without allowing a jump into the personal copy. Repeat widget Info as a regression, without binding or reconfiguring it. L1/L3 and candidate Android runs NOT_RUN.

## Sources

- [M150 Java index](../../reference/source/def/LauncherSettingFragment.java#L150), [M162 host](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/ui/activity/DrawerSettingActivity.smali#L32), [dialog callback](../../archived/decoded/smali_classes3/def/axf.smali#L47), [service delegation](../../archived/decoded/smali/com/mimikko/mimikkoui/feature_launcher_settings/utils/b.smali#L148).
- Under `archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/allapps/`: `e.smali` 266–302, 451–494; `MimikkoAllAppsContainerView.smali` 1448–1490, 1616–1649; `c.smali` 93–144; `MimikkoAllAppRecyclerView$2.smali` 38–61; `MimikkoAllAppRecyclerView.smali` 208–230, 244–330, 476–530; `SlideBar.smali` 418–628.
- [Settings leads](classic-surfaces.md#settings-and-menu-leads), [workspace and drawer check](../../app/README.md#workspace-runtime-record), [Home build](../../app/README.md#clean-build).

## Typed search result presentation

[Verified, L3 static] The [search presenter](../../reference/source/def/MimikkoSearchBarPresenter.java#L200-L215)
enters list mode 2 for a typed result. The [drawer adapter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/d.java#L190-L221)
hides each section heading in mode 2, retaining the existing groups and grid.
The [Classic model](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/allapps/c.java#L20-L44)
overrides the generic supplemental-row hook without adding rows. The [drawer layout](../../archived/decoded/res/layout/j6.xml)
supplies no separate no-match illustration. Explicit IME Search still follows the
[original intent branch](../../reference/source/def/MimikkoSearchBarPresenter.java#L179-L189).

[Provisional] The native filtered recycler now shows only the corresponding
app groups, without painted section labels, stock Store/discovery/empty
rows or the stock illustration. Clear restores the same ordinary headings
and rail. Exact search identities, result order, cell packing and index
records remain independent from the presentation. The explicit Search IME
handoff, ordinary launch and selection routes, and installed-app indexing
are unchanged.

[Verified, host] The [P4 result probe](../../tests/analysis/run-native-drawer-search-presentation-probe.py)
calls the actual result/clear, model and drawing methods using disposable
view, canvas and app identities. The previous sampled search appended
divider and Store rows; on no match it added an empty row and activated
the illustration. The corrected path retains row position and scope in
both layout directions, with no synthetic supplemental or no-match art.
Android input, graphics, accessibility and paired official 2.7.6 are **NOT_RUN**.

## Local phonetic search

[verified, L3 static] [DefaultAppSearchAlgorithm.aF](../../archived/decoded/smali/com/android/launcher3/allapps/search/b.smali#L275-L370)
scans the visible list once, calling the written-title predicate `b` and then the alternate
name predicate `a` on each row. It does not collect two result groups. The called
[title predicate](../../archived/decoded/smali/com/android/launcher3/allapps/search/b.smali#L375-L439)
uses the primary-strength canonical collator on every query-length substring, even inside
a word. The same class's word-boundary method is not the method called by `aF`.
[AppInfo](../../archived/decoded/smali/com/android/launcher3/e.smali) lowercases the
alternate name returned by Pinyin; [its base engine](../../archived/decoded/smali/def/yz.smali)
keeps unmapped characters. The [alias predicate](../../archived/decoded/smali/com/android/launcher3/allapps/search/b.smali)
removes ASCII spaces from the query and accepts containment or ordered subsequence, not fuzzy reorder.

[provisional] The actual drawer consumes one [ordered result pass](../../app/src/main/java/com/android/launcher3/allapps/search/DrawerSearchResults.java)
over the currently visible `AlphabeticalAppsList.getApps()`. It matches interior titles
and returns all written and alias matches in the drawer's existing order (including Reverse).
It de-duplicates exact `ComponentKey` values, not labels or packages, and does not look up
a hidden or removed app. Native binding still resolves exact keys from the current map.
For printable ASCII queries, an unchanged Latin part of a title can match as an alias
even on Android 8.1/9 with no Han table. ASCII spaces are ignored only on the alias
path; punctuation stays literal there. For a title without Han, unmapped non-ASCII letters such as Kana or Greek
can also match their written alternate name in order. Host tests exercise two profile rows,
mixed case, reversed letters, and removal before the callback. This path does not infer Han
readings; control input stays direct-only;
candidate alias case folding uses Locale.ROOT. The optional original Han base table and
the platform ICU fallback keep their existing capability gates. Missing Han sources do
not infer a Han reading, and no complete phrase dictionary is claimed. The query and
computed aliases are not persisted or kept between searches.

[verified, host] The existing [Pinyin probe](../../tests/analysis/run-original-drawer-pinyin-probe.py)
now runs the actual ordered matcher instead of emulating a prefix. Its preceding implementation
failed the catalog-order control. The [native drawer probe](../../tests/analysis/run-native-drawer-search-probe.py)
applies the exact patch to the project's pinned Launcher3 revision, compiles the active
search class and runs its callbacks plus the native filtered result projection. It controls
written and phonetic order, two profiles, sorting reversal, removal while a search is pending,
clear/cancel and reopening with API 28. This uses no Android app inventory.
Installed IME, recycler/input timing, TalkBack and paired 2.7.6 search remain **NOT_RUN**.

### Qualified original Pinyin base table

[AppInfo.aw](../../archived/decoded/smali/com/android/launcher3/e.smali#L266)
passes an empty separator to [Pinyin.C](../../archived/decoded/smali/def/zb.smali).
The latter uses the [Engine](../../archived/decoded/smali/def/yz.smali)
default character path if no optional word dictionary has been installed.
The four frozen readable source files provide the exact
[first](../../archived/decoded/smali/def/zc.smali),
[second](../../archived/decoded/smali/def/zd.smali) and
[third](../../archived/decoded/smali/def/ze.smali) low-byte/high-bit tables and
[syllables](../../archived/decoded/smali/def/zf.smali); `U+3007` is
`LING`, the original `E^` syllable is preserved literally, and unmapped text remains unchanged. No optional phrase dictionary
or polyphonic override is inferred. The generated table covers the full
20,902-character source range `U+4E00–U+9FA5`; e.g. `重庆` follows the
original base `zhongqing` reading, not an unstated city dictionary.

Only the explicit local Classic debug profile, and only when all four
exact inputs are present, projects them through [the build-only JDK
reader](../../tools/build/PrepareDrawerPinyin.java). It pins each source
SHA-256, validates the source lengths, register-assigned syllable IDs
and byte ranges, and emits a reproducible 25,351-byte generated asset.
The in-app reader authenticates the exact generated digest
`07507c8bf0da50292a60608fe2a25dfba6372f5221311a24a35a6a1281695255`
before enabling it. No new payload or duplicate table is tracked. The
app-scoped asset hook keeps no activity, drawer titles or query state,
and loads once on an eligible Han alias request. Missing or unqualified
runtime data uses the existing platform ICU on API 29+ or written and untranslated Latin alias matching on API 27/28. The exact
profile keys, already filtered input, and native clear action are unchanged.

`python3 -B tests/analysis/run-original-drawer-pinyin-probe.py` validates
deterministic generation from the exact four inputs, refuses modified
input, and compares actual Java readings against independently decoded
records for the entire range. It exercises the launcher-patch ordering
and alias branches with the actual written-title matcher and visible drawer
catalog: exact identities across
two profiles, hidden and unavailable exclusions, normalized/subsequence
matches, punctuation, clear/reopen, and both phonetic fallback modes. Written
and alias results follow current drawer order. This is not
a native UI, installed build or timing benchmark. Android packaging, IME,
device clear and paired 2.7.6 remain **NOT_RUN**. In a disposable API 28
and modern emulator compare ordinary and qualified local Classic using
synthetic Han and mixed labels, exact-profile hidden controls, multiple
queries/clear/warm/cold reentry and rapid typing without content capture.
