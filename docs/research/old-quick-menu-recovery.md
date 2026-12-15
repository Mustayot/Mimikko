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
- The maintained duty roster and Android System settings are the supported
  non-app paths. Wallpaper and My Assistant service routes are not substituted.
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
