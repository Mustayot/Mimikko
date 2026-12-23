# P6 New shortcut editor: staged slot return

This recovery uses the L3 three-mode sequence in ShortcutMenuContainer:
normal tap launches, long press enters edit, tapping an editable slot or the
virtual Add tile enters the choice pool. The pool changes a provisional choice
on each tap; akP persists that final choice when the original Back/close path
returns to edit. ShortcutMenuAdapter's akK provides the edit-only Add tile
below its 16-span limit. The mode-2 gear opens the same M167 settings.

The [maintained menu](../../app/src/main/java/com/android/launcher3/HomeMenuDialog.java)
keeps all three modes in one window. The normal panel is hidden, not stacked
beneath an additional editor dialog. While editing, the reorder grid owns
touch streams instead of the menu swipe recognizer. Picking a slot shows
the [inline pool](../../app/src/main/java/com/android/launcher3/ShortcutChoiceGrid.java)
with four columns, icons, labels and a live preview. As in L3
[ShortcutMenuContainer](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.java)
`f` and [shortcut/e](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.java)
`e`, the pool omits the current preview. Choose a cell to put its contents
in the preview and the previous preview in that cell. For Add, the first
choice has no predecessor and removes one cell. Taps do not write.

Back or OK consumes the final choice once and returns to edit. Cancel
discards it. A second Back from edit returns to the normal menu, rebinding
from storage before another launch. Legacy Back requires a matching,
uncanceled key release; platform Back uses the focused menu window on
API 33+ when enabled. Each mode retires the previous callback. Outside
touches, generic cancel and owner teardown do not commit a draft.
Fresh ordered slots, exact component/profile and launchability remain
required at commit. The virtual Add tile is never a drag source, drop
target or persisted slot. Missing slots retain their explicit release
flow. M167 settings return to edit or, after switching to Old, the newly
selected menu.

**Provisional.** This restores unit-span behavior, not the original blur,
edit animations, two-span services or exact geometry. Accessible movement
and an explicit Cancel remain, as does intentionally empty custom order.
The draft, Back (including extracted editor transitions), local tools and
Old quick-menu probes pass on a host. The 24 JVM controls exercise drag
order, selection, projection, timing and gestures. Scoped API 35 source
compilation used generated resource IDs and launcher, external activity
and unchanged drag-grid stand-ins. No APK, Android interaction or paired
2.7.6 replay. Compare touch/keyboard three-step Back, cold reopen,
multitouch reorder, M167 version change, stale app withdrawal, grid sizing
and TalkBack at the grouped device milestone.

## P6 blank-surface return in all three New modes

**Verified L3 static.** In
[ShortcutMenuContainer](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.java),
the root click installed by acf calls aL and akQ. With no transition running,
mode 1 dismisses the current menu, mode 2 calls akO to return to normal, and
mode 3 calls akP to apply the selected entry and return to the editor. This
trace does not establish that blank space inside RecyclerView acts like
the root, or that a drag should count as a tap.

**Provisional candidate.** On New, the existing full-window modal keeps its
same registered native menu/editor window while reparenting the actual
inline editor controls into a centered, bounded panel. The surrounding
blank area routes a tap to the exact mode and draft captured on its DOWN:
normal closes, edit returns to normal, and a staged choice uses the same
validation and single-save route as Back or OK. Explicit Cancel still
discards. Dragging across the panel or beyond touch slop, multiple pointers,
focus loss, changing mode or retiring the window does not apply a choice.
Window focus loss retires the held action even when Android does not
deliver CANCEL before focus returns. The old stream is consumed through
its terminal event; a fresh focused tap can still act. The panel interior and its buttons keep normal routing. The Alerts nested
for release confirmation and Settings keep their own window and Back.
If the platform window does not have the expected content owner, retain
the existing native inline Back/OK/Cancel path. Old Quick Menu is unchanged.

Host modal and actual inline method probes cover reparent/restore, outside
vs. inside, touch slop, Cancel, multiple fingers, focus loss, stale sessions
and a one-write accept followed by Back. No screenshot, wallpaper, provider
or new route is required. Installed Android touch, focus/accessibility,
insets/pixels and paired official 2.7.6 remain NOT_RUN. On device, repeat
the same tap with no change selected, a staged Add and Replace, a retired
editor and an open settings window, including short and large-text layouts.
