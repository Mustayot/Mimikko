# P3 Home page marker travel

**WIP: host projection only; not wired to the native indicator yet.** Ordinary portrait Home
enters with its existing drawer caret above the retained desktop dots. The
maintained marker presently draws its selected dot from the settled page
index, so it does not respond to the progress of a native Home swipe.

## Frozen donor

- [L3 k6](../../archived/decoded/res/layout/k6.xml) excludes the first
  (Services) position. [PageIndicatorDots](../../reference/source/com/android/launcher3/pageindicators/PageIndicatorDots.java)
  maps physical scroll to a logical segment in RTL, selects a first endpoint,
  half-step or last endpoint at the strict 10% edges, and advances each
  animated half-step in 150 ms. Its active rounded rectangle first extends
  its front, then contracts its back; at half travel it spans both adjacent
  inactive dots. Before the first shown desktop position, no active marker
  is intended. The static reading does not establish official installed timing.
- [The maintained draw hook](../../app/launcher3.patch) and
  [marker](../../app/src/main/java/com/android/launcher3/pageindicators/ClassicWorkspaceMarkers.java)
  already exclude non-Home states and negative auxiliary IDs, keep the
  real Android drawer caret independent and adapt to a separate readable band.

## Recovery boundary

Feed the real portrait Workspace scroll geometry into those same dots.
Use actual child offsets with RTL, verify travel, reversal, anchors,
Services entry/exit, resize/rebind and fallback. No gesture ownership,
caret hit region, navigation, wallpaper inspection, profile setting or
layout write changes. Native host source and focused controls first;
installed Android and paired official 2.7.6 remain NOT_RUN.
The projection recognizes actual monotonic child offsets, bounds, negative
slots, unequal distances and both directions. Its 31 synthetic JVM controls
include exact 10/90% thresholds, cancel/retarget, invalid layout fallback,
and full integer-range offsets. Rendering, timing and real route remain pending.
