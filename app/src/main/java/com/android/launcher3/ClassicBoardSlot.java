package com.android.launcher3;

/** The exact first-party board row. Its tag is never an Android widget allocation. */
public final class ClassicBoardSlot {
    // The 2.7.6 plugin occupies one complete row on a grid of at least four columns.
    public static final int MIN_COLUMNS = 4;
    // Pinned Launcher3's ITEM_TYPE_CUSTOM_APPWIDGET and CUSTOM_WIDGET_ID.
    public static final int TYPE = 5;
    public static final int LOCAL_TAG = -100;

    // Bind through ContentProviderOperation's arguments inside the existing transaction.
    public static final String SCREEN = "_id=?";
    public static final String OCCUPIED = "container=-100 AND screen=?"
            + " AND (cellX IS NULL OR cellY IS NULL OR spanX IS NULL OR spanY IS NULL"
            + " OR (cellX < CAST(? AS INTEGER) AND cellX + spanX > CAST(? AS INTEGER)"
            + " AND cellY < CAST(? AS INTEGER) AND cellY + spanY > CAST(? AS INTEGER)))";

    static boolean canPick(boolean currentRole, int columns) {
        return currentRole && columns >= MIN_COLUMNS;
    }

    public static boolean fits(int x, int y, int width, int height, int columns, int rows) {
        return columns >= MIN_COLUMNS && x == 0 && y >= 0 && y < rows
                && width == columns && height == 1;
    }

    public static boolean restores(boolean ownProvider, boolean currentProfile, int type, int tag,
            int restore, long favorite, long container, long screen) {
        // Only a previously committed local favorite on an actual desktop page may mount.
        // Android/provider restore flags, hotseat, Services, empty-screen and folder IDs
        // are not placement authority for a first-party board.
        return ownProvider && currentProfile && type == TYPE && tag == LOCAL_TAG && restore == 0
                && favorite > 0 && container == -100 && screen >= 0;
    }

    private ClassicBoardSlot() {}
}
