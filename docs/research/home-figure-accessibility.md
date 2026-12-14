# Home figure accessibility actions

**Candidate-only #10, P1/P2.** The development figure offers **Sleep or wake**
and **Test bird settings** when their normal Home actions are available. Sleep
requires a visible figure and the same tap acceptance gate used for the body tap.
Settings requires a visible figure and the same broader Home reaction gate, so it
can still open while companion preferences are saving. The figure does not
replace native accessibility actions, focus semantics or workspace gesture ownership.

Both custom actions recheck their gate when invoked. A committed overlay, focus
loss, active drag, page transition, hidden figure or classic surface can make a
previously queried action stale. Denied custom actions return false and do not
fall through to native handling. The normal body reaction still makes the final
decision and can refuse a tap without reporting success. No change to drawing,
touch interception, playback or first-run flow.

The [host probe](../../tests/ci/test_home_figure_accessibility.py) compiles and calls
the real HomeFigure overrides. It supplies Android node and Home owner doubles;
it does not run TalkBack, measure an event or model an actual Android overlay.
For the device retest, query the character's actions on a settled Home page,
activate Sleep, reopen Companion settings, return, then repeat the offer and
stale action checks with visibility, focus, a menu overlay and a page swipe.
Verify native accessibility focus and activation independently. Candidate Android
and original TalkBack behavior remain NOT_RUN.

## Sources

- [Home figure](../../app/src/main/java/org/mimikko/launcher/companion/HomeFigure.java)
  and [Home gates](../../app/src/main/java/org/mimikko/launcher/companion/HomeCompanion.java).
- [Host probe](../../tests/analysis/HomeFigureAccessibilityProbe.java.in) and
  [matched runtime evidence procedure](../development/build-and-test.md#product-runtime-evidence).
