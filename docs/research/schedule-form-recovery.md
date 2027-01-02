# Editing a local scheduled reminder

**PROVISIONAL, #14 and #13.** M220 chooses a task type and M221 edits a draft.
Keep a requested alarm separate from an actual M222 delivery.

## Source and route

[verified, L3 static] [ScheduleNewTaskActivity](../../reference/source/com/mimikko/schedule/activity/ScheduleNewTaskActivity.java)
chooses a type rather than persisting a task. [ScheduleEditActivity](../../reference/source/com/mimikko/schedule/activity/ScheduleEditActivity.java)
binds time, date, the once/repeat choice and weekday strip in one form:
`awP–awR` bind fields, `awV/awW` switch date and weekday presentation,
`awY/awZ` accept date/time into the draft and `axc/axd` validate on explicit
OK. The 10-unit custom title is `a3i` in [layout be](../../archived/decoded/res/layout/be.xml).
[ScheduleType](../../reference/source/com/mimikko/mimikkoui/schedule_library/enums/ScheduleType.java)
separates fixed repeat, fixed once and custom tasks among the 12 existing
roster types. Back finishes without calling the save path.

[provisional] Planner and P9 → Duty roster share the private native form, with
the current time and date or weekday strip visible together. Date/time picker
OK changes only the checked field; the form's Save is the sole commit action.
Repeat-only types keep their weekday mode and fixed one-off types keep
their date mode. Custom keeps an editable title and the existing Sunday-first
swipe/tap strip while switching between date and repeat. Generic Planner
reminders keep editable labels and once-only behavior. A previously stored
fixed-type document is preserved. New preset tasks initialize an independent
document rather than copying the M220 tile name. The Chinese documents join
the donor `ScheduleType.getDocResId` through `ScheduleUtils.produceSchedule`
and resource IDs 0x7f1203a3–0x7f1203ae. The default English strings are
translations, not recovered English resources. The Custom document and its editing field are distinct; see below.
Newly typed Custom text is bounded to 10 UTF-16 units. An older saved custom label can be kept or edited up to its stored
width (never above the journal's 1,024-unit limit).
Other journal entries, including untyped reminders, still require a nonempty label. Back and Cancel discard the
uncommitted form; a destroyed owner does not restore or resubmit the draft.

[provisional] A new Appointment (11:00), Birthday (09:00), and Custom switched to Once
(08:00) keep today's date, even after the suggested hour. This follows the NEW branch of `ScheduleEditActivity.awQ` and its
`axd` past-date validation. Save rejects that past one-off draft until an
explicit new date or time is chosen; it does not silently make the
appointment tomorrow. Explicit Birthday re-arm, generic Planner defaults and
weekly occurrence scheduling are unchanged. At exactly the current instant
the local scheduler still requires an actually future delivery.

[provisional] Validate the future instant for a one-off reminder. A nonexistent
local clock time is rejected instead of silently shifted. If editing an
ambiguous time, retain the stored offset when still valid. The weekly draft
passes an unshifted wall-clock anchor to the recurrence code and
requires at least one weekday. If a DST transition day is skipped, a later
valid date uses the requested wall clock rather than inheriting the calendar's
shifted hour; the existing candidate selection on the gap day and ordinary
weekday/overlap policy are unchanged. A zone change between the Save tap and commit
returns the same draft for review. A stale row or an unconfirmed write can't
be retried from the old form. An acknowledged save returns to the same list,
which continues to distinguish Android's accepted request from blocked or
waiting, not guaranteed delivery.

## New Custom reminder: preview, edit and save

[The task picker](../../reference/source/com/mimikko/schedule/activity/ScheduleNewTaskActivity.java)
passes a schedule built by `ScheduleUtils.produceSchedule` with the new flag.
For Custom the L3 document is `schedule_doc_custom` (0x7f1203a5, yl), 自定义;
“Custom” is the maintained English translation. In M221, `awT` binds that
document in the preview. Only the reopen branch of `awQ` fills the editable
field; the text watcher changes the document after an edit. The local editor
therefore shows the initial document next to an empty field and commits that
document if the user explicitly saves without typing. Time/recurrence changes
do not consume it. After typing, clearing the field also clears the preview;
Save persists the empty document. Leading/trailing spaces and whitespace-only
documents survive a cold reopen. M221 `awX` clears the field, its watcher
writes the complete text to `ScheduleEntity.doc`, and `axd` validates dates
and weekday masks rather than document content. The existing journal's
`template=CUSTOM` distinguishes these EVENT bodies without a schema change.
The task row still names its type when no visible text exists; that
presentation fallback is never saved. Back discards the draft.

The native editor host probe checks the two locales, unedited Save, reopening,
explicit clear/save, padded text, and Back with Android doubles. The
[file-backed SQLite probe](../../tests/analysis/CustomScheduleSqliteProbe.java.in)
exercises the actual row read/write and generation predicates, cold reopen,
weekly edits, skip, re-arm, due claim, stale refusal and generic blank rejection. M220 tile dispatch
and the existing scheduler journal have separate host probes; actual Android
notifications, keyboard behavior and paired official 2.7.6 are NOT_RUN.

## Evidence and remaining cases

[verified, host] [Exact editor callbacks](../../tests/ci/test_schedule_form.py)
and the production draft passed 14 controls with date, time and scheduler
doubles: cancellation, field selection without writes, explicit single save,
weekly mask rejection, time zone change, success and stale/unconfirmed
outcomes. Four negative controls detect a premature commit, a second submit,
a save under a changed zone and retrying a terminal commit. Scoped Planner
Java compiled against the pinned API 35 platform and 24 verified support/test
inputs with app resource-ID stand-ins; the isolated EN/ZH schedule strings
and alarm resources linked, and 28 focused JVM cases passed.

[verified, host follow-up] [Schedule draft through journal write](../../tests/ci/test_planner_alarm_journey.py)
fixes the planner clock and asserts the due instant written by the production
`saveTask` method. On a Paris spring-forward Sunday after the gap, Daily 02:30
previously saved 03:30 Monday; it now saves Monday 02:30. Sunday-only retains
02:30 the following week. Normal same-day, weekday-only and the already
supported transition-day scheduling policy also pass. The write boundary is
a journal double; no Android alarm was requested.

[unverified] Compare creation from P9 and Planner, custom mode switching, a
fixed weekday template, title limit/IME, Back, editing with a pending alert,
denied notification permission and ordinary return on an authorized disposable
profile. Check DST, date changes, interruption and real notification delivery
separately. No APK, Android run or paired L1 comparison for this checkpoint.
M218 sound selection, vibrate, original editor artwork and alarm privilege
branches are not implemented here.
