package com.android.launcher3;

/** i9 uses a centered 308dp square; a short window keeps width and scrolls vertically. */
final class NewShortcutBounds {
    final int size, width, top, editTop;

    private NewShortcutBounds(int size, int width, int top, int editTop) {
        this.size = size;
        this.width = width;
        this.top = top;
        this.editTop = editTop;
    }

    static NewShortcutBounds fit(int width, int height, int edit, float density) {
        int guard = Math.round(8 * density);
        int preferredGap = Math.round(30 * density); // i9: normal hint below the grid
        int gap = Math.min(preferredGap, Math.max(0, (height - edit) / 8));
        int boardWidth = Math.max(0, Math.min(Math.round(308 * density), width - 2 * guard));
        int size = Math.max(0, Math.min(boardWidth, height - edit - gap));
        int top = Math.max(0, Math.min((height - size) / 2, height - size - gap - edit));
        return new NewShortcutBounds(size, boardWidth, top, top + size + gap);
    }
}
