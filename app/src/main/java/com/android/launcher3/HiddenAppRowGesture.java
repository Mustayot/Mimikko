package com.android.launcher3;

/** Resolves only row reveal. No gesture can run the restore action. */
final class HiddenAppRowGesture {
    private enum Phase { PENDING, HORIZONTAL, OTHER }

    private Phase phase = Phase.OTHER;
    private float downX;
    private float downY;
    private boolean startedOpen;

    void down(float x, float y, boolean open) {
        downX = x;
        downY = y;
        startedOpen = open;
        phase = Phase.PENDING;
    }

    boolean move(float x, float y, int slop) {
        if (phase == Phase.PENDING) {
            float dx = downX - x;
            float dy = Math.abs(y - downY);
            if (Math.abs(dx) > slop && Math.abs(dx) > dy && (dx > 0 || startedOpen)) {
                phase = Phase.HORIZONTAL;
            } else if (dy > slop || Math.abs(dx) > slop) {
                phase = Phase.OTHER;
            }
        }
        return isDragging();
    }

    boolean allowsTap(float x, float y, int slop) {
        return waitingForAxis() && Math.abs(x - downX) <= slop && Math.abs(y - downY) <= slop;
    }

    boolean waitingForAxis() {
        return phase == Phase.PENDING;
    }

    boolean isDragging() {
        return phase == Phase.HORIZONTAL;
    }

    float offset(float x, int width) {
        return Math.max(0, Math.min(width, (startedOpen ? width : 0) + downX - x));
    }

    boolean release(float x, float velocityX, int width, int flingThreshold) {
        if (!isDragging()) return startedOpen;
        if (Math.abs(velocityX) > flingThreshold) return velocityX < 0;
        return offset(x, width) >= width * .5f;
    }

    void cancel() {
        phase = Phase.OTHER;
    }
}
