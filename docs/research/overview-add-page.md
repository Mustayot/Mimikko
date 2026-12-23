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
or populate the page using the normal desktop actions. The special original physical Add/Remove Companion branch is not equivalent
to ordinary deletion. The current Companion and Services screen IDs stay reserved;
see the independent presentation recovery below.

Host coverage checks the exact mutable page order, reserved and transient IDs,
two repeated arrivals of a click, stale ownership, failed allocation and
a clean exit. The pager refreshes the Overview clamp from valid laid-out page
offsets before restoring selection; hierarchy callbacks can still see old
offsets. The host free-scroll probe executes the pinned pager methods in LTR
and RTL through first and second Add, a count-neutral layout rebuild, and
return to the selected ordinary page. It controls for invalid layout and
non-free-scroll reordering. Android layout animation/focus, dragging, and
official 2.7.6 runtime comparison were not run.


## Optional Companion presentation in Overview

**PROVISIONAL #11/#12, not physical page parity.** Overview can remove the
Companion presentation and role controls, then re-add them explicitly. The
local Launcher database stores membership and a monotonic revision separately
from workspace screen IDs, preferences, and role selection. Existing installs
start present with the same ordinary no-source safeguards. A failed write does
not retire the current owner. An old click, role control, touch observer, or
wardrobe visit cannot operate the replacement. A cold absent bind keeps Services
and the original structural workspace page while creating no Companion underlay.

The candidate does not delete or move screen 0, remove shortcuts or widgets,
change the selected Home, reset a saved appearance, import a role or grant
readiness. Services keeps the same local card owner while the Companion switches;
role-specific Check-in remains role-owned. The maintained structural page may
remain visible when the presentation is absent. This differs from the donor's
separate optional screen ID 1000, its insertion/removal order and special page
transition; a separate source-backed physical page model and matched Android
verification are still required before claiming parity.

Host tests use the exact store with disposable file SQLite, the exact Launcher
membership and touch paths from the materialized pinned Launcher3 overlay with
Android peers, and the Services owner with independent role-control slots.
Standalone Home runs the native probe against the generated Java, and the probe
parses the complete Launcher, CellLayout and Workspace files before exercising
the relevant methods. The combined cold-state journey tests ordinary
page and Services preservation, rollback, duplicate attempts, stale input,
separate controls and explicit re-add. Native device rendering, threading and
focus, paired 2.7.6 behavior and original playback remain **NOT_RUN**.
