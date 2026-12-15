# Classic cold first-window owner

The regular Home preparation success previously assigned the original
attachment and stopped the still-visible fallback before the renderer
presented any frame. This host regression runs that exact former callback
against an unrendered prepared surface and expects the original failure.
When a reviewed source is configured, the maintained path now parks the
first attachment until the companion page can render, and uses its existing
held window/alpha check before handoff. A single foreground deadline
bounds a stalled render. Losing presentation suspends the held window
without retiring the fallback; losing Home ownership releases it. Neither
the configured source policy nor the wardrobe persistence transaction is
changed.

Run from a source checkout with JDK 21:

```sh
python3 -B experiments/classic-runtime/startup-host/cold_start.py
git show ad9b5e0:app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java > /tmp/prior-classic-home.java
python3 -B experiments/classic-runtime/startup-host/cold_start.py --baseline /tmp/prior-classic-home.java
```

The regression extracts the actual Home preparation, render-callback and
ownership methods plus its hold decision, and executes them against
controlled view/surface/timer doubles. It covers retained fallback, exact
nonstale first-window handoff, duplicate/reentrant callbacks, hidden and
visible timeout, repeated predraw, replacement, cancellation, lack of a
configured/matching source, and operation with the fallback intentionally
hidden. The transient-modal control sends the exact held receipt while
Home is ineligible, clears the modal before predraw, and checks that a
fresh generation takes over exactly once. A dead/foreign receipt cannot
park the current holder, and the old timer cannot fail its replacement.
That control fails on `c83a1695` and passes with the receipt guard.
The [held-frame Mesa proof](../held-frame-host/README.md) exercises
the unchanged low-alpha coverage helper separately. A real latch, Android
render, original asset replay and official paired parity are not exercised.
