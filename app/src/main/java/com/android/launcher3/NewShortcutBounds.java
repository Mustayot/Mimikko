package com.android.launcher3;

/** i9 uses a centered 308dp grid; keep its window safe and usable when it cannot fit. */
final class NewShortcutBounds {
    final int size, top, columns, editTop;
    private NewShortcutBounds(int size, int top, int columns, int editTop) {
        this.size = size;
        this.top = top;
        this.columns = columns;
        this.editTop = editTop;
    }

    static NewShortcutBounds fit(int width, int height, int edit, float density) {
        int guard = Math.round(8 * density);
        int preferredGap = Math.round(30 * density); // i9: normal hint below the grid
        int gap = Math.min(preferredGap, Math.max(0, (height - edit) / 8));
        int size = Math.max(0, Math.min(Math.round(308 * density),
                Math.min(width - 2 * guard, height - edit - gap)));
        int top = Math.max(0, Math.min((height - size) / 2, height - size - gap - edit));
        int target = Math.max(1, Math.round(48 * density));
        int spacing = 2 * (Math.round(5 * density) / 2);
        int columns = Math.max(1, Math.min(4, size / (target + spacing)));
        return new NewShortcutBounds(size, top, columns, top + size + gap);
    }
}
