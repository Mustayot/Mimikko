# Opening a due reminder

**PROVISIONAL, #14 and #13.** M217/M219 through M222 (S2). This restores the
opened alert and choices, not the original alarm delivery mechanism.

## Reference and routes

[verified, L3 static] [AlarmScreenActivity](../../reference/source/com/mimikko/schedule/activity/AlarmScreenActivity.java)
binds type, document, clock, Delay and Clear. [Layout a3](../../archived/decoded/res/layout/a3.xml)
supplies order, white labels, 20/14 sp and vertical margins. The
[clock](../../reference/source/com/mimikko/schedule/view/ClockView.java)
renders the current local time, not the next recurrence. The reference opens
over the lock screen, may start vibration or audio and may delay automatically
after 120 s or screen dismissal. For the existing claims and recurrence see the
[alarm record](../../app/README.md#desktop-tools-runtime-record).

[provisional] The due notification title/body stay generic. Its explicit,
immutable content action opens the existing non-exported, secure Planner with
a canonical pair of journal row and generation. Each occurrence has its own
tap target. No task title is copied to the notification or Intent. An active
row also opens this detail from Planner and the live duty-roster list; calendar
projections stay read-only. The existing P9 all-tasks route is unchanged.

[provisional] The detail keeps the source content order and current local
24-hour time. [AlarmDial](../../app/src/main/java/org/mimikko/launcher/planner/AlarmDial.java)
samples the source's moving 15-point mask at 120 round ticks with a 60-second
linear turn, 260dp design size and 6dp marker. The maintained clock uses the
Android accent instead of the missing skin color and platform text/time
updates. Narrow or scaled layouts keep the time rather than draw over it.
The wave is interpolated rather than using the original offscreen mask.
Motion stops while hidden or unfocused and respects disabled animation.
Read the exact
current row off the UI thread. A stale row shows unavailable and cannot bind a
later occurrence. Back closes only the screen, retaining the alert; opening
the detail never reconciles or schedules. Clear commits only dismissal of that
generation. Snooze requests ten minutes from the accepted action through the existing
transaction. A pending command cannot be submitted twice. A denied request shows
that the snooze was saved but not scheduled. No background launch, unlock,
privileged alarm, screen-off action, provider or manifest route. Only an unanswered due notification explicitly opened by its user enters the 120-second deadline described below. The [foreground signal](schedule-alert-tone.md)
uses the normal VIBRATE permission, not a scheduling privilege.
The delayed notification's deliberate Cancel action keeps its existing meaning.

[provisional, L3] Original AlarmScreenActivity schedules dbZ once in
onCreate (bhp.d(dbZ, 120000L)); the task calls awF, which sends the Delay
action and finishes the Activity. onResume starts the dial, not another
timeout, and destruction removes dbZ. The maintained notification-only
screen now records one monotonic Android uptime deadline at creation, before
journal admission. Pausing or covering the same live screen cancels pending
callbacks (not the deadline); if it remains unanswered, focus return arms only
the remaining interval, including an expired deadline. No action is admitted
while hidden or unfocused. On expiry the worker re-reads the exact open
(id,version) occurrence, and the UI accepts the result only while the same
token, visible visit and live focused owner are current. The existing journal
action still compares that immutable generation when committing. An accepted
manual Clear/Delay retires the automatic deadline even if its commit fails;
a deliberate retry remains possible. A new Activity/recreated visit receives
its own deadline, and Back remains neutral. Roster/list inspections never arm
an automatic Delay. Android uptime, not wall time, is used to match Handler
delayed callbacks. Deep sleep, original screen-off/system-dialog broadcasts,
lock-screen behavior and background dispatch are intentionally not restored.
No receiver, permission, signal or storage contract is added.

### Clear and Delay return to the owning alert window

**PROVISIONAL M222.** The [original Activity](../../reference/source/com/mimikko/schedule/activity/AlarmScreenActivity.java)
binds its own Clear and Delay controls. Its click handler calls awE or awF,
which sends the corresponding action and finishes that Activity.
The maintained journey stays in the existing private Planner. A queued
button event may act only from the exact attached, shown and focused
control of the current alert. Back from that same window is neutral.
The existing unanswered-notification timeout additionally verifies live
window focus before consuming its one attempt; its 120-second creation deadline
and notification-only scope survive ordinary same-visit cover and pause.

An accepted action still commits the exact journal occurrence once.
If M222 loses focus or pauses before the result arrives, it keeps that
result without closing the covered screen, issuing feedback or loading a
different generation. It presents the result only when that same screen
is both resumed and focused, in either callback order. Back or destruction
retires presentation, not an already accepted journal transaction; a new
screen re-reads the journal independently. No notification action, signal,
privilege, manifest, storage contract or scheduling rule is added.

[Host controls](../../tests/ci/test_planner_alarm_journey.py) reproduce stale
Clear/Delay/Back and a late successful Snooze in a covered window. They
also cover the current owner's return, blocked delay, detached controls,
and loss of focus before a queued timeout. Android event delivery and
official 2.7.6 remain **NOT_RUN**.

## Checks and limits

[verified, focused host/SQLite] At pinned parent 749589b the actual
AlarmScreen failed the 90 s + 20 s cover + 10 s visible return assertion, and
separately failed the expired lost-focus return. The forward host uses the
real AlarmScreen, immutable AlarmTarget, AlarmAction and Planner.act selected
methods with deterministic Android/clock doubles. Controls cover delayed
admission, repeated pause/focus, expired background interval with no write,
fresh read refusal, edit/delete before read, edit after read, destroyed owner,
late focus callback and manual Clear/Delay racing the queued read. A separate
forward-negative showed that losing native focus between recheck and submit
could prematurely retire the deadline; the final submit gate now retires it
only when the action is admitted. The actual
source-derived weekly successor and subsequent claimed occurrence are
persisted in a disposable SQLite database created from Planner's maintained
schema, applying its exact id/version update predicate; the duplicate receipt
and duplicate claim each affect zero rows, and the weekly due remains intact.
This is not the Android SQLite JNI or an actual delivery observation.


[verified, focused host] The notification/roster alert journey passed 84 controls using the real notification builder, origin predicate, alert screen and journal command with synthetic Android/time/storage. Disabling only the timeout fails the unanswered-notification assertion. Actual Android timing/delivery and paired official 2.7.6 remain NOT_RUN.

[verified, host] See [the deterministic probe](../../tests/ci/test_planner_alarm_journey.py):
31 controls using the actual AlarmScreen, notification builder and selected
Planner methods, with deterministic Android/service and journal doubles.
Reject loading a stale or replaced occurrence and reapplying an old command.
Exercise detach/resume, notification and Back semantics, concurrent clear
failure, dismissal without dropping a weekly instance, double taps, requested
and denied snooze, and cancellation. Three disposable negatives fail when the
generation check is removed, a denied delay is reported as requested, or
tapping the notice auto-cancels it.

[verified, scoped compilation] Linux Java 21 with Java 8 source/target
compiled the maintained Planner package against the checksum-verified Android
API 35 platform and 24 pinned support/test inputs. The Java compile used ID
stand-ins for 119 names cross-checked against the app resources. AAPT2 linked
the isolated alert layout and EN/ZH strings against API 35; 22 focused JUnit
cases passed. These are not full app Gradle, lint or install checks.

[verified, host follow-up] A completion received while the same screen is
paused is presented once on resume, without reloading or repeating the
command. A replacement after recreation reads the committed journal but never
replays the other screen's result or request. The focused probe failed on a lost
Clear before repair and exercised paused Clear, requested and denied Snooze
and a replacement owner after repair (41 controls total).

[verified, foreground follow-up] The 16 AlarmDial, AlarmTarget, AlarmAction
and ScheduleDraft JVM tests covered wrap-around, geometry, scaled text
exclusion and existing action/draft rules. The form, SQL and due journey
probes passed, including rejected vibration, late ownership and dual-signal
stop. API 35 Java 8 signature compilation used 45 Planner sources and
stand-ins for generated R and the unchanged support-library ScheduleCalendar.
Not an Android layout run. Also compare clock appearance and startup phase
with large text, device animation disabled, background and cold return.

[unverified] No changed app APK, Android install, alarm delivery or paired
2.7.6 replay was run. On an authorized disposable profile, create single and
weekly reminders via Planner and P9, edit and cancel with a pending occurrence,
deny notification permission, revoke it after a request, verify one actual
delivery, open from notification and roster, then exercise Back, Clear, Snooze,
delay cancellation, rotation and cold return with edited and deleted rows.
Record the Android timing and audio separately. M218 audio library, original
playback/vibration, full-screen wake, screen-off/dismissal delay and ring appearance
remain unmatched.
