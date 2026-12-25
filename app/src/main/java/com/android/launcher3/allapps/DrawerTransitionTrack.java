package com.android.launcher3.allapps;

/** Presentation only; stock Launcher continues to own state, gestures and completion. */
final class DrawerTransitionTrack {
    static final int DURATION_MS = 250;
    private Object owner;
    private boolean opening;

    void start(Object current, boolean opening) {
        this.owner = current;
        this.opening = opening;
    }

    boolean owns(Object current) { return current != null && owner == current; }

    boolean clear() {
        boolean active = owner != null;
        owner = null;
        return active;
    }

    float offset(int height, float progress) {
        return opening ? (height / 4) * progress : 0f;
    }

    float opacity(float progress) {
        if (opening) return 1f - progress; // Entry progress already has LinearOutSlowIn easing.
        float exit = Math.min(1f, Math.max(0f, 2f * progress));
        return 1f - exit * exit; // AccelerateInterpolator(1), over the first half.
    }

    boolean dismissed(float progress) { return !opening && progress >= 0.5f; }
}
