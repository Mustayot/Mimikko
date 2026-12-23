# P1: companion during a horizontal Home sweep

**PROVISIONAL #10 / #11 / #12.** The source evidence is about an attached
role view moving with its workspace page, not a new readiness, role or action.

## Source evidence

- [MimikkoWorkspace](../../reference/source/com/mimikko/mimikkoui/launcher3/customization/workspace/MimikkoWorkspace.java#L103-L123)
  keeps native scrolling and passes its physical offsets to the full-screen
  widget manager. [BaseFullScreenWidget.bv/bd](../../reference/source/def/BaseFullScreenWidget.java#L79-L108)
  checks proximity and emits an entry callback; it does not hide this view on
  an ordinary scroll. [FullScreenWidgetBindView.D](../../reference/source/def/FullScreenWidgetBindView.java#L37-L58)
  forwards to [ServantViewProxy.D](../../reference/source/def/ServantViewProxy.java#L44-L48),
  which does no additional transform. [The view's bind](../../reference/source/def/ServantViewProxy.java#L96-L113)
  instead puts it in the page's own layer.
- [ServantViewProxy.dY/dZ](../../reference/source/def/ServantViewProxy.java#L233-L280)
  owns the distinct hide/show transition. It is not the scroll offset callback.
  Static flow does not establish how the original renderer or active audio
  behaved during a swipe or on every device.

## Ordinary Home journey

Previously Home stopped and hid the accepted role as soon as the Workspace
stopped being fully settled, even when the same Companion page remained
partly in view. During ordinary horizontal departure or a reversal before
leaving entirely, the exact originally admitted attachment can now keep
its existing view visible in the bound page and clip with the native pager.
Only an already published renderer window, with matching view dimensions
and membership, is eligible. Its exact window receipt must still be live
when the swipe first takes the pose. The existing session pause cancels
the presentation lease, pending actions, sound and input. Only its own
synchronous retirement notice is expected: a later notice clears the old
frame even at the same size. No texture is copied, no runner remains live
for this pose and no new frame is requested just to draw the swipe.

When the viewport fully leaves the page, or focus, the admitted selection,
page or renderer owner is retired, the old view is hidden. A drawer, overlay,
Overview, drag, in-flight trial, visibility change or resize is not treated
as an ordinary swipe. A full return from an offscreen page still waits for
the settled page and normal presentation pipeline; it does not resurrect
a cached pose. No new role or preview is created, and startup, renderer
lifecycle, audio/input eligibility, widgets, settings and page storage
are not broadened.

## Verification

Run `python3 -B -m unittest discover -s tests/ci -p test_classic_home_swipe_frame.py -v`.
The probe runs the real Workspace predicate, Home frame receipt, pre-draw,
pause and focus methods in an isolated host with a synthetic renderer/window
double. It covers positive overlap on both sides, partial reverse, full
edge exit, fresh settled receipt, no input permission required to keep the
passive frame, a worker-retired window before UI cleanup, late same-size
retirement, and stale/competing owners. Strict forward and reverse
Launcher3 patch application uses its pinned upstream tree. Android
TextureView buffer retention, native swipe pixels, accessibility and
paired official 2.7.6 behavior are **NOT_RUN**.
