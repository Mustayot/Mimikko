# P8: move an existing widget, then resize it

Source scope (#12/#13/#33). This concerns an already placed Home widget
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
Narrow scope: keep the existing successful Move + Resize sequence and the
native resize transaction, but never install an obsolete/repeated frame
after focus loss, replacement or a newer drag. Qualification is via the
exact pinned Launcher3 callback and synthetic native-owner doubles. Installed
Android and paired official 2.7.6 remain NOT_RUN.
