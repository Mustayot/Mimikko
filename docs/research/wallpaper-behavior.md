# P7 launcher wallpaper behavior (K31 and K35)

M150 places Launcher Lab in System after desktop backup. The [L3 launcher settings
presenter](../../reference/source/def/LauncherSettingFragment.java) points to
`/launcher_settings/launcher_lab`. The [Lab presenter](../../reference/source/def/LauncherLabFragment.java)
reads K31 Allow wallpaper scrolling and K35 Adapt to light wallpaper, both
default OFF and in this order. These two local rows are restored; the Lab's
separate Home-key lock is not part of this change. The Chinese labels
`a52/a59/a4r` are retained. The opt-in local art path joins the original Lab
mark by digest.

- **K31 Home behavior.** [Original Workspace](../../archived/decoded/smali/com/android/launcher3/Workspace.smali)
  `nb/nc/computeScroll` reads the choice and only syncs active parallax. In the
  maintained Workspace a return from Settings reloads it before wallpaper sync;
  startup and recreation read the same private choice. OFF posts no wallpaper
  movement and stops queued offset frames, without imposing a crop. ON uses
  Launcher3's existing wallpaper window and mapped physical offsets. The
  companion page remains part of normal geometry, the leading custom Services
  page clamps at the adjacent endpoint, and the stock drag extra is ignored
  only at the established minimum page span. The distinct edit-only Overview
  Add action does not count as a wallpaper stop. This does not change system
  wallpaper selection, dimensions policy, drag placement, persisted page order,
  or the attach/detach window-token path. Original crop-resize and live wallpaper
  comparison remain open.
- **K35 contrast.** [PaletteUtils](../../reference/source/com/android/launcher3/at.java)
  independently classified two strips of the original wallpaper. The result went
  through [LauncherModel](../../reference/source/com/android/launcher3/LauncherModel.java)
  `X/Z/kZ` and [Launcher](../../reference/source/com/android/launcher3/Launcher.java)
  to the status icons and [TopMenuBar](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/topmenu/TopMenuBar.java)
  `dU/dV`; the original dark glyph color is `#444444`. This provisional route
  uses the existing public SYSTEM wallpaper color hint on API 31+ for both
  destinations, leaving navigation bars, inherited global theme, companion,
  launcher cards and overscroll alone. OFF, a dark wallpaper, a missing hint
  or an unsupported API preserves the Workspace theme's inherited status glyphs
  and does not activate Overview adaptation. On earlier APIs the switch is unavailable.
  No raw wallpaper pixels, hidden APIs, media permission, or fallback image
  are used. Independently classifying the two strips is not reproduced.

The two distinct Lab keys also participate in the [selective Settings
copy](selective-snapshot.md#launcher-lab-switches-in-a-selective-copy).
The Lab and existing Home readers share the committed local settings owner;
selecting or restoring the **Wallpaper** category still does not affect either
switch. The direct Gallery and system wallpaper chooser are unchanged.

## Evidence

Run `python3 -B tests/analysis/run-p7-settings-probe.py` and
`python3 -B tests/analysis/run-p7-offset-probe.py app/.launcher3/src/com/android/launcher3/util/WallpaperOffsetInterpolator.java`
after preparing the pinned Launcher3 source. The settings probe executes the
real binder against a synthetic preference store across a recreated view and a
same-instance return to Lab after another owner changes both saved values.
Returning refreshes both marks without writing; a queued click after pause
cannot write even while its view is attached and still reports focus. The
first genuine tap changes only its own saved option. These are continuity tests
for managed settings, not a witnessed official restore-after-pause sequence.
Other controls cover
independent saved values, unsupported API, missing hints, and detached
or unfocused controls. The offset probe executes the patched interpolator
with synthetic LTR/RTL pages and a fake wallpaper sink. It covers OFF/ON,
queued frame revocation, detached token, custom/Edit/drag page roles and
stable range rebuilds. The separate `run-p7-contrast-probe.py` executes the
patched Launcher method with the native UI-state bit handling. It checks
inherited light and dark themes, explicit K35 with supported and unavailable
hints, unrelated window flags, and the higher-priority All Apps state.
These are host controls, not Android wallpaper or official 2.7.6 runtime evidence.

Next on an isolated Android 31+ profile with a manually selected disposable
light and dark test wallpaper: M150 → Lab → toggle each row independently,
Back to Home, page across ordinary and Services, enter/leave Overview with
its Add tile visible, recreate and cold reopen. Check actual status/top-menu
marks, no motion with K31 off, cutoff at the last ordinary page, and no saved
page or wallpaper change from the controls themselves. Repeat fallback on the
established older test image. Android/paired L1 results remain NOT_RUN.
