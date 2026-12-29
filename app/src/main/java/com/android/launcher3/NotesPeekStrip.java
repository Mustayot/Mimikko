package com.android.launcher3;

import android.graphics.drawable.ColorDrawable;
import android.view.View;

/** Draws only a neutral shape, with no accessibility node or observer/data source. */
final class NotesPeekStrip implements NotesDrawerTouch.Preview {
    private final View anchor;
    private final ColorDrawable shape;
    private boolean mounted;

    NotesPeekStrip(View anchor, int themeBackground) {
        this.anchor = anchor;
        shape = new ColorDrawable(themeBackground);
    }

    @Override public void show(float offset, boolean rtl) {
        int width = anchor.getWidth();
        int shown = NotesEdgeGesture.openingPixels(offset, width);
        if (shown <= 0) {
            clear();
            return;
        }
        shape.setBounds(rtl ? width - shown : 0, 0, rtl ? width : shown, anchor.getHeight());
        if (!mounted) {
            anchor.getOverlay().add(shape);
            mounted = true;
        }
    }

    @Override public void clear() {
        if (mounted) {
            anchor.getOverlay().remove(shape);
            mounted = false;
        }
    }
}
