package com.android.launcher3;

/** Observes an already-owned workspace reorder. It never edits pages or acquires touch input. */
final class OverviewPageDrop {
    private static final long NONE = -1;
    private long screen = NONE;
    private long chosen = NONE;
    private int pointer = -1;
    private boolean active;
    private boolean eligibleMove;

    void begin() {
        cancel();
        active = true;
    }

    boolean move(long id, int finger, int count, boolean hit, boolean eligible) {
        if (!active || count != 1 || id <= 0 || finger < 0) {
            cancel();
            return false;
        }
        if (screen == NONE) {
            screen = id;
            pointer = finger;
        } else if (id != screen || finger != pointer) {
            cancel();
            return false;
        }
        eligibleMove = eligible;
        return hit && eligible;
    }

    void release(long id, int finger, int count, boolean hit, boolean eligible) {
        // The native pager projects ACTION_UP before evaluating the target. That sample
        // may be the first inside, but it must belong to the same eligible MOVE stream.
        chosen = active && eligibleMove && count == 1 && id == screen && finger == pointer
                && hit && eligible ? screen : NONE;
        active = false;
        eligibleMove = false;
    }

    long finish() {
        long result = chosen;
        cancel();
        return result;
    }

    void cancel() {
        screen = NONE;
        chosen = NONE;
        pointer = -1;
        active = false;
        eligibleMove = false;
    }
}
