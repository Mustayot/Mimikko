package com.android.launcher3;

import android.content.Context;
import android.support.v4.view.ViewPager;
import android.view.MotionEvent;

/** Shared native photo edge/pinch handoff; each review still owns its own frames and grants. */
abstract class PhotoReviewPager extends ViewPager {
    private boolean cancelGesture;

    PhotoReviewPager(Context context) { super(context); }

    abstract boolean ownsWindow();

    void rebaseAtPhotoEdge(MotionEvent event) {
        if (!ownsWindow() || cancelGesture) return;
        MotionEvent down = MotionEvent.obtain(event);
        down.setAction(MotionEvent.ACTION_DOWN);
        try { super.onInterceptTouchEvent(down); }
        catch (IllegalArgumentException invalidPointer) { /* Original FixViewPager guard. */ }
        finally { down.recycle(); }
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        if (!ownsWindow()) return false;
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) cancelGesture = false;
        if (event.getPointerCount() > 1) return false;
        // The album's original FixViewPager protects pointer-index failures in intercept.
        try {
            return !cancelGesture && super.onInterceptTouchEvent(event);
        } catch (IllegalArgumentException invalidPointer) {
            return false;
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (!ownsWindow()) return false;
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) cancelGesture = false;
        // If the pager already owns a drag when the second finger arrives, cancel
        // that drag back to its selected page instead of promoting a pinch to a turn.
        if (!cancelGesture && event.getPointerCount() > 1) {
            MotionEvent cancel = MotionEvent.obtain(event);
            cancel.setAction(MotionEvent.ACTION_CANCEL);
            try { super.onTouchEvent(cancel); } finally { cancel.recycle(); }
            cancelGesture = true;
        }
        return cancelGesture || super.onTouchEvent(event);
    }

}
