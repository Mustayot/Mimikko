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
the detail does not immediately reconcile or schedule a system alarm. Clear commits only dismissal of that
generation. Manual or automatic Snooze requests ten minutes from the action through
the existing transaction. A pending command cannot be submitted twice. A denied request shows
that the snooze was saved but not scheduled. No background launch, unlock,
privileged alarm, provider or manifest route. The [foreground signal](schedule-alert-tone.md)
uses the normal VIBRATE permission, not a scheduling privilege.
The delayed notification's deliberate Cancel action keeps its existing meaning.

## Unanswered Duty roster alerts

[verified, L3 static] In [the activity](../../archived/decoded/smali_classes2/com/mimikko/schedule/activity/AlarmScreenActivity.smali),
creation posts the callback after `0x1d4c0` milliseconds and destruction
removes it. [The callback](../../archived/decoded/smali_classes2/com/mimikko/schedule/activity/AlarmScreenActivity$1.smali)
reaches the same `awF` Delay action as the button, not Clear.

[provisional] Only a confirmed Duty roster alert opened in the foreground
shows the automatic snooze notice and starts a two-minute timer. Unrelated
journal refreshes do not extend it. Leaving the screen, losing focus or
retiring the row cancels the timer. Reopening a still-active alert starts
a fresh interval; no timer survives process death. Back retains the alert,
and ordinary journal reminders stay manual. Expiry uses the same generation
check, denial message, weekly schedule and delay cancellation as the button.
A failed write never starts an automatic retry on that screen.
The notice and focus boundary are compatibility choices, not observed
original UI. Screen-off and system-dialog dismissal do **not** submit actions.

[verified, host] `python -B -m unittest discover -s tests/ci -p test_planner_alarm_journey.py`
exercised 140 controls in the complete probe. With the new checks the old
screen failed at the absent timeout. A simulated main queue covers 119,999
and 120,000 ms, focus replacement, manual/automatic races, a stale generation,
Back, pause and reopen, single and weekly cancellation and denied scheduling.
No actual alarm was created. On device compare these transitions, screen-off
and background return separately. The existing first-run replay does not
visit this screen.

## Checks and limits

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
playback/vibration, full-screen wake, screen-off behavior and ring appearance
remain unmatched.
