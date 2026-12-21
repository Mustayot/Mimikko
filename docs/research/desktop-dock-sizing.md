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
