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
resamples day/hour/time zone. [AnimationViewpager](../../reference/source/com/mimikko/mimikkoui/launcher_info_assistant/ui/usercard/AnimationViewpager.java)
uses two title/subtitle panels, and the [L3 accordion](../../archived/decoded/smali_classes3/def/ban.smali)
hinges the negative panel at the top and positive at the bottom. The
maintained heading restores that vertical scale shape with the framework
short animation duration, not a claimed original animation time curve.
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
3. Leaving the visible row/Services, window focus loss, or detaching the
   row cancels its timer and animation and removes the clock listener.
   Returning in the same period does not silently replay the timer for
   that heading instance. Only a displayed qualified greeting writes its
   period's nonrepeat index to private local preferences. A fresh card
   instance can show a new greeting, excluding the last exact stored
   index in that period. There are no card setting or order writes.

## Verification

`python3 -B tests/analysis/run-service-greeting-probe.py` exercises the
pure state and exact static owner/resource wiring; pass `--original` for
the already available repository input, exact digest and all 24 hours
against the seven source records. No greeting text or Android state is
printed. Installed Android rendering, scale/gesture race, locale/clock
broadcasts, actual cold process restart and paired official 2.7.6 remain
**NOT_RUN**. On an authorized isolated Android run, compare ordinary and
Chinese local Classic: enter, tap back, wait on and off-screen, change
time/timezone, reopen, and confirm there is only one active heading and
all six original card routes are unchanged.
