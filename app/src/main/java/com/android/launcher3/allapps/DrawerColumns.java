package com.android.launcher3.allapps;

import java.util.function.IntConsumer;

/** K9: the drawer and prediction row share a width, independent of the Home grid. */
public final class DrawerColumns {
    public static final String KEY = "drawer.columns";
    public static final int DEFAULT = 4;
    public static final int COUNT = 3;
    private static final int MIN = 3;

    private DrawerColumns() {}

    public static int normalize(int value) {
        return value >= MIN && value < MIN + COUNT ? value : DEFAULT;
    }

    public static int choice(int value) {
        return normalize(value) - MIN;
    }

    public static int valueAt(int position) {
        return position >= 0 && position < COUNT ? MIN + position : DEFAULT;
    }

    /** A changed valid row is committed immediately; choosing the current row keeps the dialog. */
    static boolean select(int value, int position, IntConsumer save) {
        if (position < 0 || position >= COUNT || choice(value) == position) return false;
        save.accept(valueAt(position));
        return true;
    }

    public static int fitIcon(int baseSize, int cellWidth, int horizontalPadding) {
        return Math.min(baseSize, Math.max(1, cellWidth - horizontalPadding));
    }
}
