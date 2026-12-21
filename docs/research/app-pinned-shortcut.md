# M115: App-provided Home shortcut confirmation

**Source checkpoint only; candidate route is not enabled.** Frozen L3 and
maintained Launcher3 source, not an installed or official parity result.

## Original entry

- The frozen [L3 manifest](../../archived/decoded/AndroidManifest.xml#L115-L120)
  declares the Android confirmation Activity for both
  `CONFIRM_PIN_SHORTCUT` and `CONFIRM_PIN_APPWIDGET`. The
  [L3 Activity](../../reference/source/com/android/launcher3/dragndrop/AddItemActivity.java)
  reads the Android `LauncherApps.PinItemRequest`, presents a preview, and
  gives the user Cancel or Place automatically. A separate long press
  starts the drag handoff. Its shortcut branch queues a platform deep
  shortcut and accepts the request. It is not Mimikko's own Add apps,
  Quick Menu editing, or widget shelf.
- [Maintained manifest](../../app/src/main/AndroidManifest.xml) has no
  confirmation action, though the pinned Launcher3 implementation is a
  build input. Its existing native deep-shortcut reader, workspace model
  and launch path are separate from incoming confirmation.

## Proposed scope

If the Android entry boundary is approved, recover the complete
shortcut-only explicit confirmation and automatic placement journey.
Use only a valid current-user Android shortcut token, private display
and existing exact deep-shortcut placement/launch. Accept once only after
an explicit user action; a denied, stale, expired, canceled, foreign,
wrong-action or malformed request must not create a workspace row.
Leave provider widgets, cross-window drag, raw foreign Intent extras,
legacy shortcut broadcasts, private data, new privileges, networking,
and package discovery outside this change. Report installation and
paired 2.7.6 runtime separately.
