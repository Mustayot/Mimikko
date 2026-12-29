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
or a confirmed skin match.

## Task list and template surface

[Verified, L3 static] [M217 bd](../../archived/decoded/res/layout/bd.xml)
keeps the visible Add button separate from the scrolling list: bottom 33 dp,
end ft (20 dp), f0 plus glyph and 100 dp bottom clearance. In M220,
[the adapter](../../reference/source/com/mimikko/schedule/adapters/ScheduleNewTaskListAdapter.java)
pairs each [ScheduleType](../../reference/source/com/mimikko/mimikkoui/schedule_library/enums/ScheduleType.java)
with its icon and label. [The decoration](../../reference/source/com/mimikko/schedule/b.java)
divides the width left by three 107 dp cards into four gutters.
[gr](../../archived/decoded/res/layout/gr.xml) uses a 127 dp card, pu white
10 dp corners, 53 dp image with a 20 dp top inset and 18 dp gap to the
16 sp caption. [bf](../../archived/decoded/res/layout/bf.xml) uses c_ pink
before any custom skin.

[Provisional] Services or a Home schedule shortcut → **Duty roster** →
**+** or **Calendar**. [M217](../../app/src/main/res/layout/roster_home.xml)
keeps both controls in the same host while rows refresh. A covered, detached
or paused owner cannot start another picker. Closing an editor without saving
still returns to its template, not to a new picker. Leaving the picker requests
focus on Add. The calendar itself keeps its hidden-Add rule. The journal,
notification controls, recurrence and alarms are unchanged.

[Template cards](../../app/src/main/java/org/mimikko/launcher/planner/RosterTemplates.java)
use the available window width and a minimum 4 dp gutter on narrow screens.
The 127 dp height is a minimum; labels can wrap. The local Classic profile
binds all twelve archived marks and f0 through the existing digest-checked
[private staging](../../app/local-classic.gradle), not copied source assets.
Ordinary builds use labeled cards without template artwork and a plain plus.
A 56 dp platform action, secure full-window dialog, advisory text, adaptive
spacing and cancel action are maintained adaptations, not pixel or runtime
claims. Full custom skin and Activity stack parity remain unverified.

[Verified, host] [Surface tests](../../tests/ci/test_roster_surface.py)
failed on the parent without the fixed actions and private art. They check
the sibling controls and join declaration order through L3 resource IDs to
the twelve vector digests and Chinese labels. [Owner checks](../../tests/ci/test_roster_task_return.py)
exercise the dispatch methods, picker, layout arithmetic and template
callbacks with UI doubles, including cancellation, refusal of stale controls,
and dismissal while pending. Scoped AAPT2 and API 35 checks cover source
and resources, not Android rendering. No current first-run replay exercises
this route. On device, scroll past the first rows, activate both commands,
check the last switch and permissions remain reachable, test large text,
TalkBack, rotation and both layout directions, then compare all twelve
cards and returns against a paired 2.7.6 run.

## Ordinary native calendar surface

**PROVISIONAL #14/#33.** Home's schedule shortcut and the Services card
still open the same M217 roster; its Calendar action opens this M219 surface.
[The Calendar layout](../../app/src/main/res/layout/roster_calendar.xml)
recovers the 60 dp minimum header, 47/16 sp date hierarchy, separate
date/Today target and end-aligned text Back to list from bc. The 16 sp
Return uses dark rose ink for 5.04:1 on the base pink, rather than the
original white at 2.95:1. Insets, touch targets, variable text height and
the secure dialog remain maintained
platform adaptations, not equivalence to the original Activity.

The week strip binds seven equally weighted l0 cells from gq, in the
existing Sunday-first order. In each cell the weekday is above the
30 dp date disc. The 2 dp task mark sits under the date *inside* the disc,
uses the displayed date's foreground (base pink for the selected day),
and is gone if there are no tasks. XML binds the unskinned L3 c_ pink;
no new artwork, theme indirection or vendor resource set is installed.
Independent week browsing, the selected-day pager, Today, and read-only
rows retain the same owners. Neither entry grants new permissions,
accesses remote data, adds tasks from Calendar or changes any reminder.

[Surface controls](../../tests/ci/test_roster_calendar_surface.py) compare
the active layouts and caller/return seams with pinned bc/gq/l0 inputs.
Compare actual thin marks, palette and target bounds at narrow width,
large text/RTL, footer return, system Back and repeated opening. Android
inflation, TalkBack and paired official 2.7.6 are **NOT_RUN**.

## Native day navigation from the Assistant

[PROVISIONAL #14/#33] The original [Assistant page](../../reference/source/com/mimikko/servant/function/servant/ServantPageActivity.java)
opens /schedule/alltasks, and the [M219 calendar](../../reference/source/com/mimikko/schedule/activity/ScheduleActivity.java)
binds a 28-item day ViewPager independently of the scrolling four-week strip.
The activity applies the header and selected indicator from onPageSelected.
The ordinary local Assistant page → Duty roster → Calendar now also uses
that native day selection callback. Previously, both controls waited for a
RecyclerView idle/layout snapshot. Browsing the upper strip still does not
change the day. Choosing a date, swiping a day or returning to Today updates
the day and header together without waiting for the week strip to settle.
A late or covered day callback cannot change the selected date; a covered
move is re-anchored to the last owned date when focus returns. Back to task
list returns through the existing M217 owner, not another navigation stack.

Existing local tasks and date markers use the same date projection and live
journal refresh. Day pages retain their read-only controls and the four-week
range; no new permission, provider, record, alarm or character input is
involved. The maintained secure calendar dialog and native support adapter
are not the original FragmentPagerAdapter screen stack.

[Host callback checks](../../tests/ci/test_roster_task_return.py) drive the
production day-selection binding, including a genuine pager callback before
scroll-idle, independent week browsing, a tap/Today return, refresh, and
late/covered callbacks. [Layout checks](../../tests/ci/test_roster_calendar_surface.py)
verify the native day widget versus the still independent week strip. Android
focus/animation, physical gestures, TalkBack and paired official 2.7.6 are
**NOT_RUN**.

## Return to the open Calendar after Activity recreation (M219)

**PROVISIONAL #14/#33.** The original
[Calendar layout](../../archived/decoded/res/layout/bc.xml#L12-L14)
gives the week RecyclerView and day ViewPager separate saved-state identities.
[ScheduleActivity](../../reference/source/com/mimikko/schedule/activity/ScheduleActivity.java#L123-L172)
binds the adapters at Today before the hierarchy is restored.
[RecyclerView](../../reference/source/android/support/v7/widget/RecyclerView.java#L836-L861)
restores its pending layout anchor, then the
[ViewPager](../../reference/source/android/support/v4/view/ViewPager.java#L1009-L1033)
restores the current page. The installed listener calls
[`ot(i)`](../../reference/source/com/mimikko/schedule/activity/ScheduleActivity.java#L312-L329):
a later-week page jumps the strip and invalidates its pending anchor in the
[layout manager](../../reference/source/android/support/v7/widget/LinearLayoutManager.java#L599-L607).
A current-week selection does not force that jump. This is a source trace,
not an installed observation of the event order.

The maintained Calendar is a separate window owned by the Roster Activity,
so its selected date and settled strip need explicit instance state. A
replacement Activity opens it once after the resumed, shown and attached
Roster regains focus and has rendered its rows. Keep the independently
parked strip when the selected date is in the current week; align to the
selected week for a later-week date. Date identity is bounded to the current
28-day grid; a stale date is not reinterpreted as a new one after rollover.
Back still returns to the list, a fresh open starts at Today, and a pending
restore never writes guide acknowledgment, a draft, journal data or alarms.
Day-list reading offsets remain scoped to a mounted Calendar visit.

[Host](../../tests/ci/test_roster_calendar_recreation.py) compiles the real
Activity state/focus hooks, Roster ownership callbacks and Calendar
window/strip behavior with synthetic Android windows. The exact parent
failed to save open Calendar date/strip state. Verify rotation while browsing
an independent week, after selecting a later-week day, and on both sides of
the restore/focus ordering in an authorized Android comparison. Android
recreation, TalkBack, process death and paired official 2.7.6 are **NOT_RUN**.

## Keep the reading position of each day (M219)

**PROVISIONAL #14/#33.** After scrolling through a long day in
**Services → Duty roster → Calendar**, browse to a distant date and return
to the first day. In L3, [ScheduleActivity.awJ and its inner
adapter](../../archived/decoded/smali_classes2/com/mimikko/schedule/activity/ScheduleActivity%241.smali)
use a 28-page FragmentPagerAdapter. The [adapter](../../reference/source/android/support/v4/app/FragmentPagerAdapter.java#L46-L72)
detaches offscreen fragments and reattaches the same tag. The
[fragment manager](../../reference/source/android/support/v4/app/FragmentManagerImpl.java#L851-L866)
saves the view hierarchy before destroying its views, then
[the fragment](../../reference/source/android/support/v4/app/Fragment.java#L291-L305)
restores it. Each [day layout f6](../../archived/decoded/res/layout/f6.xml)
has its own identified RecyclerView; its
[LinearLayoutManager](../../reference/source/android/support/v7/widget/LinearLayoutManager.java#L120-L152)
saves the visible row and edge offset. This is static L3 continuity
evidence, not a paired observation of the archived or official app.

The maintained pager keeps each day's vertical reading position within
one Calendar visit, even if reaching another week removes that day's view.
Restoration happens after the new day's task list is laid out and clamps
to its actual range. A view retired before layout keeps its pending
position, and an obsolete view cannot replace the current date's position.
This retains the vertical pixel position in the maintained ScrollView,
not the donor RecyclerView's item anchor when the row content changes.
Opening a new Calendar still starts fresh. The selected day, week
strip, Today, and read-only task projection keep their existing owners.
No reminder, alarm, settings or storage work is triggered by navigation.

[Host](../../tests/ci/test_roster_task_return.py) executes the production
day adapter and pager callbacks with viewport doubles and synthetic rows.
On the previous revision a 173 px reading position returned at 0 after a
distant day and back. The candidate checks both dates independently,
return before first layout, retired views, a shortened list, returning
to top and a separate Calendar visit. Actual Android scroll physics,
TalkBack and paired official 2.7.6 remain **NOT_RUN**.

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

## M221 live edit preview

Roster → New task → template, or edit an existing roster row. The native
form shows its template name, draft time and reminder text together. Fixed
templates show the reminder without an editable title row. Custom reminder
text updates while typing; tapping the label focuses the end, and Clear
only empties the draft. Reopening an existing custom roster alarm positions
the caret at the end of the exact saved text without a focus request or
keyboard launch (L3 `awQ`). New, fixed-template and generic-local editors
do not acquire that selection behavior. Accepted picker changes refresh the time, not the
journal. An already dismissed picker cannot replace the current edit.
Cancel discards the draft; only the existing explicit Save writes it.
Unclassified local reminders retain their prior generic form.

The [L3 editor](../../reference/source/com/mimikko/schedule/activity/ScheduleEditActivity.java)
provides the template label/document, confirmed time, title watcher,
separate title-row focus and clear paths (awT, awP, axb, awX). This is a
platform-control restoration, not the original skin, illustration or animation.
The [host probe](../../tests/ci/test_schedule_form.py) exercises draft preview,
retired picker results, cancel and single-write Save. Android IME, rendering,
rotation and comparison against official 2.7.6 remain **NOT_RUN**.


## Ordinary templated reminder page (M221)

**PROVISIONAL #14/#33.** The Assistant's Duty roster opens the same form
from a new template or an existing templated reminder. The original
[be layout](../../archived/decoded/res/layout/be.xml) and
[ScheduleEditActivity awT/awP/aca/axc](../../reference/source/com/mimikko/schedule/activity/ScheduleEditActivity.java)
put Back and Save at the top, then show the template mark, template name,
reminder and 40 sp time. The form places editable Title before Signal and
Vibration, then Time and the applicable recurrence/date controls.

The maintained secure page uses that order and keeps Back and Save available
above a scrollable form. The fixed bar is a platform adaptation: the L3
bar was inside its scroll view. It uses accessible text actions, not the
historical glyphs or skin. When the existing private build already supplies a
verified mark for the same template, the preview displays it at 110 dp.
The ordinary no-art build has no reserved blank art area. No new art is
staged or bundled. Fixed one-time and fixed repeating templates retain
their respective date and weekday controls without acquiring a Custom
title or mode choice. Unclassified Planner reminders keep the prior
dialog, platform pickers and field order.

Back from a child picker returns to the same unsaved page. Neither Back
nor a covered, detached or retired control can save. The existing exact
draft, journal generation, Save acknowledgement and template-picker return
remain in charge; no notification, permission, media, alarm or storage
authority changes. [The page probe](../../tests/ci/test_schedule_editor_page.py)
runs the production constructor and window callbacks with Android doubles,
including the unchanged generic editor. Actual Android layout, insets,
IME, gestures, TalkBack and paired official 2.7.6 are **NOT_RUN**.


## Resume reading the Duty roster after Activity recreation (M217)

[Verified, L3 static] [bd](../../archived/decoded/res/layout/bd.xml) gives
the roster RecyclerView its own ID. [ScheduleAllTasksActivity.aca](../../archived/decoded/smali_classes2/com/mimikko/schedule/activity/ScheduleAllTasksActivity.smali#L299-L326)
binds a LinearLayoutManager to that same view. The bundled
[RecyclerView saves and restores its layout-manager state](../../reference/source/android/support/v7/widget/RecyclerView.java#L837-L865);
[LinearLayoutManager](../../reference/source/android/support/v7/widget/LinearLayoutManager.java#L120-L152)
records the visible row and edge offset. These are static source findings,
not a device observation of either app.

[Provisional] Open Duty roster from Services, scroll the task list, then
return to the same Activity visit after Android recreates it. The roster
ScrollView has its own saved-state ID, so Android's existing hierarchy
state restores and clamps its vertical offset when the list lays out.
Opening a fresh roster still starts at the top. This is a viewport pixel
offset, not the donor's row-based anchor when item heights or ordering
change. The Calendar and Add stay outside the scroller. No editor draft,
reminder, layout order, permission or durable storage changes.

[Verified, host] The [exact state probe](../../tests/analysis/run-roster-scroll-state-probe.py)
runs the maintained Activity save hook and the pinned public API 35
View/ScrollView state and layout methods with synthetic rows. The prior
layout recreated at 0 px after a 173 px read. The identified list returns
to 173 px, clamps a shorter list to 105 px, and leaves empty and fresh
visits at the top. This is not a real process death, a device run or
paired official 2.7.6 evidence; these remain **NOT_RUN**.

## Task identity from roster to Calendar (M217 / M219)

[Verified, L3 static] [ScheduleListAdapter](../../reference/source/com/mimikko/schedule/adapters/ScheduleListAdapter.java)
uses the same row for the task list and the Calendar day page. It binds a
separate time, template label, repeat description and template icon.
[`item_list_schedule` 0x7f0d0101](../../archived/decoded/smali_classes2/com/mimikko/schedule/c$l.smali)
is [g9](../../archived/decoded/res/layout/g9.xml): 47 dp mark, 23 sp clock,
13 sp label and 12 sp repeat description. [bkr.b](../../archived/decoded/smali_classes3/def/bkr.smali)
distinguishes Once, Every day, Workdays and the selected weekdays. The Calendar
binds the same read-only row without the toggle or management actions.

[Provisional] Open Duty roster from Services, a Home schedule shortcut or
Planner. Source-named template rows now show their identity and recurrence
in both views: for example, a weekly Custom task keeps the visible reminder
separate from its type, and an Appointment shows Once. Switching from the
task list to next week's day page retains the same recurring task identity.
Old untyped journal entries keep their literal labels and do not acquire a
template; duplicate reminder text is not shown twice. The source does not
show custom reminder text in this row; keeping distinct local text and
the truthful scheduler status is an intentional native adaptation.
The original 47 dp mark uses the existing private, digest-checked M220
art path. The ordinary package omits it, with no blank placeholder. Rows can
expand for text and keep the existing switch, edit and swipe hit areas. No
recurrence, alarm, transaction, permission, or activity ownership changes.

[Verified, host] [Production binding probe](../../tests/ci/test_roster_row_identity.py)
checks a custom recurring task in both views, a fixed once task and untyped
legacy reminder, exact private-art mapping, ordinary no-art fallback, and no
toggle in the Calendar. The original maintained row failed the Custom identity
and art-containment negatives. Installed layout/accessibility, actual touch and
paired official 2.7.6 are **NOT_RUN**.


## M221 date and time picker return

[Verified, L3 static] [ScheduleEditActivity.awY / awZ](../../reference/source/com/mimikko/schedule/activity/ScheduleEditActivity.java)
opens separate bottom sheets seeded from the current draft. Time uses
the [lr](../../archived/decoded/res/layout/lr.xml) pair with a colon between
two noncyclic 150 dp wheels: 00–23 and 00–59. Date uses the
[lp](../../archived/decoded/res/layout/lp.xml) year/month/day wheel and the
current year through current year + 20. The
[bkr factory](../../archived/decoded/smali_classes3/def/bkr.smali) fills their
values; the date widget updates the day values when the year or month
changes. The bottom [dialog](../../archived/decoded/smali_classes2/com/mimikko/schedule/view/a.smali)
sets 300 dp height and the [lq container](../../archived/decoded/res/layout/lq.xml)
places OK in the fixed order above the wheel. A sheet dismissal is not a
form Save.

[Provisional] Duty roster → New task → template, or tap an existing roster
task. Time opens two native 24-hour number wheels regardless of the device's
12-hour preference. Date for a one-time task uses three wheels, adjusts for
short months and leap years, and keeps an existing out-of-frame year
visible instead of changing an already saved date when opened. OK returns
only that selection to the same draft and refreshes the form. Back or an
outside tap leaves the draft unchanged; OK is blocked while a wheel
reports touch-scroll or fling, or when its window is no longer current and
focused. Returning still requires the existing explicit Save to update the
journal. Generic untyped Planner reminders keep their usual Android clock
and calendar. This adds no change to scheduling, date validation, time-zone
handling, alarm modes, permissions, or the read-only Calendar.

The maintained shell gives the 150 dp wheel area, bottom anchor and
approximately 300 dp surface with short-window scrolling. Android's
public NumberPicker wheel rows, fonts, drawing and adjustment animation
are not the donor's five-curved-row renderer, exact snap timing or skin.
English/Chinese headings and accessibility labels describe the actual
controls. Installed rendering, multiwheel gesture timing, narrow screens,
RTL, TalkBack and comparison against official 2.7.6 are **NOT_RUN**.

[Verified, host] The [editor probe](../../tests/ci/test_schedule_form.py)
uses the actual time/date callbacks invoked from the opened form. The old
editor failed the template route while keeping the generic route. The
[sheet probe](../../tests/ci/test_schedule_date_time_sheet.py) compiles and
runs the full maintained class with UI doubles: hour/minute bounds, date
range, leap and shorter-month clamping, multiwheel movement, lost focus,
stale and dismissed callbacks, and one confirmed result. The existing
form probe also checks preview, Cancel, and explicit one-time Save.

## M219 first calendar visit

The L3 ScheduleActivity.abY call passes `has_showed_hot_area`, the calendar
frame and `schedule_hot_area_bg` to bkr.a(Activity, String, int, int, int).
That method checks a boolean, inflates the otherwise empty lt frame, mounts
the full-size background and only then persists the flag. The guide's tap
removes the overlay rather than selecting Today or a task. The separate date
control retains its existing meaning after dismissal.

The isolated local classic build stages the pinned a2p nine-patch. The
ordinary build uses an explicit instructional label without reproducing the
art. The dialog mounts the guide in the visible calendar content area;
status-bar tint, device insets, accessibility focus, pixels and paired
official 2.7.6 behavior are NOT_RUN. No date, reminder or alarm is written.


## Private skin on the roster route

**PROVISIONAL M217/M219/M220/M221.** L3 BaseSkinActivity.aeq applies the
selected skin to the window background. ScheduleAllTasksActivity.o tints the Add
action. ScheduleActivity.o and ScheduleNewTaskActivity.o use the custom toolbar
overlay (resource ld, #66ffffff); on that same calendar,
ScheduleTabLayoutAdapter.convert also applies ld to the week strip and oz takes
the selected number/task-dot color from the active skin. Unselected numbers and
dots remain white. ScheduleEditActivity.o binds the reminder mode and vibration
controls. M220's eP(true) requests visible navigation in
BaseActivity. These are source contracts, not installed 2.7.6 evidence.

The existing secure roster, calendar, twelve-template grid and reminder editor
now share the private local Settings picture, blur and opacity. The template
has a fixed native Back/title above the grid rather than a platform Cancel
footer. Existing masked/readable paper, roster list heading contrast, text
contrast and platform tints are adaptations; icons, date selection, calendar
Add visibility, alarm persistence and template results are unchanged. While a
window is covered its private paint is retired, including attached calendar
weeks; cached weeks rebind to the current palette on attachment. Returning
reads the current selection without deleting the saved file. This does not style general Notes
or alarm pages. Paired device pixels, system bars, navigation and runtime
transitions are NOT_RUN; the existing replay does not visit these pages.
