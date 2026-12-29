# P9 user card: greeting, date and return

This **provisional** #12/#13 recovery keeps the existing M147 card manager,
stored/card-display order and six default cards. It changes only the
user card's already-visible date/greeting heading; Mine, My Assistant,
check-in, Settings, other card clicks and widget/companion ownership do
not change.

## Source boundary

[UserCardPresenter](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.java)
`gL` consumes a pending greeting on Services entry, `anW` schedules its
five-second return, the two heading taps switch views, and its receiver
resamples day/hour/time zone. On the same retained user-card view,
`anT` records elapsed time and removes its pending work at detach;
`ajF` restores an existing greeting with `max(0, 5000 - detachedMillis)`
on attach and calls `anP` to refresh the date face's geometry.
[AnimationViewpager](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager.java)
uses two title/subtitle panels, and the [L3 accordion](../../archived/decoded/smali_classes3/def/ban.smali)
hinges the negative panel at the top and positive at its current measured
bottom. While a fold is active, the maintained heading reprojects that
hinge before drawing after a size change, without restarting animation
progress. The existing framework short animation duration is unchanged;
it is not a claimed original animation time curve.
It does not add a horizontal swipe, steal Workspace touch, or change
focus for adjacent controls.

[GreetingHelper](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/a.java)
uses the half-open source hours and excludes the previous string index in
each period. The [L3 raw identifier](../../archived/decoded/smali_classes3/def/bak$n.smali)
`0x7f110004` resolves to the checked-in
[raw/d.json](../../archived/decoded/res/raw/d.json): 37 strings over seven
periods, including the cross-midnight 23–06 group. Only the explicit
local Classic debug profile can include this verified 3,226-byte source
input, via the existing isolated layout-art rule and SHA-256
`42970050c22cec3298b255f725076271fe74824df146a5471c187a716a59c589`.
There is no new tracked asset or copied corpus. A regular build, missing
or unqualified input, or non-Chinese locale uses the existing local
six-period fallback and stays on the date until a heading tap. No network
or account service is used. The source's signed-in welcome triggers are
not enabled in an account-free Home.

## Journey and lifecycle

1. Open a settled Services page until the heading actually becomes visible.
   On Chinese qualified local Classic, the first pending greeting for the
   current period appears, plays the vertical fold, then returns to date
   after five seconds. An explicit tap can show the greeting or return.
   Ordinary fallback still starts at the date and exposes the same tap path.
2. A time-zone or clock change resamples local time. Native TextClock owns
   civil date and weekday including rollover; midnight does not split the
   original overnight greeting interval. A changed qualified period
   prepares a fresh greeting for the next settled entry; it can update a
   currently visible greeting without extending the current timeout.
3. Scrolling the row out of sight stops its presentation callback, animation
   and clock listener. The archive's [UserCard attach/detach callbacks](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCard.smali#L73-L106)
   do not retire the presenter on scroll clipping; its [explicit return](../../archived/decoded/smali/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/UserCardPresenter.smali#L740-L764)
   keeps its original deadline. Re-exposing the same attached heading in the
   same Services visit resumes the native face without another fold or a new
   five-second delay. Manual selection without a presenter deadline stays
   untimed. A presenter deadline still elapses while clipped, even if the
   Date face is selected. If the RecyclerView detaches that same heading,
   even after first clipping it, reattaching before five elapsed seconds can return
   to the same greeting. The return delay is five seconds minus detached
   time, counted from attachment, not from the first visible frame. A
   retained face uses the existing selection without restarting the fold
   or writing the selector again. If the same view reattaches while
   clipped and detaches again before drawing, an unexpired face follows
   the latest detached interval; an expired face does not revive.
   The Services deck observes the existing settled page independently
   of its recycled child: a real page exit retires the old face even
   when the heading was detached throughout the exit and return. An expired
   face, a focus-only return and a replacement heading do not revive a
   retired face. A new qualified period still follows the existing
   fresh entry rule. Only a newly displayed qualified greeting writes its
   period's nonrepeat index; no card setting or order changes.

## Verification

`python3 -B tests/analysis/run-service-greeting-probe.py` exercises the
pure state and actual heading owner/animator callbacks against host
doubles, and runs under repository integrity. It reproduces the old date
reset, a stale replay after a logical page exit, and lost deferred
greetings on a second detach. The same host path also reproduces the
previous Date jump after a clipped row returns without detaching; it
checks the original timed deadline, untimed swipes, expiry, focus loss
and a genuinely new Services visit. It covers both panel hinges across size
changes, deadline/retirement, selection and resource wiring. Pass `--original` to test all 24 hours against the seven records
from the already available exact repository input. No greeting text or
Android state is printed. Scoped compilation of the real heading sources
with API 35 and linked normal app resources passes; installed rendering,
RecyclerView recycling timing, locale/clock broadcasts, cold process
restart and paired official 2.7.6 remain **NOT_RUN**. The existing
first-run fixture reaches offline Services but does not exercise this
heading. An isolated Android comparison should tap the greeting, scroll
away to recycle the user card and return inside/outside the deadline,
including an ordinary Home swipe or focus exit control.

## Pull at a Services scroll edge

**PROVISIONAL, P3 → P9.** In the L3
[vertical card list](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/VerticalRecyclerView.java),
horizontal movement and an outward move at a non-scrollable edge allow
the parent to intercept. The [decor callback](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/OverScrollDecor$a.smali)
keeps the horizontal position, adds half the signed integer vertical delta
and releases toward the original top margin. Its
[drag helper](../../archived/decoded/smali_classes2/com/mimikko/mimikkoui/launcher_info_assistant/widget/overscroll/b.smali)
uses zero release velocity for this call: the vertical-axis duration is
truncated from 256 × (1 + distance/range), capped at 600 ms, then doubled
by the decor. The return interpolator is quintic ease-out. These are
static L3 leads, not measured official 2.7.6 motion.

The candidate keeps its existing single scroll container so the ordinary
deck and its footer still scroll together. A one-finger vertical move past
an edge and touch slop cancels the previous native target once, then moves
the content without changing its stored scroll position or card order.
The settle uses the visible viewport as the range. A touch while the
content is still displaced stops the animation and consumes that touch
stream without activating a row in the new position; the next deliberate
tap is handled normally. Parent interception is not blocked during that
interruption. A second pointer, lost focus or detach clears the offset.
Restricting a captured reverse move to the same edge, yielding a
horizontal-first stream and consuming the touch that interrupts a settle
are candidate ownership choices, not claims of observed donor behavior.

Run `python3 -B tests/analysis/run-service-edge-pull-probe.py`. It resolves
the ordinary XML root and drives its production dispatch callback on host
View doubles, including top and bottom interrupted taps at a row boundary.
The focused probe also runs through the existing Python CI discovery.
Actual Android child hit testing, parent interception, frame
timing, accessibility and paired official 2.7.6 remain NOT_RUN. On device,
test a normal card tap and horizontal return to Home before and after
pulling both ends, including after an in-list scroll and an interrupted
return.
