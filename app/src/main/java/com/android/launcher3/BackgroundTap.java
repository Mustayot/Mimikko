package com.android.launcher3;

/** Outside-to-close gestures may not survive cancellation or the next pointer stream. */
final class BackgroundTap {
    private boolean pending;
    private float downX, downY;

    void start(float x, float y, boolean inside) {
        pending = !inside;
        downX = x;
        downY = y;
    }

    boolean finish(float x, float y, float slop) {
        boolean close = pending && Math.hypot(x - downX, y - downY) < slop;
        pending = false;
        return close;
    }

    void cancel() {
        pending = false;
    }
}
