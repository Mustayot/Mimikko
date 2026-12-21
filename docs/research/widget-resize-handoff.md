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
retires the handoff. A temporary page transition may finish and deliver the
same current drop; there is no independent timeout or retry. New installation,
configure/cancel, accessible drag and the native grips, occupancy and
commit methods are unchanged.

The [native callback probe](../../tests/analysis/run-widget-resize-handoff-probe.py)
runs the actual patched successful-drop branch and callback with synthetic
view/provider owners. The predecessor opened a frame for a removed widget;
the candidate passes 34 controls including continuous and adjacent-page
movement, interrupted/rebound widgets, no auto frame for dock or accessible
drag, duplicate completion, and still-eligible replacement. The pinned
production source fingerprint and whole patch apply/reverse checks passed.
Installed Android dragging, handle/occupancy and provider runtime and paired
official 2.7.6 comparison were not run.
