# Portrait workspace page markers (P3 → Services)

**PROVISIONAL #12/#33.** The ordinary portrait Home pager uses settled
desktop dots instead of the pinned Launcher3 transient line. The
[active marker now follows the native scroll](workspace-marker-travel.md). The real
Drawer caret, focus, content description, click target and navigation
stay on the existing view. Landscape, folders, Overview and Drawer
presentation have not changed.

## Source and boundary

- [L3 portrait shell](../../archived/decoded/res/layout/hs.xml) includes
  [k6](../../archived/decoded/res/layout/k6.xml), a 12 dp indicator with
  10 dp dots and first position excluded. The donor
  [PageIndicatorDots](../../reference/source/com/android/launcher3/pageindicators/PageIndicatorDots.java)
  draws inactive `#34ffffff`, white active fill and 15 dp center-to-center
  spacing. Its scroll-linked active shape stretches between the dots.
  [MimikkoWorkspace.ci](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java)
  puts its Services page first; this is not proof of a paired 2.7.6 install.
- The maintained launcher uses the pinned Launcher3 custom content slot
  for Services. [HomePages](../../app/src/main/java/org/mimikko/launcher/companion/HomePages.java)
  defines Services as -301 and the bound desktop's companion page as 0.
  The positive workspace IDs are ordinary persisted pages. The logo/icon
  artwork and the available app catalog do not participate in counting.
- The portrait-only hook uses the actual Workspace bound-page IDs in
  visible order and the settled current position. A bound companion or
  desktop gets one dot. Services leaves the desktop dots inactive; no
  dot is created for a negative auxiliary screen. An absent Services
  page never hides the first ordinary page. No write, initial-page choice,
  scroll, focus or page-id assignment is performed by the indicator.

## Maintained adaptations and checks

The stable 10 dp dots fit in a separate bottom band below the stock
portrait Drawer caret. Narrow widths scale that row uniformly; if the
strip cannot fit readable dots, the stock path remains. The hook runs
only in the normal Workspace state, not during layout loading, state
changes, a drag or the open Drawer. RTL mirrors the order. The stock
already-resolved text polarity supplies marker ink; there is no wallpaper
read, capture or sample. The original transient stretch is recovered in the
[scroll-bound follow-up](workspace-marker-travel.md); exact full-strip
composition and installed timing remain unqualified.

Run `python3 -B -m unittest discover -s tests/ci -p test_classic_workspace_markers.py`
for the route and 13 synthetic controls: zero, one and multiple eligible
pages, leading Services, absent Services, negative auxiliary slots,
reorder/restore, settled active index, RTL, geometry and fallback. Android
rendering, actual Drawer interaction, font and display variation, and paired
official 2.7.6 visual/animation behavior remain **NOT_RUN**.
