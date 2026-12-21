# P3 Home page marker travel

**PROVISIONAL #12/#33.** The ordinary portrait Home marker now follows a
native swipe across desktop pages, including a reversed or canceled swipe.
The separate real All Apps caret and its actions are unchanged.

## Frozen donor

- [L3 k6](../../archived/decoded/res/layout/k6.xml) excludes the first
  (Services) position. [PageIndicatorDots](../../reference/source/com/android/launcher3/pageindicators/PageIndicatorDots.java)
  maps physical scroll to a logical segment in RTL, selects the first
  endpoint, half-step or last endpoint at the strict 10% edges, and advances
  each animated half-step in 150 ms. Its active rounded rectangle first
  extends its front, then contracts its back; at half travel it spans two
  adjacent dot positions. This static evidence does not establish installed
  timing, special-page paint retirement or pixels.
- The [maintained draw hook](../../app/launcher3.patch) keeps the existing
  portrait-only band and independent native Drawer caret.

## Maintained path

The page marker consumes the actual scroll position and laid-out child
anchors from the Workspace that owns the indicator, not an interpolated
selection or an independent gesture. It uses the donor half-steps,
150 ms easing and two-ended stretched shape within the maintained band.
Reduced motion uses the current half-step without waiting. The two halves
do not consume input or write anything. The leading Services page and
other negative auxiliary pages own no dot; the ordinary marker never
stretches through a negative page. Unlaid, collapsed, or invalid offsets
fall back to the current settled page. A changed geometry, page order,
orientation or visibility, a competing Drawer or drag, window focus loss
or detach retires transient painting. This keeps the candidate's existing
marker ink, contrast, band sizing, and undersized/landscape stock fallback. The
donor's entrance animation, outline, precise 12 dp full-strip layout and
installed timing are not recovered by this slice.

## Evidence and next comparison

The exact maintained overlay applies and reverses on Launcher3
`51722a312d590cd591ae53a87dcf13c113e8407d`. The two focused Python/JVM
suites cover 31 physical phase controls and 38 marker/native-hook drawing
controls, including strict 10/90%, direction and unequal intervals,
active drawing during swipe, both easing halves, interruption, bound
same-count page replacement, Drawer transition, invalid layout, reduced
motion and RTL. These callbacks and canvases are host doubles. No app
APK, installed Android gesture, speed, accessibility or official 2.7.6
comparison was run.

On a disposable device, swipe or reverse slowly between two Home pages
and into/out of Services, then fling multiple pages, open/close All Apps,
and return from another app. Repeat with RTL, large/narrow profile
and reduced motion. Compare physical caret placement, native drawing
cadence, timeline and exact marker pixels against the pinned official L1.
