# P6 Old Quick Menu recovery

The six-slot Old experience is separate from the New four-column pool. This
recovery does not infer a new Home gesture or qualify 2.7.6 behavior.

- The L3 QuickMenuAdapter fixes the row count at six. QuickMenuUtils restores the
  default wallpaper, schedule, yunyinyue, bilibili, qq and settings order from
  [the Old catalog](../../archived/decoded/res/xml/x.xml). The candidate keeps
  those slots, including unavailable placeholders, instead of listing the full
  installed drawer. Catalog IDs and package aliases are data, not intent input.
- L3 QuickMenuContainer opens a replacement pool for one row, saves to that
  position and closes the pool before the menu. The maintained Old row supports
  a left swipe to expose the physical-right Replace action; its explicit focusable
  button remains available without swiping. Back closes the replacement pool without another write and keeps any choice
  already settled on touch. The underlying Old menu stays open. Explicit replacements
  save the current-profile exact component; replacements are revalidated.
- The supported non-app paths are the maintained duty roster, Android
  System settings, My Assistant and the first-slot [Wallpaper library](wallpaper-local-slots.md#home-shortcuts).
  Catalog apps are eligible only when unambiguous and visible in the current
  profile; each launch requires a fresh exact check. A missing explicitly
  configured app does not expose its former label.
- M167 reads the same six slots with no Replace, launch or long-press operation.
  The New menu, New preferences and existing P6 vertical gestures are unchanged.

The host probe checks the original defaults, stable replacement and cold reopen,
alias deduplication, ambiguity, stale choices and hidden app guards. Its wiring
checks are source-level. Native Android focus, Back and visual comparison with
official 2.7.6 were not run. The focusable Replace fallback, current candidate pool and local icons are provisional.

## Old live, replacement and preview chrome

[verified, L3 static] [i8](../../archived/decoded/res/layout/i8.xml) centers the
list and places the replacement pool on the end side. [gm](../../archived/decoded/res/layout/gm.xml)
has a 200dp face, 48dp replacement region, icon inset and circular plate;
[gn](../../archived/decoded/res/layout/gn.xml) uses the same plate for the
replacement candidates. The adapter distinguishes 56dp live/52dp preview
images and 8dp/4dp vertical insets. The included lineage's SwipeLayout
defaults to its physical right edge, and the [pool owner](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer.java#L238-L264)
enter animation is 200ms. Original labels and archived resources do not
authorize new external app routes.

[provisional] A single horizontal left swipe on the row face exposes the
right-side action. A tap, vertically dominant scroll, cancellation, extra
pointer, below-threshold release or old window does not reveal a new action.
There is no write or launch on swipe release. Over-slop drags which do not
own a reveal and multi-finger input send CANCEL to the actual pressed row
control before discarding the remaining touch stream. This includes the final
uncaptured UP crossing touch slop after all earlier MOVE samples stayed inside
it; that UP can neither click nor acquire a reveal. An UP still inside or on
the slop boundary remains a tap. The Old window cancels
before Android can split a second pointer across rows. Clean next taps and
the ordinary keyboard/accessibility action remain separate. Users can activate the existing
explicit action without swiping. Back clears a revealed row; canceling the
actual picker preserves the saved position, and selecting a visible allowed
replacement changes exactly that slot. The maintained picker opens
toward the logical end and preserves inherited focus and slot ownership.
The ordinary build keeps already visible installed icons or native fallbacks. The explicit local Classic profile now uses [the original Old catalog marks](#six-slot-catalog-faces-and-replacement-return). The static preview shares the row geometry without interactive content. Old is a solid dark surface, not a
snapshot of the desktop. Touch browsing now follows the [replacement wheel](#old-replacement-wheel); the optional original marks do not restore the live desktop backdrop or pointer artwork.
Swipe motion on Android remains untested. Native timing, keyboard/TalkBack and paired 2.7.6 are NOT_RUN.

## My Assistant in Old

[PROVISIONAL #12/#33] The original [Old catalog](../../archived/decoded/res/xml/x.xml)
maps `my_servant` to `/servant/my`. [QuickMenuUtils](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f.java)
restores the saved IDs or six defaults, then excludes current entries from the
replacement pool. My Assistant is optional, not a seventh row or an app alias.
The maintained picker can replace any one slot, keeping New preferences separate.
Launch closes Old and uses [the same private M123 handoff as New](shortcut-pool-recovery.md#original-local-tools-in-new).
It rechecks the saved row after the original Workspace page regains focus.
A changed row cannot launch either My Assistant or its replacement.

The Old and local-tools host probes cover all six positions, saved order,
foreign ownership, launch after focus, retirement and replacement before
focus. On disposable Android, select Old, cancel Replace, replace the Duty
Roster with My Assistant and reopen. Check the settings preview, launch,
Back from settings to My Assistant to Home, then restore the Duty Roster.
Check the other five slots and New after restart. Android and paired 2.7.6
remain NOT_RUN. No change to original content loading or media capabilities.

## Old replacement wheel

[Verified, L3 static] [QuickMenuContainer](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer.java)
aligns the side pool to the chosen slot, using the midpoint of the repeating
[adapter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e.java)
and the current item's position. The [catalog](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/f.java)
excludes all six current entries, so that initial position wraps to the last
remaining choice. [QuickMenuPoolView](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuPoolView.java)
fades rows with distance from the slot and snaps the nearest row when scrolling
stops. Its callback can persist a new choice during settling.

[Provisional] In Old → Replace, the [ordinary touch pool](../../app/src/main/java/com/android/launcher3/OldQuickMenuWheel.java)
repeats existing eligible choices in both directions. It tracks the chosen
slot's vertical position, clamped to the available panel, fades off-line
rows and settles on the nearest row. A bounded virtual list recenters at
the same candidate after a fling rather than exposing billions of entries.
Empty and single-choice pools do not loop. Keyboard and enabled accessibility
services retain their single-pass tap-to-apply choices. In the touch wheel,
an off-line row at the end of a user scroll applies to the edited slot when
its snap is requested, without closing the pool or waiting for the animation.
Further distinct scrolls can change that same slot; the pool retains its displayed
choices while revalidating each target and the current saved record at apply.
Initial layout, resize, aligned idle, programmatic snapping and gestures
canceled before settling do not write. Back closes the pool without undoing an
already settled choice. No change to catalog eligibility, launch behavior or the static
M167 preview. Original pointer artwork and pixel-identical dialog placement
are not implemented here.

[Verified, host] `tests/ci/test_old_quick_menu_wheel.py` exercises the real
wheel against list/row doubles, including both wrap directions, focus fade,
snap, resize, edge recovery, settled replacement preserved across Back and cold read,
canceled or already aligned input, repeated selection and revoked ownership. The existing Old menu
probe covers exact replacement, stale candidates and reopen. On Android,
open Replace for the first and last slots, fling across the boundary,
cancel, replace, cold reopen and compare keyboard/TalkBack separately.
Installed Android, native scroll physics and paired 2.7.6: **NOT_RUN**.

## Same-window replacement and return

[Verified, L3 static] The [i8 shell](../../archived/decoded/res/layout/i8.xml)
places the pool in the same menu as the six-slot recycler.
[QuickMenuContainer.a and akv](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/QuickMenuContainer.java)
keep those rows, hide captions while editing and translate the side
pool over 200 ms. Back retires the pool first, without leaving Old.

[Provisional] Old → Replace binds the existing list and exact-slot
selection to a logical-end side panel in the live menu, rather than a
second Android dialog. The icons remain underneath, but the covered
rows cannot receive input or keyboard/accessibility focus. Back,
Cancel or the in-window scrim close just the replacement; a later Back
still closes Old. A real outside touch delivered to the window follows
Android's existing [close decision](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-15.0.0_r1/core/java/android/view/Window.java),
including coordinate release on newer Android and coordinate press in
[older versions](https://github.com/aosp-mirror/platform_frameworks_base/blob/android-8.1.0_r1/core/java/android/view/Window.java).
While Replace owns the touch, only the pool closes; without a pool the same
native path still cancels Old. An outer or retired stream cannot click the
underlying rows or a subsequently opened pool. Opening Replace with the
keyboard or accessibility also cancels any existing press on the still
attached Old rows. Closing Replace does not restore that press; a fresh
touch is required. Native teardown retires the panel immediately and an
earlier exit callback cannot affect a newer panel. The side list
fills the existing measured menu without resizing the six-row scene;
changing that scene's size retires the anchored pool. Accepted wheel
settles are still committed once per exact replacement and are not
undone by Back; keyboard and accessibility still get the finite list.
Opening and closing use the source 200 ms when animations are enabled.
Narrow layouts, native accessibility controls and local colors are
maintained adaptations. No catalog, persistence, output artwork, app
launch or permission changes.

The host runs the actual panel and extracted dialog methods with synthetic
Android owners. It checks focus suppression/return, late retirement,
reduced motion, empty pool and separate menu Back. Its native-window
model covers standalone outside, legacy coordinate DOWN, newer
coordinate UP, stale touch delivery, child cancellation before release,
a held Old row across the non-touch Replace/Back round trip, and fresh
scrim, row and no-pool input. The old route fails the same-window
contract; the first inline implementation still closed the whole menu
on standalone outside. Installed Android touch, size, focus and motion,
and paired official 2.7.6 remain **NOT_RUN**.

## Six-slot catalog faces and replacement return

[Verified L3] The [live / M167 preview adapter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/a.java) and [pool adapter](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/quickmenu/e.java) read each row's **Old** symbol and label from [x.xml](../../archived/decoded/res/xml/x.xml), not the active launcher icon pack or the similarly named New tile. The 38 catalog marks each resolve to a separate 132×132 PNG. Live/preview use [gm](../../archived/decoded/res/layout/gm.xml); replacement uses [gn](../../archived/decoded/res/layout/gn.xml). Both use a dark mark on a double translucent white plate. Starting replacement calls `dM(true)`, which hides the underlying captions without removing the icons. Both pool exit paths call `dM(false)`.

[Provisional] The local Classic debug build stages only the [38 pinned original inputs](../../app/old-quick-menu-art.tsv) using the existing isolated build path. No image is added a second time to the repository. The ordinary build keeps its existing fallback icons. Both use the recovered plate, slot vs. pool spacing, Chinese catalog labels, and caption hide/return. The focused or touched picker remains the only active choice surface. A wheel selection updates its underlying slot icon with the six captions still hidden. On return, all six rebind from current visible rows, so losing an explicitly selected app cannot expose its former name or mark. Public default placeholders remain named and unlaunchable; launch authorization, reordering, preference writes and access to installed packages did not change. Large-text wrapping, explicit accessible Replace, non-Chinese fallback labels and the solid backdrop remain adaptations.

Host controls: `python3 -B tests/analysis/run-old-quick-menu-probe.py` plus unittest discovery in `tests/ci` for `test_old_menu_catalog_face.py` and `test_old_quick_menu_*.py`. They check all 38 inputs against the donor catalog/digests, the actual caption methods against six row doubles, successive replacement while covered, return after source loss, stale owners, native touch callback doubles and noninteractive preview. No claim of installed APK, pixel, timing, TalkBack or paired official 2.7.6 parity.
