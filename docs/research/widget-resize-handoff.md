# P8: move an existing widget, then resize it

**Provisional source-backed restoration (#12/#13/#33).** This concerns an already placed Home widget
moved to an accepted desktop cell. It does not open a provider, change
Android bind/setup/restore, or issue a new drag from another app.

The [L3 Workspace drop](../../reference/source/com/android/launcher3/Workspace.java#L2204-L2222)
creates a delayed resize callback only for a resizable widget on the desktop,
not for the dock, a provider with no resize mode, or an accessible drag.
[Workspace$24](../../archived/decoded/smali/com/android/launcher3/Workspace$24.smali#L47-L75)
checks that the page is no longer moving before showing the frame around that
same widget and assigned cell. [AppWidgetResizeFrame](../../reference/source/com/android/launcher3/AppWidgetResizeFrame.java#L104-L128)
opens the widget's existing cell range for resize. It uses native edge grips
and slot constraints; frame removal finishes the existing native transaction.

The inherited delayed callback also runs through pager completion, drop
animation and spring-loaded return. It does not currently verify that the
old view still owns its captured widget and page when it finally executes.
The maintained callback now holds the exact moved host view, bound item,
widget ID and provider object, plus the destination page and screen ID.
Only the same attached current page and native widget container can open the
frame, once. A later drag, lost focus/visibility or a page rebind/detach
retires the handoff. If the native drag callback arrives while Home is still returning, a separate
slot holds that delivered drop until Workspace state, pager or drag settles.
This does not rely on a second drop callback; the ordinary native slot has
already been cleared on the same-cell path. Canceled returns and transitions
to another surface retire it. There is no timer, retry loop, or authorization
without a native delivery. New installation,
configure/cancel, accessible drag and the native grips, occupancy and
commit methods are unchanged.

The [native callback probe](../../tests/analysis/run-widget-resize-handoff-probe.py)
runs the actual patched successful-drop branch and callback with synthetic
view/provider owners. The predecessor opened a frame for a removed widget;
the candidate checks continuous and adjacent-page movement, interrupted or
rebound widgets, no auto frame for dock or accessible drag, duplicate
completion, and still-eligible replacement. The predecessor also failed when
the native drag animation delivered only once before Home state settled:
Resize never appeared. The combined probe runs the pinned same-cell return,
drop completion, drag callback and state/page completion methods in that
order, including cancellation and owner loss. The pinned
production source fingerprint and whole patch apply/reverse checks passed.
Installed Android dragging, handle/occupancy and provider runtime and paired
official 2.7.6 comparison were not run.
