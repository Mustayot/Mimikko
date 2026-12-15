# M217 New task and M219 calendar return

**PROVISIONAL**, [#14](https://github.com/Mustayot/Mimikko/issues/14)
and [#33](https://github.com/Mustayot/Mimikko/issues/33). These are
connected **Duty roster** routes, not a new Planner or a new alarm path.

## Source and scope

- [M217 ScheduleAllTasksActivity](../../reference/source/com/mimikko/schedule/activity/ScheduleAllTasksActivity.java)
  wires the visible Add control in [layout bd](../../archived/decoded/res/layout/bd.xml)
  to `/schedule/newtask`. [M220 ScheduleNewTaskActivity](../../reference/source/com/mimikko/schedule/activity/ScheduleNewTaskActivity.java)
  and [layout bf](../../archived/decoded/res/layout/bf.xml) use the first
  twelve `ScheduleType` entries in three columns. A tile constructs the
  default with `ScheduleUtils.produceSchedule` and opens `/schedule/edit`
  with `initSchedule=true` and request **2233**. Only that request with
  `RESULT_OK=-1` finishes M220; an editor cancellation is not a Save.
- [M219 ScheduleActivity](../../reference/source/com/mimikko/schedule/activity/ScheduleActivity.java)
  and [layout bc](../../archived/decoded/res/layout/bc.xml) put the day,
  year/month and weekday in the date hot area. Its click jumps to Today
  only if a different day is selected. The separate header control
  (`yx` in [strings.xml](../../archived/decoded/res/values/strings.xml),
  返回列表) closes the calendar. `bkr.oB` pads single digits; the Chinese
  header is `yyyy,MM月` with the source weekday names. The
  [day fragment](../../reference/source/def/ScheduleFragment.java)
  enables the adapter mode that suppresses editing, disables swipe and
  hides the switch.
- Layout bc declares the Calendar floating Add **GONE**. The
  [tracked Smali](../../archived/decoded/smali_classes2/com/mimikko/schedule/activity/ScheduleActivity.smali)
  assigns, wires and tints it but does not show it. Its listener would
  open the generic M220 route without a selected-date argument. This
  does not justify exposing it or guessing a visibility rule. Keep
  visible M217 Add and confirm Calendar Add visibility in a paired run.

## Candidate

**Duty roster → New task → template → editor**. The same secure picker
sits under the editor, with its original choices and custom-title
default. Form Back or Cancel, failed editor opening and storage errors
do not become positive results. Only the current editor's acknowledged
Save closes the picker and requests a roster refresh; obsolete,
wrong-code, duplicate and retired results are ignored. Existing journal
observation still updates real data independently of the return.
Configuration teardown retires the in-process picker rather than
replaying an interrupted edit. A pending confirmed write still belongs
to the existing Planner, not to the picker.

**Duty roster → Calendar**. The header uses the date hot region and an
explicit **Back to task list** control. Browsing week strips alone does
not change the selected day. Selection and the read-only projection
remain linked across day taps, swipes and refreshes. No Add or edit
controls were exposed, no date extras were added, and recurrence, alarm
and permission boundaries remain with their current owners. The
candidate still uses secure dialogs and not the original Activity stack
or art.

## Verification and replay

The focused [M220 result suite](../../tests/ci/test_roster_task_return.py)
and [M221 form probe](../../tests/ci/test_schedule_form.py) use synthetic
inputs only. The editor probe separates positive committed Save from
dismissal, stale and unconfirmed outcomes. The scoped runs also passed existing roster gestures/confirmation,
alarm generation and tone-store checks, Java source against API 35,
and AAPT2 resource compilation for the two locale tables. These are
host and compile checks only. No APK, device or official runtime was
exercised.

On an isolated Android target with synthetic tasks: cancel a template
edit and confirm focus returns to its tile; save once and check list
and cold reopen; return from nested date/time and audio pickers; open
Calendar, browse a separate week, tap another day, tap the date header
and explicit list return. Check original visibility, visual state,
rotation, focus and off-screen Save separately from alarm delivery.
Device and paired L1: **NOT_RUN**.
