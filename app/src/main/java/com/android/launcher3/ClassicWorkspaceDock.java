package com.android.launcher3;

import android.view.View;

/** Own the dock child's vertical travel, without writing the hotseat's outer animation. */
final class ClassicWorkspaceDock {
    private View dock;
    private float restY;
    private int restVisibility;

    /**
     * Share of the visible paging slot held by the special service page, in physical coordinates.
     * PagedView can measure wider than its viewport, and the service page can be inset.
     */
    static float coverage(int scrollX, int viewportOffset, int viewportWidth,
            int serviceLeft, int serviceRight) {
        long serviceWidth = (long) serviceRight - serviceLeft;
        if (viewportWidth <= 0 || serviceWidth <= 0) return 0f;
        long left = (long) scrollX + viewportOffset;
        long right = left + viewportWidth;
        long covered = Math.min(right, serviceRight) - Math.max(left, serviceLeft);
        if (covered <= 0) return 0f;
        long slotWidth = Math.min(viewportWidth, serviceWidth);
        return covered >= slotWidth ? 1f : (float) covered / slotWidth;
    }

    void update(View contents, int dockHeight, float held) {
        if (contents != dock || dockHeight <= 0 || held <= 0f) reset();
        if (contents == null || dockHeight <= 0 || held <= 0f) return;
        if (dock == null) {
            dock = contents;
            restY = contents.getTranslationY();
            restVisibility = contents.getVisibility();
        }
        setPose(restY + dockHeight * held, held >= 1f ? View.GONE : restVisibility);
    }

    void reset() {
        if (dock == null) return;
        setPose(restY, restVisibility);
        dock = null;
    }

    private void setPose(float y, int visibility) {
        if (dock.getTranslationY() != y) dock.setTranslationY(y);
        if (dock.getVisibility() != visibility) dock.setVisibility(visibility);
    }
}
