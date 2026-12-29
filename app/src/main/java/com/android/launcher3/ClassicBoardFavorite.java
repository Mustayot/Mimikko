package com.android.launcher3;

import android.content.ComponentName;
import android.content.ContentProviderOperation;
import android.content.ContentProviderResult;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.OperationApplicationException;
import android.os.Process;
import android.os.RemoteException;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.LauncherSettings.WorkspaceScreens;
import com.android.launcher3.compat.UserManagerCompat;

import java.util.ArrayList;
import java.util.Collection;

/** A board favorite uses the launcher DB, with no AppWidgetManager authorization or ID. */
public final class ClassicBoardFavorite {
    private static final String COMPONENT = "com.android.launcher3.ClassicBoardWidget";

    public static ComponentName component(Context context) {
        return new ComponentName(context.getPackageName(), COMPONENT);
    }

    public static boolean ownsRow(Context context, LauncherAppWidgetInfo board) {
        return board != null && ClassicBoardSlot.restores(component(context).equals(board.providerName),
                Process.myUserHandle().equals(board.user), board.itemType, board.appWidgetId,
                board.restoreStatus, board.id, board.container, board.screenId);
    }

    /** Reloads only the exact typed row on a retained real desktop, without host binding. */
    public static boolean recovers(Context context, LauncherAppWidgetInfo board, int columns,
            int rows, Collection<Long> desktopScreens) {
        return ownsRow(context, board) && desktopScreens.contains(board.screenId)
                && ClassicBoardSlot.fits(board.cellX, board.cellY, board.spanX, board.spanY, columns, rows);
    }

    /** Use on the existing model worker after assigning the normal Launcher favorite ID. */
    public static boolean insert(Context context, LauncherAppWidgetInfo board, int columns, int rows,
            ContentValues values) throws OperationApplicationException, RemoteException {
        if (!ownsRow(context, board) || !ClassicBoardSlot.fits(board.cellX, board.cellY, board.spanX,
                board.spanY, columns, rows)) return false;
        // Do not allow a stale model writer to persist a different row than it checked.
        long serial = UserManagerCompat.getInstance(context).getSerialNumberForUser(board.user);
        if (serial < 0 || !sameValues(board, serial, values)) return false;
        ContentResolver provider = context.getContentResolver();
        ContentProviderResult[] result = provider.applyBatch(LauncherProvider.AUTHORITY,
                guardedInsert(board, serial));
        if (result == null || result.length != 3 || result[2] == null || result[2].uri == null) return false;
        return Long.toString(board.id).equals(result[2].uri.getLastPathSegment());
    }

    private static boolean sameValues(LauncherAppWidgetInfo board, long serial, ContentValues values) {
        return values != null && Long.valueOf(serial).equals(values.getAsLong(Favorites.PROFILE_ID))
                && Long.valueOf(board.id).equals(values.getAsLong(Favorites._ID))
                && Integer.valueOf(board.itemType).equals(values.getAsInteger(Favorites.ITEM_TYPE))
                && Integer.valueOf(board.appWidgetId).equals(values.getAsInteger(Favorites.APPWIDGET_ID))
                && Integer.valueOf(board.restoreStatus).equals(values.getAsInteger(Favorites.RESTORED))
                && board.providerName.flattenToString().equals(values.getAsString(Favorites.APPWIDGET_PROVIDER))
                && Long.valueOf(board.container).equals(values.getAsLong(Favorites.CONTAINER))
                && Long.valueOf(board.screenId).equals(values.getAsLong(Favorites.SCREEN))
                && Integer.valueOf(board.cellX).equals(values.getAsInteger(Favorites.CELLX))
                && Integer.valueOf(board.cellY).equals(values.getAsInteger(Favorites.CELLY))
                && Integer.valueOf(board.spanX).equals(values.getAsInteger(Favorites.SPANX))
                && Integer.valueOf(board.spanY).equals(values.getAsInteger(Favorites.SPANY));
    }

    private static ArrayList<ContentProviderOperation> guardedInsert(LauncherAppWidgetInfo board,
            long serial) {
        ArrayList<ContentProviderOperation> edits = new ArrayList<>(3);
        String screen = Long.toString(board.screenId);
        edits.add(ContentProviderOperation.newAssertQuery(WorkspaceScreens.CONTENT_URI)
                .withSelection(ClassicBoardSlot.SCREEN, new String[]{screen})
                .withExpectedCount(1).build());
        edits.add(ContentProviderOperation.newAssertQuery(Favorites.CONTENT_URI)
                .withSelection(ClassicBoardSlot.OCCUPIED, new String[]{screen,
                        Integer.toString(board.cellX + board.spanX), Integer.toString(board.cellX),
                        Integer.toString(board.cellY + board.spanY), Integer.toString(board.cellY)})
                .withExpectedCount(0).build());
        // Serialize only position and typed ownership. Never write any role data,
        // provider extras, user-entered text or report from an optional board.
        ContentValues favorite = new ContentValues();
        favorite.put(Favorites._ID, board.id);
        favorite.put(Favorites.ITEM_TYPE, board.itemType);
        favorite.put(Favorites.APPWIDGET_ID, board.appWidgetId);
        favorite.put(Favorites.RESTORED, board.restoreStatus);
        favorite.put(Favorites.APPWIDGET_PROVIDER, board.providerName.flattenToString());
        favorite.put(Favorites.CONTAINER, board.container);
        favorite.put(Favorites.SCREEN, board.screenId);
        favorite.put(Favorites.CELLX, board.cellX);
        favorite.put(Favorites.CELLY, board.cellY);
        favorite.put(Favorites.SPANX, board.spanX);
        favorite.put(Favorites.SPANY, board.spanY);
        favorite.put(Favorites.PROFILE_ID, serial);
        edits.add(ContentProviderOperation.newInsert(Favorites.CONTENT_URI)
                .withValues(favorite).build());
        return edits;
    }

    private ClassicBoardFavorite() {}
}
