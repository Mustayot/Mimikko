package com.android.launcher3;

import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.os.UserHandle;

import com.android.launcher3.LauncherSettings.Favorites;

import java.util.Arrays;

/** An exact saved widget slot and its optional typed destination; never derived from returned extras. */
public final class WidgetRestoreSlot {
    public final long id;
    public final int boundStatus;
    private final int widget, status, x, y, w, h;
    private final long screen, serial, destinationRevision;
    private final ComponentName provider;
    private final UserHandle user;

    WidgetRestoreSlot(LauncherAppWidgetInfo item, long serial, long destinationRevision,
            boolean requiresConfiguration) {
        boundStatus = requiresConfiguration ? LauncherAppWidgetInfo.FLAG_UI_NOT_READY
                : LauncherAppWidgetInfo.RESTORE_COMPLETED;
        id = item.id;
        widget = item.appWidgetId;
        status = item.restoreStatus;
        x = item.cellX;
        y = item.cellY;
        w = item.spanX;
        h = item.spanY;
        screen = item.screenId;
        provider = item.providerName;
        user = item.user;
        this.serial = serial;
        this.destinationRevision = destinationRevision;
    }

    public boolean matches(LauncherAppWidgetInfo item) {
        return item.id == id && item.itemType == Favorites.ITEM_TYPE_APPWIDGET
                && item.container == Favorites.CONTAINER_DESKTOP && screen == item.screenId
                && x == item.cellX && y == item.cellY && w == item.spanX && h == item.spanY
                && widget == item.appWidgetId && status == item.restoreStatus
                && item.bindOptions == null
                && provider.equals(item.providerName) && user.equals(item.user);
    }

    public boolean commit(ContentResolver resolver, int newId) {
        boolean finishing = newId == widget;
        if (serial < 0 || newId <= 0 || (finishing
                && (status != LauncherAppWidgetInfo.FLAG_UI_NOT_READY
                        || boundStatus != LauncherAppWidgetInfo.RESTORE_COMPLETED))) return false;
        ContentValues values = new ContentValues();
        values.put(Favorites.APPWIDGET_ID, newId);
        values.put(Favorites.RESTORED, boundStatus);
        // Use the table URI: native LauncherProvider does not accept WHERE on an item URI.
        String selection = Favorites._ID + "=? AND " + Favorites.ITEM_TYPE + "=? AND "
                + Favorites.CONTAINER + "=? AND " + Favorites.SCREEN + "=? AND "
                + Favorites.CELLX + "=? AND " + Favorites.CELLY + "=? AND "
                + Favorites.SPANX + "=? AND " + Favorites.SPANY + "=? AND "
                + Favorites.PROFILE_ID + "=? AND " + Favorites.APPWIDGET_PROVIDER + "=? AND "
                + Favorites.APPWIDGET_ID + "=? AND " + Favorites.RESTORED + "=? AND "
                + "NOT EXISTS (SELECT 1 FROM " + Favorites.TABLE_NAME + " WHERE "
                + Favorites.ITEM_TYPE + "=? AND " + Favorites.APPWIDGET_ID + "=?"
                + (finishing ? " AND " + Favorites._ID + "<>?" : "") + ")";
        String[] args = {Long.toString(id), Integer.toString(Favorites.ITEM_TYPE_APPWIDGET),
                Long.toString(Favorites.CONTAINER_DESKTOP), Long.toString(screen),
                Integer.toString(x), Integer.toString(y), Integer.toString(w), Integer.toString(h),
                Long.toString(serial), provider.flattenToString(), Integer.toString(widget),
                Integer.toString(status), Integer.toString(Favorites.ITEM_TYPE_APPWIDGET),
                Integer.toString(newId)};
        if (finishing) {
            args = Arrays.copyOf(args, args.length + 1);
            args[args.length - 1] = Long.toString(id);
        }
        if (destinationRevision > 0) {
            // The queued writer may run after park/re-add. A preceding lookup would race the
            // UPDATE; qualify generation and screen in the same SQLite statement as the slot CAS.
            selection += " AND EXISTS (SELECT 1 FROM " + CompanionPageTopologyStore.TABLE
                    + " WHERE id=1 AND revision=? AND (present=1 OR CAST(? AS INTEGER)<>"
                    + CompanionPageTopology.COMPANION + "))"
                    + " AND EXISTS (SELECT 1 FROM " + CompanionPageTopologyStore.SCREENS + " WHERE _id=?)";
            int count = args.length;
            args = Arrays.copyOf(args, count + 3);
            args[count] = Long.toString(destinationRevision);
            args[count + 1] = Long.toString(screen);
            args[count + 2] = Long.toString(screen);
        }
        // A missing typed table fails on the worker without a write. No marker needed for legacy.
        return resolver.update(Favorites.CONTENT_URI, values, selection, args) == 1;
    }
}
