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
behind the row. The preserved [SwipeLayout constructor](../../archived/decoded/smali/com/daimajia/swipe/SwipeLayout.smali#L148)
defaults this widget to physical Right; g9 does not override the edge. A date
projection disables the swipe, switch and edit click. This is source evidence,
not a paired observation of 2.7.6.

[provisional] P9 All Tasks and the Planner's Duty Roster share these behaviors.
Tap a closed live row to open its existing M221 editor; Back or picker OK alone
does not save. A deliberate horizontal drag reveals one right-side action.
A tap on the revealed front closes it without editing. Long press, keyboard
Left and the accessibility expansion action can reveal the same Delete button
without a gesture. The switch, weekly Skip Once/Disable and the due alert
remain separate from Edit/Delete. Calendar rows keep the read-only projection.
The generic Planner's options, including Done, remain available there.

Delete still asks for explicit confirmation. That candidate safeguard is
separate from the original adapter's direct Delete handler. Only the selected
journal row and generation can be removed; existing cancellation of its
pending alarm and notice is retained. Stale actions fail closed rather than
deleting a new occurrence. The confirmation refuses to open or submit once its
owner finishes, is destroyed, or releases its notebook actions. Moving to
another row or surface, Back, pause or a list refresh closes a revealed tray;
it is never restored or replayed. The
provisional action is a labeled button, not the original animated glyph. No
new permission, alarm behavior, storage format or companion integration.

## Checks and limits

[verified, host] [Targeted row controls](../../tests/ci/test_roster_row_journey.py)
cover the real gesture reducer and production row binding with synthetic input
and Android API doubles. The previous task-list dispatch failed its direct-edit
and dedicated-delete route check. Included are within-slop tap vs large UP,
physical direction, short/canceled and multiple-pointer drag, one revealed
row, an explicit Delete handoff only, native switch separation, keyboard and
accessibility actions, and stale or detached refusal. A separate
[confirmation probe](../../tests/ci/test_roster_confirmation.py) compiles the
whole maintained `NotebookActions` class, then checks secure explicit Delete
with the selected ID/version, cancel/Back, retiring owners, and ordinary Edit
using synthetic reminders. Its scheduler is a stand-in; no real row is changed.
The existing schedule form and alert host journeys still pass. This is not
proof of Android touch dispatch or platform alarm cancellation.

[NOT_RUN] Actual installed P9/Planner, Android interception, TalkBack/IME,
animation, right-to-left and large-text layout, reboot, or paired official
M217/M219. On an authorized isolated target with synthetic tasks, try taps and
scroll, reveal/cancel/edit/save, close and reopen a calendar date, switch and
Skip Once, then remove one exact task and verify no extra reminder arrives.
Do not use personal tasks, real notifications, or original private content in
development checks.
