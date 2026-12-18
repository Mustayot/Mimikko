package com.android.launcher3;

/** Selection-free horizontal reveal for a single Old menu row. */
final class OldQuickMenuReveal {
    private int pointer = -1;
    private float startX, startY;
    private boolean captured;

    void down(int id, float x, float y) {
        pointer = id;
        startX = x;
        startY = y;
        captured = false;
    }

    int pointer() { return pointer; }

    boolean move(float x, float y, float slop) {
        if (pointer < 0) return false;
        if (captured) return true;
        float dx = x - startX;
        float dy = Math.abs(y - startY);
        if ((dy > slop && dy >= Math.abs(dx)) || dx > slop) {
            cancel();
            return false;
        }
        captured = -dx > slop && -dx > dy;
        return captured;
    }

    boolean rejectsTap(float x, float y, float slop, boolean canReveal) {
        if (pointer < 0) return false;
        float dx = x - startX;
        float dy = Math.abs(y - startY);
        // A real ScrollView can intercept first. If it cannot scroll, do not
        // leave an in-bounds child's tap active after a deliberate vertical drag.
        return (dy > slop && dy >= Math.abs(dx))
                || (Math.abs(dx) > slop && Math.abs(dx) > dy && (dx > 0 || !canReveal));
    }

    float distance(float x, int extent) {
        return captured ? Math.min(extent, Math.max(0, startX - x)) : 0;
    }

    boolean release(float x, float y, float distance) {
        boolean reveal = captured && startX - x >= distance && startX - x > Math.abs(y - startY);
        cancel();
        return reveal;
    }

    void cancel() {
        pointer = -1;
        captured = false;
    }
}
