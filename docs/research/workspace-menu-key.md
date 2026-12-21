# P6: native Menu key from workspace to Overview

Source trace and bounded implementation scope. This is the hardware
`KEYCODE_MENU` release, not the independent Ctrl+M Home tools shortcut,
vertical Old/New panels, Android Settings, or either on-screen menu.

The L3 [MimikkoLauncher.onKeyUp](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/MimikkoLauncher.smali#L2556-L2658)
consumes Menu. When the launcher is not in its guarded workspace condition
and no item drag is active, it closes native floating views, then clears
the active resize frame through [Workspace.nq](../../reference/source/com/android/launcher3/Workspace.java#L1534-L1536)
and [DragLayer.pu](../../reference/source/com/android/launcher3/dragndrop/DragLayer.java#L438-L444).
Next it excludes Services (−1001), Companion (1000), non-Workspace,
existing Overview and switching state. The eligible ordinary page receives
the original focus-to-workspace then Overview operation. A different key
delegates to Launcher; Back remains separate.

Keep native Overview and selection, drag cancellation, release, resize
and focus ownership. Never interpret Menu as authorization to remove or
move an item. Retain Ctrl+M and all current touch, folder rename, search,
secure panels and child activity behavior. Do not access installed user
apps or exercise the listener outside an isolated synthetic fixture.
Installed Android dispatch and paired official 2.7.6 are NOT_RUN.
