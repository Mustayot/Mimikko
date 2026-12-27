# P6 New shortcut pool

Provisional #12/#14 behavior from historical v19 (L3). Android and official 2.7.6 runtime are **NOT_RUN**. Old Quick menu remains its maintained labeled drawer list.

## Recovered contract

- [L3 shortcut/e](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.smali#L256-L282) loads an ordered private list of catalog IDs, using TextUtils.isEmpty to fall back to a 14-ID sequence for either absent or empty input. [Its reader](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.smali#L812-L895) resolves IDs in this sequence, not all installed applications. [Its catalog](../../archived/decoded/res/xml/y.xml) distinguishes app package aliases and named routes, and both one- and two-span items. The unit-span catalog is joined by the [ordinary two-cell Today Bangumi tile](new-shortcut-today-bangumi.md).
- [The capacity rule](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.smali#L118-L245) counts up to 16 occupied spans in four columns. [The edit container](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.smali#L486-L575) enters an editable mode separate from normal viewing. [Adapter mutations](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a.smali#L402-L470) and [removal](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a.smali#L1111-L1128) save the completed edit. The [drag callback](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer%24a.smali#L408-L453) saves only when reordering has changed data and returns to idle. The archived implementation persists IDs via [e.f](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.smali#L1095-L1160).
- The candidate derives 54 one-span package-alias records and the supported local destinations below. This does not claim M150's exact settings hierarchy. Unrecovered routes do not become placeholders. [Broadcast](new-shortcut-broadcast.md) is the separate fixed original user-initiated public link. Installed titles and icons come from Android's visible launcher entries.

## Maintained behavior and limits

New projects the ordered catalog onto visible, enabled exact Android components. An original default alias resolves in the current profile only when it identifies one activity; no guess if ambiguous. The editor can explicitly choose an exact visible component and profile. Tapping Edit shortcuts or long-pressing a tile enters the editor. The [inline pool](new-shortcut-draft-recovery.md) stages a slot addition or replacement. Back or OK applies the preview; Cancel discards it. A visible slot also has a separate Replace action that can change its catalog ID in place, including at capacity; this preserves the recovered replacement rule in the unit-span subset, not the original drag chrome. The editor lays visible slots out in four columns. A long press previews direct reorder, and a released drag commits once. Select a tile to reach the existing accessible Up, Down, Replace and Remove actions. Completed operations save immediately, canceled pickers make no change, a choice labeled Add cannot replace a slot that became visible while the picker was open, and intentionally empty candidate preferences stay empty on reopen (a deliberate difference from the L3 fallback). The editor shows only a count for unavailable slots and lets the user explicitly release them, after confirmation; ordinary browsing/editing retains them, as does a confirmation if the slot has since returned. Temporarily unavailable choices keep their position but their titles and icons are not shown; every click rechecks its exact shown target and launchability. A missing, hidden, disabled, ambiguous or changed selection never opens some other app. No legacy preferences, APK data or vendor art was imported; the fixed Broadcast destination is the only original URL in this catalog, not text loaded from imported preferences.

Touch ownership and short-motion qualification stay under #39; New app tiles use #67's measured timing, label and accessible-name rules. The editor restores the L3 logical four-direction reorder for supported tiles, not the original full pool chrome. [Drag and persistence checks](#direct-drag-in-edit-mode) qualify this separately. The edit cue below is reproduced from its native rotation; no multi-span news/banner, original mode-transition animation, original gallery or licensed skin is claimed. Compare actual devices with unavailable/reappearing apps, multiple profiles, Back, repeated save/launch, font scale, and cancellation before accepting official fidelity.

## Last configured shortcut in the New editor

The [L3 edit-mode delete handler](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.java)
shows the minimum-item notice instead of removing when the adapter has two or fewer rows.
The [adapter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a.java)
adds a virtual Add row below 16 spans: one real configured shortcut plus Add is protected.
The [catalog reader](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.java)
resolves saved IDs against its catalog, not just installed activities. This is an edit-time
guard, not an instruction to seed defaults into an existing empty choice.

On the maintained single-span route, the tile's remove mark and accessible Remove action
now keep the last configured item and show the notice. Both recheck the exact shown target
and current saved order before writing. Unavailable stored slots keep their identities and count;
the separate explicitly confirmed release of unavailable entries is unchanged. No app list is exposed.
The [host journey](../../tests/analysis/run-shortcut-local-tools-probe.py) checks deletion from two,
repeated/stale attempts, a new pool reading the same store, unavailable slots and retained empty orders.
On the predecessor the last valid shortcut disappeared. Android interaction, actual preferences after a
process restart, and comparison with official 2.7.6 are **NOT_RUN**.

## Original local tools in New

The local catalog follows the [archived XML order](../../archived/decoded/res/xml/y.xml)
among supported entries, separate from the original preset/default sequence
in [shortcut/e](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.java).
[Wallpaper](wallpaper-local-slots.md#home-shortcuts) is the first supported
one-cell default, before Schedule. Saved choices still take precedence.
The one-cell optional Bangumi tile (`bangumi`) opens the native All/Following center (M145) in the current task, with its existing offline search/history (M146) and Back behavior. It is not a fresh-install default and does not expose the Old picker. The separate two-cell Today card is the source-backed first default in New only. The host checks cover pin, cold menu reconstruction, exact destination, and rejection after removal; actual Android launch/return, remote listings and official parity remain unverified.
Eye Comfort (`eyeshield`) is a one-cell selectable option, not a new
default. It opens the existing private Eye Comfort activity panel, the
local destination of `/eys_shield/settings`. Schedule (`schedule`) keeps
its stored ID and original default slot; `/schedule/alltasks` reaches the
existing Duty Roster, not the Planner start screen. Desktop Settings
(`shouer_settings`) keeps its separate root and original picker position.
My Assistant (`my_servant`) follows Desktop Settings in the original picker.
The unit-span `/servant/my` item is **not** one of the fourteen defaults.
It opens the same offline My Assistant → M123 settings as P9, not guest
Mine or a second settings/playback implementation. No unavailable remote
shortcuts, wide tiles, provider, wardrobe or account behavior is added.

Pick Eye Comfort from **New → Edit shortcuts → Add** and confirm, or
Cancel to keep the old menu unchanged. The tile can move or be removed
under the existing edit rules. A successful launch closes the New menu,
then ordinary Back from the tool returns to Home; reopening shows the
same configured order. A missing or stale tile action keeps the current
menu and reports unavailable without a fallback. These actions share
the actual settings, palette and roster state, not a copy in the menu.

For **My Assistant**, the user can Add, Cancel, reorder or remove the
existing local shortcut identity. A click from the current New window
closes New and waits for the same Workspace page to regain focus. The
handoff rechecks the pinned identity, native desktop readiness and page
ownership before using the existing dialog. An obsolete request is
withdrawn on pause/rebind or owner replacement. Back from settings
returns to its Assistant dialog, then Back returns to Home. Reopening
New preserves the saved order. As on P9, the ordinary dialog offers no
provider or wardrobe destinations.

**Evidence:** `test_shortcut_presets_catalog.py`, the existing New draft
and native Back probes, and
`python3 -B tests/analysis/run-shortcut-local-tools-probe.py` exercise
source order, real stored pool choices and actual launcher/UI dispatch
and focus-handoff methods with host doubles. They cover rapid
replacement, a foreign window, a changed page or selection, pause or
rebind, and unavailable presentation. M123 itself is unchanged. Installed Android, settings/tint persistence
through this route, and paired official parity remain **NOT_RUN**.
Use a disposable profile to confirm Add/Cancel, cold order, Eye Comfort
Back and default Schedule routing.

Separately, the original Overview guides [J/K](../../archived/decoded/smali_classes3/def/azo.smali)
require a current [OVERVIEW task](../../reference/source/com/mimikko/mimikkoui/task/TaskType.java),
not merely a first Add or first Set as Home. The
[task manager](../../reference/source/com/mimikko/mimikkoui/task/b.java)
checks its exact next step and absence of an existing mask; ordinary Home
does not automatically admit this task. This P6 work adds no tutorial or
trigger to those native Overview actions.

## Direct drag in edit mode

[verified, L3 static] `ShortcutMenuContainer$a.getMovementFlags` (44–82) admits editable item types and sets flag `0x33`: up, down and logical start/end, without swipe-to-remove. `isLongPressDragEnabled` (85–109) depends on the adapter's edit state. `onMove` (112–245) walks adjacent swaps in the direction of travel rather than swapping only the endpoints; it guards the special tile and checks occupied-span capacity. `onSelectedChanged` (408–458) saves the changed adapter order on return to idle through `a.akJ` (616–671).

[inferred, candidate] The existing New shortcut editor uses the pinned RecyclerView with four columns and logical start/end drag. Only visible exact targets can appear in the grid. Moves are a private preview; a single-pointer release can commit a changed order once after the current saved pins and visible exact targets are rechecked. An unavailable slot stays at its original position, without a label or icon. A cancel, multi-touch stream, detach, re-entry, backtrack or stale target cannot commit the old preview. A no-release idle is treated as cancellation rather than accepting every L3 idle transition. The editor sees additional pointers before dispatch can split them between the grid and its siblings. A retired v7 helper clears its selection before detach, and its old queued frames cannot see the new helper on a reattached grid. Move arrows remain available without a drag gesture; opening an editor tile does not launch its app. The read-only shortcut view, opening gesture, animation and local routing are unchanged.


[provisional] The donor `onMove` adds or removes the virtual Add cell as the
preview crosses the 16-cell limit. Two-cell shortcuts can create or remove
an entire row gap. The maintained editor updates the Add tile in the same
accepted move using the full saved slot order, including invisible pins.
A different 17-cell order is invalid and sends no adapter update. If the
saved order already overflowed, a drag can return to exactly that order
without saving it again or offering Add. Add is not a drag target and cannot
act during the preview or until the authoritative rebind.
Cancel leaves the last notified preview inert until that rebind, avoiding
an unreported change to the RecyclerView count. Only the existing changed
single-pointer drop can save a new order.

The [focused host probe](../../tests/ci/test_shortcut_drag_capacity.py) uses
the actual drag, adapter count and selection code: 15→16→15 in one drag,
16→15, rejection of a new 17-cell order, unchanged release after returning
to the saved 17-cell order, reserved invisible slots, retired targets and
release versus cancellation. The prior source failed the first Add removal.
Installed Android and paired official observations are NOT_RUN.

[verified, host] Java unit and synthetic editor checks cover traversal, one-save release, committed reopen, canceled detach and rotation, unchanged placement of unavailable slots, exact component/profile changes and accessible arrow action. [unverified] Native physical and emulator touch, TalkBack, RTL, large type and paired 2.7.6 parity NOT_RUN. M46 replay does not exercise the shortcut editor. Old chrome, unavailable vendor art and multi-span catalog tiles remain outside this slice.

## New tile presentation

[verified, L3 static] The adapter's `item_shortcut_menu_1x1` is [h6](../../archived/decoded/res/layout/h6.xml):
72 dp tile, 67 dp colored plate, 5 dp top/end inset, 10 sp one-line label, and
[b0](../../archived/decoded/res/drawable/b0.xml)'s 10 dp corners. The [v21 layout](../../archived/decoded/res/layout-v21/h6.xml)
uses [100 ms press opacity](../../archived/decoded/res/animator/s.xml); only the inner plate
animates so it cannot overwrite the outer menu transition. The adapter applies
catalog color and 11 dp top icon inset while names are hidden. [xml/y](../../archived/decoded/res/xml/y.xml)
supplies 59 supported labels and dark/light label flags.
[PROVISIONAL] The New menu, read-only Settings preview, editor and picker share this presentation.
Ordinary builds retain the installed app or local tool icons, profile badges
and accessible target names even when the short label is hidden. Chinese
current-profile catalog labels use source spelling; other labels are unchanged.
There is no change to placement data or action ownership. Installed/paired NOT_RUN.
The editor adds the donor's 26 dp remove shortcut alongside the existing
accessible movement and removal actions; pressing remove cannot start a drag.
The add tile uses the separate h5 plate and does not render an app label. Its
accessible name remains Add. The catalog still stages choices behind the owned
preview and explicit apply/cancel; no tile there directly launches an app.
The [local Classic adapter](../../app/local-shortcut-art.gradle) resolves the
59 existing `drawable-xxhdpi` PNGs directly from the frozen `xml/y` references
and the h5 Add/h6 Remove vectors by exact SHA-256. It stages these only with
the existing offline `-PlocalClassic=true :app:assembleDebug` profile,
without copying image bytes into maintained source. Ordinary builds retain the
same geometry, colors and actions but use the installed or framework icons.
Other profile rows retain Android's profile-aware icons and labels in both modes.
## New shortcut normal window

[Verified, L3 static] [ShortcutMenuContainer](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.java)
inflates [i9](../../archived/decoded/res/layout/i9.xml): a 308 × 308 dp centered four-column grid and mask color `ah` (#99000000). Its 5 dp item decoration assigns half the rounded pixel distance to each side. The center settings glyph is invisible in normal mode (`akM/akW`) and only opens M167 from edit mode (`akS`); it is not a normal-mode shortcut. A blank touch runs `akQ`, which dismisses normal mode.

[PROVISIONAL] The existing New Quick Menu owner now displays that board at ordinary window sizes over the local modal dim. Narrow or short windows reduce the square within the available area; exceptionally narrow widths use fewer columns and scroll instead of claiming four usable touch targets. A separate accessible Edit button below the board is an adaptation for keyboard users and empty boards; long press, tile launch, outside dismissal and Back keep their existing routes. Entering Edit removes this layer and restores the previous window sizing and mask, keeping the existing editor and owned Settings return. Switching to Old restores its previous layout rather than adding this chrome. No wallpaper read, screenshot or blur; original pool backdrop, pixel-glyph parity and unavailable multi-span remote tiles remain NOT_IMPLEMENTED. Android event/rendering and paired 2.7.6 comparison are NOT_RUN.


[Verified, host] Three focused groups checked static donor linkage, the actual modal against synthetic window and view owners, normal square and narrow/short-window fitting, Edit and backdrop delivery, loss of focus, retiring the overlay, and restoring the prior native window. Both existing Old Quick Menu groups passed unchanged. The two production modal/layout classes compile against Android SDK 35. This does not establish installed window/input behavior or paired rendering.


## First-use help in the New menu

The [L3 container](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.java)
separates the ordinary long-press hint (akX) from the editor's rearrange/replace tip (akY, akR).
Entering Edit (akN) retires the first hint. Only the second hint's close affordance retires the second.
The [source preferences](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.java)
OR independent bits 1 and 2. The [i9 layout](../../archived/decoded/res/layout/i9.xml) supplies the
13 sp captions and a separate close target for the editor hint. This is static v19 evidence, not a
paired official interaction.

The ordinary New menu displays the hint above the retained accessible Edit button only when
there is a tile to long-press and room for a usable row. Reading it, resizing, opening Old or
viewing the Settings preview does not write. Entering the focused New editor retires that prompt,
not its independent help below the edit grid. That help explains dragging to reorder and tapping
to replace; its Dismiss tip action affects only help, not any shortcut, draft or order. The two
flags are stored in local reconstruction preferences. The normal long-press hint remains static;
the accessible buttons and exact hint styling and spacing remain adaptations.

The [original Edit entry](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.java#L323-L337)
starts the editable children and [arrange row](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.java#L471-L515)
using the same [source rotation](../../archived/decoded/res/anim/ai.xml): −2° to 2° about
the center in 180 ms, reversing continuously. The [maintained owner](../../app/src/main/java/com/android/launcher3/ShortcutEditMotion.java)
runs that cue for current laid-out mode-2 tiles and the still-visible arrange hint. The normal
board, Old menu, Settings preview and mode-3 choice surface do not inherit it. A touch stream,
covered or detached editor, or Android's reduced-motion setting leaves the controls still.
Entering a picker or leaving Edit stops only its own animations; a currently bound rival
animation and the existing native drag, launch and preference owners are unchanged. This
adds no art or new hint, and reading or seeing motion never writes a preference.

The [exact host probe](../../tests/ci/test_shortcut_edit_motion.py) first reproduced that
the maintained Edit did not start either original cue. It now checks the source rotation
and real editor input/animation bodies, including focus, existing animations, recycled
views, reduced motion and teardown. Installed position, timing and paired official
2.7.6 remain **NOT_RUN**. The existing device fixture only creates a folder from the
ordinary drawer and does not drive this New Quick Menu edit journey.

[Host checks](../../tests/ci/test_shortcut_edit_tips.py) compile the actual menu entry, editor
dismissal and preference branches. They cover two new owners reading the same store, unfocused or
covered routes, malformed private flags, repeat clicks, exact Chinese label resolution and Old.
The [window checks](../../tests/ci/test_new_shortcut_modal.py) exercise the actual normal modal,
withdrawing the caption on a short window and restoring it before it is consumed. On-device UI,
process-cold disk writes, TalkBack and comparison against 2.7.6 remain **NOT_RUN**.
