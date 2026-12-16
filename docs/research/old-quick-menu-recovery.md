# P6 Old Quick Menu recovery

The six-slot Old experience is separate from the New four-column pool. This
recovery does not infer a new Home gesture or qualify 2.7.6 behavior.

- The L3 QuickMenuAdapter fixes the row count at six. QuickMenuUtils restores the
  default wallpaper, schedule, yunyinyue, bilibili, qq and settings order from
  [the Old catalog](../../archived/decoded/res/xml/x.xml). The candidate keeps
  those slots, including unavailable placeholders, instead of listing the full
  installed drawer. Catalog IDs and package aliases are data, not intent input.
- L3 QuickMenuContainer opens a replacement pool for one row, saves to that
  position and closes the pool before the menu. The candidate uses a focusable
  Replace button and a native nested picker instead of the original row swipe
  and looping side list. Back from the picker writes nothing and leaves the
  underlying menu intact. Explicit replacements save a current-profile exact
  component; a changed component cannot silently take over.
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
official 2.7.6 were not run. The explicit Replace control, picker surface and
fallback icons are provisional.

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
