# M217: managing an existing scheduled task

**PROVISIONAL #14/#13.** This covers the local task list, not companion alarm
delivery or original app parity.

## Source and route

[verified, L3 static] [ScheduleAllTasksActivity](../../reference/source/com/mimikko/schedule/activity/ScheduleAllTasksActivity.java)
owns the all-tasks adapter and the separate calendar and New Task destinations.
[ScheduleListAdapter](../../reference/source/com/mimikko/schedule/adapters/ScheduleListAdapter.java#L94)
binds the main row, Delete and the alarm switch separately. Its schedule row
opens the edit route when closed and closes the action tray without editing when
already open. An explicit Delete click removes the alarm and refreshes the list.
[Layout g9](../../archived/decoded/res/layout/g9.xml) places the Delete affordance
behind the row. Its width resource `od` is 48 dp; `e8` is a white bin and
the `q3` backdrop resolves to `c_` (#F7657C). The preserved
[SwipeLayout constructor and release](../../reference/source/com/daimajia/swipe/SwipeLayout.java)
default to physical Right and PullOut; g9 does not override either. The tray
moves by the same horizontal delta as the foreground. The release opens from
closed only above 25%, and retains an already open tray only above 75%;
horizontal velocity strictly past the minimum can override either decision.
The open/close call smooth-slides with no initial velocity:
[ViewDragHelper](../../reference/source/android/support/v4/widget/ViewDragHelper.java)
uses pixel integer division for the distance duration and a quintic curve.
A date projection disables the swipe, switch and edit click. This is L3
source evidence, not a paired observation of 2.7.6.

[provisional] P9 All Tasks and the Planner's Duty Roster share these behaviors.
Tap a closed live row to open its existing M221 editor; Back or picker OK alone
does not save. A deliberate horizontal drag pulls one 48 dp action tray from the physical
right in both layout directions, using the asymmetric distance and directional
fling rules above. The button is inactive while dragging or settling. A touch
that interrupts settling snaps to the chosen endpoint but cannot be retargeted
to a different control by that motion. With animations disabled the tray settles
immediately. A tap on the revealed front closes without editing. Long press,
physical Left/Right and accessibility expand/collapse remain alternatives. The switch, weekly Skip Once/Disable and the due alert
remain separate from Edit/Delete. Calendar rows keep the read-only projection.
The generic Planner's options, including Done, remain available there.

Delete still asks for explicit confirmation. That candidate safeguard is
separate from the original adapter's direct Delete handler. Only the selected
journal row and generation can be removed; existing cancellation of its
pending alarm and notice is retained. Stale actions fail closed rather than
deleting a new occurrence. The confirmation refuses to open or submit once its
owner finishes, is destroyed, or releases its notebook actions. Moving to
another row or surface, Back, pause or a list refresh closes a revealed tray;
it is never restored or replayed. The maintained white outline glyph follows
the donor geometry and preserves the row-specific accessible Delete label,
without importing a donor drawable. Row typography, original task art and
the precise Android touch/animation behavior remain provisional. No new
permission, alarm behavior, storage format or companion integration.

## Keep Skip Once and Disable on the live roster

[Verified, L3 static] The ordinary
[M217 Activity](../../reference/source/com/mimikko/schedule/activity/ScheduleAllTasksActivity.java)
calls its [adapter's `axe`](../../reference/source/com/mimikko/schedule/adapters/ScheduleListAdapter.java)
on resume, dismissing the stored repeat-choice dialog before refreshing the
list. The adapter distinguishes Skip Once, Disable and Cancel; leaving the
choice is not a request to change a reminder.

[Provisional] In **Assistant → Duty roster**, an ordinary enabled repeating
task now uses the same owned choice mechanism as a snoozed repeat. It still
offers Skip Once and Disable with their existing meanings. The current
focused list row is required to enter; a retired or covered switch cannot
open the chooser. An unrelated app or screen covering the chooser cannot
complete a queued choice. A pause or destruction dismisses it, and a stale
dismissal or tap cannot affect a newer prompt, even when the reminder's
saved generation has not changed. Cancel and Back write nothing; a valid
saved operation still uses the existing reminder-generation transaction.
The chooser for a snoozed repeat keeps Cancel Snooze Only and Disable,
and the generic Planner, read-only Calendar, and notification path are
unchanged. No schedule defaults, clock rules, permission or service
change is introduced.

[Host] The [switch probe](../../tests/ci/test_roster_delayed_repeat.py) executes
the actual dispatch, skip/toggle and pause-retirement callbacks against
recording dialogs and a synthetic journal. The previous ordinary dialog
disabled a still-current reminder from a queued callback after losing
focus. The [row binding](../../tests/ci/test_roster_row_identity.py)
also reproduces the previously unguarded covered and detached ordinary
switch. Installed Android touch, alarm delivery and paired official
2.7.6 are **NOT_RUN**.

## Rearm a past Birthday from the ordinary task list

[PROVISIONAL #14/#33] The [M217 switch](../../reference/source/com/mimikko/schedule/adapters/ScheduleListAdapter.java)
calls the original [ScheduleUtils.getNextTime](../../reference/source/com/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils.java)
when enabling a task. For a past one-time task, it builds the next date from
the saved month, day and minute using the current year plus one. The local
Assistant → Duty roster now reuses that date rule for an explicit past
**Birthday** switch. The port does not silently schedule on the switch tap:
it shows the named task and exact proposed local date/time in a private
confirmation and reuses the existing row and generation transaction only
on **Schedule**. The reminder stays one-time and retains its name and sound
and vibration choices. A pending or already active alert is not a rearm
candidate. Cancel, owner retirement or a changed generation, zone or
proposal cannot apply from the old confirmation. A nonexistent or ambiguous
civil minute in either the current-year step or the final year keeps the
existing explicit editor. A proposal also must match the literal donor's
result; the port never saves a normalized leap date or shifted clock time.
Other templates and generic Planner editing are unchanged. If Android
rejects the request after a valid confirmation, the existing saved row can
be marked blocked rather than reported as scheduled.

[Host](../../tests/ci/test_roster_birthday_rearm.py) exercises the exact
M217 switch dispatch, the shown date, confirm/Back, and generation-owned
write method with Android and journal doubles and real local date
rules. The [row-binding probe](../../tests/ci/test_roster_row_identity.py)
also invokes the production switch listener with focused, covered, detached
and replaced row controls, and checks that Calendar still has no switch.
The maintained Planner package compiled against SDK 35 (generated IDs and
the unrelated backup-share owner stood in); both locale resources compiled
with AAPT2. No APK, platform alarm delivery or paired official run.

## Stop a snoozed repeating reminder from Duty roster

[PROVISIONAL #14/#33] The [L3 task-list switch](../../reference/source/com/mimikko/schedule/adapters/ScheduleListAdapter.java)
offers Disable separately from skipping a single occurrence. Its Disable
branch stops the [scheduled alarm](../../reference/source/com/mimikko/mimikkoui/schedule_library/utils/ScheduleUtils.java)
and clears that task's delay notice when present. The maintained switch
previously diverted a snoozed repeat to Cancel Delay, which kept the rule
enabled and required another trip to the switch to disable it.

From Assistant → Duty roster, turning off a currently snoozed repeat
now offers **Cancel this snooze only** or **Disable the repeating reminder
and cancel this snooze**. The first uses the current cancel-delay action
and preserves the next still-future regular occurrence. The second uses
the existing disable transaction, leaves the same recurrence, title and
sound choices stored, and submits no new alarm. Both retire only the old
generation through the existing transaction; a fresh edit or firing of
that occurrence defeats the old choice. Cancel, Back, lack of focus and
old row or dialog callbacks cannot change a reminder. The generic
Planner cancel button, notification action, nonrepeating alarms and
read-only Calendar are unchanged. These are local schedule requests, not
a guarantee of Android delivery or exact timing.

[Host](../../tests/ci/test_roster_delayed_repeat.py) drives the actual
switch action, same private dialog, and two production Planner
dispatch/recurrence paths with local journal and Android doubles. A
[real row binding probe](../../tests/ci/test_roster_row_identity.py)
exercises the owner at the actual switch. Android timing/delivery and
paired official 2.7.6 are NOT_RUN.

## Checks and limits

[verified, host] [Targeted row controls](../../tests/ci/test_roster_row_journey.py)
cover the real gesture reducer and production row binding with synthetic input
and Android API doubles. The previous task-list dispatch failed its direct-edit
and dedicated-delete route check. Included are within-slop tap vs large UP,
physical direction, short/canceled and multiple-pointer drag, one revealed
row, an explicit Delete handoff only, native switch separation, keyboard and
accessibility actions, and stale or detached refusal. The expanded checks run
17 gesture/duration controls and 28 dispatch/lifecycle controls: both strict
travel thresholds, positive/negative velocity including exact minimum,
physical-right layout parameters under RTL, synchronized drag and settle
poses, disabled action until settled, interruption, reduced motion, long press,
stale frames after a second row claims the tray, and confirmation isolation. A separate
[confirmation probe](../../tests/ci/test_roster_confirmation.py) compiles the
whole maintained `NotebookActions` class, then checks secure explicit Delete
with the selected ID/version, cancel/Back, retiring owners, and ordinary Edit
using synthetic reminders. Its scheduler is a stand-in; no real row is changed. The current targeted run
passed all four roster-row and confirmation suites. The new drawable and
existing English/Chinese roster labels linked with official SDK 35 AAPT2;
both unmodified candidate Java classes compiled against the real SDK 35 JAR.
This is not proof of Android touch dispatch or platform alarm cancellation.

[NOT_RUN] Actual installed P9/Planner, Android interception, TalkBack/IME,
animation, right-to-left and large-text layout, reboot, or paired official
M217/M219. On an authorized isolated target with synthetic tasks, try taps and
scroll, reveal/cancel/edit/save, close and reopen a calendar date, switch and
Skip Once, then remove one exact task and verify no extra reminder arrives.
Do not use personal tasks, real notifications, or original private content in
development checks.
