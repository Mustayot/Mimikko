# Workspace scroll effect recovery

[Partial #14](https://github.com/Mustayot/Mimikko/issues/14) with [#12](https://github.com/Mustayot/Mimikko/issues/12) and [#33](https://github.com/Mustayot/Mimikko/issues/33). **M150 → M165 / K25 and K27.** PROVISIONAL L3 source recovery. L1 defaults UNKNOWN. L1, L3 and candidate Android NOT_RUN.

## Descriptor trace

| L3 source | Recovered behavior | Candidate |
| --- | --- | --- |
| `Ldef/axk;->abU()V`, `afc()V`, `afT()V`; `Ldef/bae;->amJ()Z` | The screen selects one effect and independently toggles effects on the assistant/character page. Read fallbacks are Classic (0) and false. Arrays pair labels with IDs in XML order, but `SparseArray.valueAt` enumerates ascending IDs | Overview → Desktop settings → Scroll settings. Same seven options, read defaults, immediate changed choice or Cancel; keep preferences local. The screen uses a native dialog/control, not a skin import |
| `Lcom/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace;->bs(Landroid/view/View;)V`, `amr()Z`, `amq()Z`, `bt(Landroid/view/View;)V` | Transform each page with `(scrollX + workspaceWidth / 2 − pageCenter) / pageWidth`. Normal Workspace only. Do not effect across service ID −1001; assistant/character ID 1000 checks the toggle | Preserves semantic identities via HomePages, not historic database IDs. Apply only during ordinary horizontal motion with no overview, switch, layout rebind, drag, All Apps pull or overlay. The measured workspace is enlarged for overview; visible-page gating uses the actual screen viewport at `scrollX + viewportOffsetX`, not the measured layout extent. Exclude service and temporary pages. If the companion toggle is off, a swipe involving that page keeps stock behavior |
| `Ldef/bae;->lT(I)Ldef/azt;` and `Ldef/azt;->bv(Landroid/view/View;)V` | Dispatch by effect ID. Renderer resets alpha, translation, rotation, scale and pivots during effect changes | WorkspacePageEffects captures the launcher-owned starting pose and restores it at an offscreen edge, settle, detached page, layout/overview transition or choice change. Before the existing All Apps/overlay controller writes translation or alpha, hand it back the unchanged pose; no scroll effect runs until launcher-owned translation and alpha settle. Preserve unrelated alpha, camera and geometry rather than hard-resetting another animation. API 28+ also restores an implicit pivot; API 27 restores its saved coordinates using public setters |
| `Lcom/android/launcher3/PagedView;->a(IIIZLandroid/animation/TimeInterpolator;)V`, `MimikkoWorkspace;->lZ()Z`, `ma()V`, `ams()V`, `PagedView$a;->getInterpolation(F)F` | Apply the selected easing and cap, `min(requested, GM)`, only when the effect has nonzero tension and no explicit interpolator. The quintic curve is used with zero tension | Bounce, Wheel and Rotate use their own curve and cap for eligible ordinary snaps. Stack declares 270 ms but its zero tension does not reach this cap. Keep immediate snaps, custom interpolators, overview and other exclusions stock. The independent Fast page override still applies when explicitly enabled |

## Settings return and independent switches

[verified, L3 static] [ScrollSettingFragment](../../reference/source/def/ScrollSettingFragment.java)
and [axk](../../archived/decoded/smali_classes3/def/axk.smali) pair array r with s before
ordering by numeric key. The first row shows title, summary and current value; selecting
the same effect leaves the dialog open. The second is a whole-row toggle, not another
effect selector. [PreferenceItem](../../reference/source/def/PreferenceItem.java) and
[TwoStatePreferenceItem](../../reference/source/def/TwoStatePreferenceItem.java) put
the control after the text. The original 20 dp hq/hr vectors sit in the kg slot.
[DrawerSettingFragment](../../reference/source/def/DrawerSettingFragment.java)
also retains the current choice, but indexes the 3/4/5 column list separately.

[provisional] Local settings art stages hq/hr only through the existing checked debug
overlay. The ordinary build has no blank icon gutter. The system switch mirrors the
row state, does not restore view state and is not a second preference writer.
M162 and M165 dismiss a stale picker without overwriting newer preferences. The
[host checks](../../tests/ci/test_layout_choices.py) exercise real callbacks with
disposable UI and preference doubles. Android dialog focus, switch gestures, skin,
TalkBack, rotation, actual Home return and paired official 2.7.6 are NOT_RUN.

### Shared native M162/M165 choice panel

[Verified, L3 static] Both settings fragments call the original
`PromptDialog` single-choice builder. Its controller
[`bga`](../../archived/decoded/smali_classes3/def/bga.smali) loads the
293dp [kk container](../../archived/decoded/res/layout/kk.xml), 17sp
[kt title](../../archived/decoded/res/layout/kt.xml), 10dp top and divider-free
[ko list](../../archived/decoded/res/layout/ko.xml), 14sp
[ks leading checked row](../../archived/decoded/res/layout/ks.xml) and
[kj footer](../../archived/decoded/res/layout/kj.xml) with only Cancel
visible for these two callers. The open row reflects the committed setting.

[Provisional] Both maintained routes now use that native hierarchy instead of
Android's generic choice display. They retain the same owner, option labels,
values, current-choice no-op and immediate changed-choice commit. Cancel and
Back write nothing. Existing stale-write and detach guards remain. The panel
can shrink on narrow displays; labels wrap, its list scrolls, and rows and
Cancel retain a 48dp minimum target. The platform checked indicator and local
surface and Cancel colors are not the original skin.

The [focused host checks](../../tests/ci/test_layout_choices.py) compare the
actual XML to its L3 layout and run 5,501 owner/route assertions covering
M162 width, exact count and checked item, Cancel, system-style dismissal,
invalid and delayed callbacks, and all M165 effect pairs with both existing
flags. Android sizing, RTL, accessibility and official 2.7.6 appearance
remain **NOT_RUN**. No rendering, stored keys or value order were changed.

### Finish a live Drawer or Scroll settings choice

The L3 [drawer callback](../../reference/source/def/DrawerSettingFragment.java)
and [scroll callback](../../reference/source/def/ScrollSettingFragment.java)
change the named setting only after a different choice in its own dialog.
The maintained M162 and M165 routes keep the three drawer counts, seven
effects, independent companion toggle, and immediate changed-choice writes.
Already selected, Cancel and Android Back still make no write; no new
preferences, UI art or navigation were added.

Each visible settings visit owns its native picker. Pause and row detach
retire it, and a list callback requires that exact dialog's attached,
focused list. A rejected covered click restores its prior checked mark.
After resume each row reads its stored value again. A changed companion
setting is read back rather than optimistically painting the requested
mark. A covered or stale displayed companion switch makes no write. A
failed save leaves the accepted values alone or re-reads the latest
stored values, shows local failure feedback and does not retry or leave
Settings. Other uses of the shared picker keep their existing owner.

On exact merged `25c07a30`, the actual native M162 callback saved a queued
five-column selection while its dialog lost focus, and an injected store
failure escaped the real M165 click handler. Both fail on the old sources
and pass with the fix. The
[host suite](../../tests/ci/test_layout_choices.py) retains the 3/4/5 and
7-effect matrix, covers pause/return, failed and stale choices, exact
current selection and unrelated Notes behavior. AAPT2 and actual API 35
sources build; installed Android and paired 2.7.6 remain **NOT_RUN**.

Candidate-only Android retest: use the supported offline first-run
fixture and **Use Home offline** from the final Preparation screen.
Open ordinary Home Overview, then Desktop settings → Drawer layout.
Compare the saved 4-column row and checked value, cover the dialog with
the notification shade (no selection should be made), close it with
Back, then choose 3. Return to Home, open Apps and inspect one populated
section's row count. Reopen Drawer layout to confirm 3, then choose 5
and repeat. Separately choose Fade in Scroll settings, toggle the
independent character-page switch and return to swipe between ordinary
Home pages. Cover and resume Settings while a dialog is open; only a
fresh focused choice may write. Cold-reopen and check both saved rows.
Do not infer role-page effects without a qualified character or
write a fixture receipt to enter the official app.

### Apply the independent switch to the bound companion page

The original [MimikkoWorkspace.amr/bs/ma](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java#L292-L341) consults the independent switch for visible companion ID 1000, both before applying a visual transform and when selecting snap tension. In the maintained app, only the current Launcher bind tells the effects controller whether that companion is the legacy page 0 or the typed 1000 page. Typed structural Home 0, a parked and unbound companion, and a legitimate unclaimed legacy ordinary page 1000 are not treated as companion endpoints. Services, temporary pages and unchanged launcher motion owners remain excluded.

On the previous build a typed 1000 swipe with the switch OFF changed both participating page poses and still selected the custom snap. The [native-controller host controls](../../tests/ci/test_workspace_companion_scroll.py) verify the corrected draw/snap and preserved pose on both topologies, both motion directions, switch changes and a role bind change. No preference, layout, role content or rendering path is changed. Installed Android visual and timing comparisons with official 2.7.6 remain NOT_RUN.

## Recoverable effect math

| ID, label | L3 method owner for `a(FLandroid/view/View;)V` | Effect |
| --- | --- | --- |
| 0 Classic | `Ldef/azu;` | Unmodified motion |
| 1 Bounce | `Ldef/baa;` | No page transform; 1.3 tension, 400 ms cap |
| 2 Fade | `Ldef/azv;` | For magnitude up to 1, alpha is `0.3 + 0.7 × (1 − abs(progress))` |
| 3 Wheel | `Ldef/baf;` | Bottom-center pivot, `−30 × progress` planar degrees, 1280 dp camera; 1.3 tension, 300 ms cap |
| 4 Cube | `Ldef/azw;` | Hinge at the physical edge facing the direction of motion, `−90 × progress` vertical rotation |
| 7 Stack | `Ldef/bad;` | Positive progress below 1 only; alpha `1 − progress`, scale `0.6 + 0.4 × alpha`, X offset responds to scale |
| 8 Rotate | `Ldef/bac;` | Center pivot, translation `pageWidth × progress`, alpha `1 − abs(progress)`, `−90 × progress` vertical rotation; 1.3 tension, 330 ms cap |

Cube and Rotate use the L3 display-density camera formula. Verify actual viewport and rendering rather than treating formulas as visual acceptance. The candidate uses the stock launcher render layer, status bar, overscroll geometry and accessibility system. The timing and viewport positions in this table are source behavior, not Android measurements.

## Validation and replay

- [Trajectory/eligibility tests](../../app/src/test/java/com/android/launcher3/WorkspaceMotionTest.java): seven host tests cover exact effect IDs, both progress signs, nominal caps and short requests, overshoot and endpoints, all transform families and offscreen/settled identity.
- JDK 21 host Android doubles compiled the real settings and page effect classes plus the staged Workspace dispatch/duration/gating methods. Seven cases cover default, chooser cancel/no-op, persisted reopen and toggle; actual controller draw and reset including prior alpha, camera and pivot; companion/service/overview exclusion; target duration, immediate and explicit interpolator precedence; and an in-flight Home swipe yielding to a vertical All Apps pull, remaining suppressed through the return, then restoring ordinary motion after settle. Overlay X/alpha takes ownership through the same existing setter. In the enlarged-workspace control (2,000-unit measured width, 400-unit viewport), the earlier predicate selected offscreen special pages and suppressed visible effects (three failures). The fixed controller matches compact and oversized workspace poses in both physical page directions and still excludes a visible service page. This is not a real Android UI/rendering run.
- Repeat from Overview → Desktop settings → Scroll settings on an isolated API 27 and current image. Inspect slow swipes, flings, reversed/canceled movement, snap to the same page and snap across multiple pages. Compare regular → regular separately from entering/exiting service and companion with its switch on/off. Check clean resumption after rotation, background, cold reopen, overview and widget drag. Sample centered, half-travel and beyond-edge frames on two display widths/densities; time complete snaps against requested duration. Record remaining native differences in separate L1 and L3 passes.

## Sources

- [Settings fragment](../../archived/decoded/smali_classes3/def/axk.smali), [indexed Java](../../reference/source/def/ScrollSettingFragment.java), [selector](../../archived/decoded/smali_classes3/def/bae.smali), [workspace application](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.smali).
- `archived/decoded/smali_classes3/def/`: `azt.smali`, `azu.smali`, `baa.smali`, `azv.smali`, `baf.smali`, `azw.smali`, `bad.smali`, `bac.smali`. `archived/decoded/smali/com/android/launcher3/`: `PagedView.smali` and `PagedView$a.smali`.
- `archived/decoded/res/values/arrays.xml` entries `r` and `s`; `strings.xml` aliases `a5a`, `a5c`, `a5d`, `a9r`, `aau` through `ab0`. Android [View API 27→28](https://developer.android.com/sdk/api_diff/28/changes/android.view.View) for pivot reset support.
