package com.android.launcher3;

import android.content.ComponentName;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.os.UserHandle;

import com.android.launcher3.LauncherSettings.Favorites;

/** An exact saved ordinary widget slot; never derived from returned activity extras. */
public final class WidgetRestoreSlot {
    public final long id;
    private final int widget, status, x, y, w, h;
    private final long screen, serial;
    private final ComponentName provider;
    private final UserHandle user;

    WidgetRestoreSlot(LauncherAppWidgetInfo item, long serial) {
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
        if (serial < 0 || newId <= 0 || newId == widget) return false;
        ContentValues values = new ContentValues();
        values.put(Favorites.APPWIDGET_ID, newId);
        values.put(Favorites.RESTORED, LauncherAppWidgetInfo.RESTORE_COMPLETED);
        // Use the table URI: native LauncherProvider does not accept WHERE on an item URI.
        String selection = Favorites._ID + "=? AND " + Favorites.ITEM_TYPE + "=? AND "
                + Favorites.CONTAINER + "=? AND " + Favorites.SCREEN + "=? AND "
                + Favorites.CELLX + "=? AND " + Favorites.CELLY + "=? AND "
                + Favorites.SPANX + "=? AND " + Favorites.SPANY + "=? AND "
                + Favorites.PROFILE_ID + "=? AND " + Favorites.APPWIDGET_PROVIDER + "=? AND "
                + Favorites.APPWIDGET_ID + "=? AND " + Favorites.RESTORED + "=? AND "
                + "NOT EXISTS (SELECT 1 FROM " + Favorites.TABLE_NAME + " WHERE "
                + Favorites.ITEM_TYPE + "=? AND " + Favorites.APPWIDGET_ID + "=?)";
        String[] args = {Long.toString(id), Integer.toString(Favorites.ITEM_TYPE_APPWIDGET),
                Long.toString(Favorites.CONTAINER_DESKTOP), Long.toString(screen),
                Integer.toString(x), Integer.toString(y), Integer.toString(w), Integer.toString(h),
                Long.toString(serial), provider.flattenToString(), Integer.toString(widget),
                Integer.toString(status), Integer.toString(Favorites.ITEM_TYPE_APPWIDGET),
                Integer.toString(newId)};
        return resolver.update(Favorites.CONTENT_URI, values, selection, args) == 1;
    }
}
