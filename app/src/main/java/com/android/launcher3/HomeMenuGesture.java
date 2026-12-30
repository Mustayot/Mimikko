package com.android.launcher3;

/** One vertical stream. Acquire on MOVE, commit only on a qualifying release. */
final class HomeMenuGesture {
    enum Decision { PASS, DEFER_DRAWER, CAPTURE, UP, DOWN }

    private final int slop;
    private final int distance;
    private final int speed;
    private final boolean showingMenu;
    private float startX, startY;
    private boolean tracking, captured;

    HomeMenuGesture(float density, int slop) {
        this(density, slop, false);
    }

    HomeMenuGesture(float density, int slop, boolean showingMenu) {
        this.slop = slop;
        this.showingMenu = showingMenu;
        distance = Math.round(25 * density);
        speed = Math.round(400 * density);
    }

    void start(float x, float y) {
        startX = x;
        startY = y;
        tracking = true;
        captured = false;
    }

    void cancel() {
        tracking = false;
        captured = false;
    }

    private boolean qualifies(float dx, float dy, float velocity) {
        return dy > distance && dy > slop && Math.abs(velocity) > speed && dx * 2 < dy;
    }

    Decision move(float x, float y, float velocity) {
        if (!tracking) return Decision.PASS;
        if (captured) return Decision.CAPTURE;
        float dx = Math.abs(x - startX);
        float dy = Math.abs(y - startY);
        if (qualifies(dx, dy, velocity)) {
            captured = true;
            return Decision.CAPTURE;
        }
        // A showing Old/New menu observes all MOVEs while its native child
        // keeps the stream. On Home the first failed crossing must still yield
        // to Launcher3's drawer and other ordinary touch owners.
        if (showingMenu || Math.max(dx, dy) < slop
                || (dx * 2 < dy && dy <= Math.max(distance, slop))) {
            return Decision.DEFER_DRAWER;
        }
        cancel();
        return Decision.PASS;
    }

    Decision release(float x, float y, float velocity) {
        boolean accepted = captured && qualifies(Math.abs(x - startX), Math.abs(y - startY), velocity);
        cancel();
        if (!accepted) return Decision.PASS;
        return y < startY ? Decision.UP : Decision.DOWN;
    }
}
