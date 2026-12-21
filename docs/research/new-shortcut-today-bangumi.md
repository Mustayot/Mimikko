# P6 New Quick Menu: two-cell Today Bangumi

Evidence and implementation plan for #12/#14; no production behavior changed
at this checkpoint. Reference is frozen L3 static source. Installed Android
and paired official 2.7.6 are NOT_RUN.

## Source contract

- [y.xml](../../archived/decoded/res/xml/y.xml#L3-L7) declares
  `today_bangumi` as a distinct two-cell shortcut, ordered before Wallpaper.
  It and optional one-cell `bangumi` both route to M145. The two-cell external
  broadcast shortcut is a different identity and remains out of scope.
  [e.cqv](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.java#L27-L39)
  places Today first in the source default list.
- [e.aD Smali](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/e.smali#L149-L245)
  packs the sequence into four-column rows. A tile never straddles a row.
  A wide item after three unit tiles leaves one unused position and consumes
  the first two in the next row; `[1, 1, 1, 2]` therefore occupies six positions,
  not five. Exactly filling a row resets the accumulator and scanning
  continues. Ignore the virtual Add in occupancy. The adjacent guard accepts
  up to 16 positions. Use this executable branch, not the decompiler's
  misleading loop/break nesting. [The grid](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/ShortcutMenuContainer.java#L559-L575)
  gets each tile span by position. [Adapter akK](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/gesture/drawer/shortcut/a.java#L191-L217)
  shows Add in edit only when packed occupancy is below 16.
- [h7/v21](../../archived/decoded/res/layout-v21/h7.xml) gives a 149 × 72 dp
  outer tile, 144 × 67 dp rounded art, 5 dp top/end staging, and the same
  26 dp remove target used by the unit layout. The two-cell holder is an
  image, not a duplicate unit label. The original `e.et` chooses by device
  local Calendar day and `ShortcutMenuContainer.ald` refreshes the visible
  Today tile at show completion without changing its ID or saving the menu.
  The [symbol table](../../reference/source/com/android/launcher3/ba.java)
  plus [public.xml](../../archived/decoded/res/values/public.xml) maps
  Sunday through Saturday to `y1/xz/y3/y4/y2/xy/y0`, respectively.

## Maintained integration boundary

- [ShortcutPresets](../../app/src/main/java/com/android/launcher3/ShortcutPresets.java)
  already records `today_bangumi` in the parked L3 default names but lacks
  a preset for it. The source-backed first default can appear when the New
  order has no saved value. Do not prepend anything to an existing saved
  order, resurrect an explicitly empty candidate order, or alter Old.
- Use a single span lookup based on the exact preset ID. Give one shared
  logical four-column allocator to persisted admission and the visible
  normal, preview, editor and chooser paths; width two must be real, not
  simulated by two separately focusable tiles. Keep saved pin format,
  unshown exact app identity/reservation, one-item protection and the
  independent confirmed unavailable-slot release. Fit calculations for
  drafts must use the proposed saved order, including reserved slots.
- [ShortcutSelection](../../app/src/main/java/com/android/launcher3/ShortcutSelection.java),
  [ShortcutDraft](../../app/src/main/java/com/android/launcher3/ShortcutDraft.java)
  and [HomeShortcutPool](../../app/src/main/java/com/android/launcher3/HomeShortcutPool.java)
  presently admit and stage by item count. Replace those width-sensitive
  decisions with packed capacity before confirming Add, either-width
  replacement, adjacent/accessibility move or drag. A rejected proposal
  writes nothing. No app inventory, unrelated storage, migration or new
  platform permission.
- [The editor's recycler](../../app/src/main/java/com/android/launcher3/ShortcutDragGrid.java)
  already owns exact drag snapshots but its spans are all one;
  [the inline chooser](../../app/src/main/java/com/android/launcher3/ShortcutChoiceGrid.java)
  uses a fixed uniform column grid. Use donor-shaped wide presentation with
  the same current picker and preview authority, not a new menu. Launch
  Today only from the live pinned menu through its existing private local
  M145 destination. Preserve distinct IDs for Today and one-cell Bangumi
  even though they share a destination. No synthetic listing/episode,
  network, external URL, or remote guest behavior. Prefer qualified existing
  local art in the established Classic path; ordinary non-donor presentation
  is explicitly provisional. Reading local weekday on a live render/show
  needs no background clock, alarm, receiver, or permission.

## Test-first continuation

1. On the exact existing saved-selection/entry path, reproduce the missing
   Today entry. Pin `[1, 1, 1, 2] -> 6`, width difference at packed slot 15,
   `[2]+14 units -> 16` versus `[1,1,1,2]+11 units -> 17`, full Add and
   same-width replacement, and an otherwise legal reorder that wraps
   beyond row four. Preserve unavailable pins and byte-identical old orders
   on blocked moves, Cancel, stale snapshots and reduced capacity.
2. Exercise the actual New editor, native recycler span lookup/terminal drag
   and accessible actions, chooser preview, committed return and reopening.
   Prove no title/icon/launch is exposed for a reserved unavailable app;
   assert Today remains one focusable 2-cell tile across the actual menu,
   edit and settings-preview paths. Test exact pinned-vs-fallback selection,
   RTL placement, capture/cancel and single successful write after release.
3. Probe all seven device-local days and an old open across a midnight or
   timezone change with no storage write. Tap Today and ordinary Bangumi
   separately from the current menu, prove private M145 receives normal
   launch and Back returns to Home, then reject stale/deleted/detached clicks
   and verify both local IDs survived save/reopen independently.
4. Run adjacent last-item guard, drag, staged return and local-tool tests,
   then one scoped resource/Java check. Android touch, TalkBack, paired
   screenshots, original listings and official 2.7.6 remain separate gates.
