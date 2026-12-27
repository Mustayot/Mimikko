# M163: Apply Home icon sizing to the dock

**PROVISIONAL #12/#14.** In ordinary Home, open Desktop settings → Icon
layout → App icon size. Changing that existing value then returning to Home
also applies it to the saved dock app shortcuts and the real All Apps mark.
A cold Home builds them from the same committed value.

## Donor and boundary

[L3 DeviceProfile](../../reference/source/com/android/launcher3/k.java)
applies the stored K45 fraction to `vy` before workspace fitting.
[BubbleTextView](../../reference/source/com/android/launcher3/BubbleTextView.java)
uses that icon size in normal workspace icon display.
[Hotseat.iz](../../reference/source/com/android/launcher3/Hotseat.java)
applies `vy` directly to the square All Apps top drawable while retaining
the real button. The L3 branch is source evidence, not a measurement of
installed 2.7.6 or a claim about dock folder preview sizes.

The maintained [real Hotseat and BubbleTextView](../../app/launcher3.patch)
read the same pair already loaded for Home recreation. The added dock
shortcut scope uses the measuring cell, not new coordinates. Its existing
hidden dock labels do not follow the K47 text-only slider. On drag or bind
to a normal desktop the existing visible label sizing applies again. The
[actual All Apps binder](../../app/src/main/java/com/android/launcher3/DockButton.java)
fits the selected drawable to its own laid-out width/height after padding
and reuses that drawable on layout changes; it does not reread or replace
selected artwork just to resize. Changing the drawer icon still uses the
existing exact-type chooser and same attached button. No new preference,
data, role, profile, placement, rank, title, touch target, click/hold,
widget, closed folder preview or app drawer change.

## Focused evidence

The [pinned method probe](../../tests/analysis/run-dock-sizing-probe.py)
runs the actual launcher settings-return and native BubbleTextView
measurement/target callback slices against Java View and lifecycle doubles.
Its old workspace-only scope fails the dock assertion, while the applied
candidate passes 15 controls: real rebind ownership, cold read, 75/125,
short and narrow cells, dock ↔ desktop, inherited folder/drawer scope,
independent labels and retired owners. The [existing ordinary mark
controls](../../tests/ci/test_ordinary_dock_chooser.py) now also invoke the
actual Hotseat bind expression and exercise fitting, exact artwork,
detachment, click and the cold-size selection (30 callbacks). The complete
maintained overlay applies and reverses against pinned Launcher3 source.
No native Gradle packaging, installed pixels/gestures, accessibility
or official 2.7.6 verification.

On a disposable Android profile, place an app on Home and one in the dock,
change only the icon scale at 75/100/125 and return, then change only
label size. Reopen cold, move an app between desktop and dock, switch
Drawer artwork and open/hold the unchanged button. Repeat on a narrow
or vertical hotseat. Keep paired 2.7.6 and accessibility logs separate.


## Closed Home and dock folders

**PROVISIONAL M163/K45 → P3.folder.** The
[L3 DeviceProfile](../../reference/source/com/android/launcher3/k.java#L209-L240)
sets the preview size `vG` from the scaled workspace icon `vy`.
[PreviewBackground](../../reference/source/com/android/launcher3/folder/f.java#L103-L119)
consumes that size. [FolderIcon](../../reference/source/com/android/launcher3/folder/FolderIcon.java#L162-L176)
places the existing title just below the same icon size and native gap.
[PreviewItemManager](../../reference/source/com/android/launcher3/folder/h.java#L74-L89)
uses `vy` for the full-icon end of folder creation or dissolution. The
[k.smali assignments](../../archived/decoded/smali/com/android/launcher3/k.smali#L1055-L1068)
and [h.smali endpoint](../../archived/decoded/smali/com/android/launcher3/folder/h.smali#L223-L257)
independently preserve both links. These are source observations, not an
installed result for 2.7.6.

The native Classic preview and caption offset now use the same already-held
M163 icon factor as ordinary Home. Both stay within the measured cell, after
leaving space for a visible title. The dock's native hidden title does not
reserve that space. Insets, physical 3 × 3 ranks, fill, visible title font,
enter/drop indices and any explicit legacy stack are unchanged. The size key
includes the computed preview, so a height-only resize or a dock/desktop move
cannot reuse stale item positions. Create and dissolve use the geometry of
the current drawn preview, not the next measure's pending size. The native
folder-creation alarm measures the actual destination folder layout before
it draws the Classic hover. It reuses one detached, unbound measurement
view during the drag, and releases it at drag end. Pending or replaced
targets do not allocate it. The same background hands off to the actual
folder with the same available square and offsets; the legacy hover
and native model and drop paths are unchanged. No titles, folder members,
positions or preferences are written by the measurement.

The [pinned folder probe](../../tests/analysis/run-closed-folder-preview-probe.py)
exercises the real preview/caption/cache/animation callbacks. Main
`456bf6c9` failed the 75% frame test (54px stayed 54px). The candidate
covers 40px and 67px on a 54px base, different width/height budgets, unchanged
width with changed artwork size, hidden dock title, return to a taller cell,
in-flight geometry, physical RTL and legacy paint. The canonical overlay,
pinned compiler and API35 resource/Java link are engineering evidence only.
On `816642d`, the native Home alarm and drop handed off a 67px square that
jumped to 36px when the measured, title-visible 90×60 cell prepared creation
at 125%. The fixed host path preserves 36px across that handoff and 60px in
the same height in the title-hidden dock. Padded and narrow cells, a
retargeted or repeated alarm, and the separate legacy path were also checked.
On `88d80fc`, the exact pinned Alarm queued for one occupied shortcut still
entered create mode after the pointer moved to another occupied shortcut on
the same page. The Classic alarm now owns only its exact active drag, source,
item, layout, coordinates and target. Retargeting retires it before the
queued callback; page removal and workspace rebind also retire it, even
while old children remain attached. The real queued and accessible direct
paths, cancel/detach and valid post-configuration creation are checked on
the host. The legacy alarm is unchanged.

**Candidate Android retest (NOT_RUN):** On the existing disposable offline
API28 fixture route, run `python3 -B tools/verification/first_run_fixture.py
--serial <isolated-emulator> --apk <exact-fixture-apk>`. It ends at cold
Preparation; choose the existing **Use Home offline** without granting the
Home role. From real All Apps create a folder with two disposable apps,
rename it, and note the closed shape and label. In ordinary Overview →
Desktop settings → Icon layout, choose 75%, 100% and 125% one at a time and
return to that page, then reopen cold and repeat in the dock. Check create
and dissolve on the disposable folder, including a sustained hover
before drop on short Home and dock cells. Check unchanged order, label fit
under large text, and the ordinary drawer action. The existing candidate fixture
does not assert these new folder steps, and the four Welcome checkpoints
do not cover them. Compare separately on pinned official 2.7.6 only after
an authorized ordinary Home entrance is available. Installed and paired
results are **NOT_RUN**.
