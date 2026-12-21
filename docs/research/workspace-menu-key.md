# P6: native Menu key from workspace to Overview

**Provisional source-backed restoration (#12/#33).** This is the hardware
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

The unmodified current callback inherited from pinned Launcher3 already
performs cleanup and enters Overview, but it also entered from the
maintained Companion (ID 0). The maintained route now keeps the existing
floating-view → widget-resize cleanup order and opens Overview, with its
existing native button focus, only on the same attached and settled
ordinary page before and after cleanup/focus. On Companion it cleans up
without entering Overview; Services preserves current custom-content
cleanup ownership. A canceled release, locked or transitioning workspace,
active drag, retired focus or replaced page cannot open Overview.
Ctrl+M, on-screen gestures, the separate menu, Back and Overview's
existing actions are unchanged. No new settings, gesture, access or
storage path is added.

The [callback probe](../../tests/analysis/run-workspace-menu-key-probe.py)
extracts the real applied native method and runs it with synthetic Android
window/page delegates. The original inherited method fails on Companion;
the successor passes 31 controls including ordinary focus, reserved
pages, resize before entry, current/next disagreement, stale page/focus,
active drag and other keys. The whole patch applies and reverses with the
production input fingerprint in the pinned 8.1 tree. Actual keyboard
dispatch/accessibility, Android rendering and paired official 2.7.6 are
**NOT_RUN**.
