package com.android.launcher3;

import android.content.Context;
import android.widget.HorizontalScrollView;

/** One M234 deck viewport. Position is measured from logical start, including in RTL. */
final class WallpaperDeckViewport extends HorizontalScrollView {
    final WallpaperSlots.Mode mode;
    private final int openingOffset;
    private boolean positioned;

    WallpaperDeckViewport(Context owner, WallpaperSlots.Mode mode, int openingOffset) {
        super(owner);
        this.mode = mode;
        this.openingOffset = openingOffset;
    }

    int offsetFromStart() {
        // A fast second rebuild must carry the requested offset, not a new unmeasured view's zero.
        if (!positioned) return openingOffset;
        return fromStart(getScrollX());
    }

    @Override protected void onLayout(boolean changed, int l, int t, int r, int b) {
        super.onLayout(changed, l, t, r, b);
        if (!positioned && getWidth() > 0 && getChildCount() == 1 && getChildAt(0).getWidth() > 0) {
            positioned = true;
            scrollTo(fromStart(openingOffset), 0);
        }
    }

    // Converting physical to logical and logical to physical is the same operation.
    private int fromStart(int offset) {
        int viewport = Math.max(0, getWidth() - getPaddingLeft() - getPaddingRight());
        int range = getChildCount() == 0 ? 0 : Math.max(0, getChildAt(0).getWidth() - viewport);
        int bounded = Math.max(0, Math.min(range, offset));
        return getLayoutDirection() == LAYOUT_DIRECTION_RTL ? range - bounded : bounded;
    }
}
