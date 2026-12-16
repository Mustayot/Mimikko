# P3 Overview: add a blank page

L3 MimikkoWorkspace mounts an edit-only trailing page `-200` (not the
item-drag page `-201`). Its normal Add action allocates an ordinary screen
immediately before the edit page and stores the resulting order. The original
layout ma joins the Adds label aet, the 40dp qn mark and the translucent
selector ak. This is a navigation action inside the existing Overview, not a
new gesture.

The maintained implementation turns that temporary page into a single
focusable action. It can move with the Overview pager but is not a drop
target, an ordinary reorder destination or a selectable default Home.
On Add, only the matching settled, focused, non-dragging page can allocate and
select the new ordinary ID. The existing screen-order writer omits negative
IDs; leaving Overview removes the action without writing. A canceled/stale
click or failed ID allocation does not create a page. The stock drag
extra-page behavior is kept separate.

An added blank page is not an exception to ordinary pruning. To retain an
unoccupied page on a cold reopen, select it as Home before leaving Overview,
or populate the page using the normal desktop actions. The special original
Add/Remove Companion branch remains outside this recovery; the current
Companion and Services pages stay reserved.

Host coverage checks the exact mutable page order, reserved and transient IDs,
two repeated arrivals of a click, stale ownership, failed allocation and
a clean exit. The pager refreshes the Overview clamp from valid laid-out page
offsets before restoring selection; hierarchy callbacks can still see old
offsets. The host free-scroll probe executes the pinned pager methods in LTR
and RTL through first and second Add, a count-neutral layout rebuild, and
return to the selected ordinary page. It controls for invalid layout and
non-free-scroll reordering. Android layout animation/focus, dragging, and
official 2.7.6 runtime comparison were not run.
