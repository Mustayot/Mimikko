package com.android.launcher3.util;

/** Wallpaper-only projection. Neither the Workspace page map nor its drag slots are rewritten. */
final class WallpaperPageRange {
    private static final int MIN_PAGES_TO_IGNORE_DRAG_EXTRA = 4;
    int first, last, count;

    void update(int children, int custom, int overviewAdd, int dragExtra) {
        first = Math.min(children, Math.max(0, custom));
        last = children - 1;
        count = Math.max(0, last - first + 1);
        // The transient Overview action is never a wallpaper stop.
        if (overviewAdd >= first && overviewAdd <= last) count--;
        else overviewAdd = -1;
        // Preserve the native rule for an ordinary drag extra: count it with fewer than
        // four workspace pages and only otherwise exclude that exact page.
        if (count >= MIN_PAGES_TO_IGNORE_DRAG_EXTRA && dragExtra >= first && dragExtra <= last && dragExtra != overviewAdd) {
            count--;
        } else {
            dragExtra = -1;
        }
        while (first <= last && (first == overviewAdd || first == dragExtra)) first++;
        while (last >= first && (last == overviewAdd || last == dragExtra)) last--;
    }
}
