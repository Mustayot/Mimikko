package com.android.launcher3;

/** One edge stream. At this boundary preview is just a float, never a Notes pane. */
final class NotesEdgeSession {
    private enum Phase { IDLE, WATCHING, PEEKING, DRAGGING }

    private Phase phase = Phase.IDLE;
    private long generation;
    private long down;
    private int pointer;
    private int width;
    private int slop;
    private boolean rtl;
    private float density;
    private float downX;
    private float downY;
    private float dragStart;
    private float dragBase;
    private float offset;

    /** Negative means no timer should be installed. */
    long start(int id, float x, float y, int width, int slop, float density, boolean rtl,
            long now, boolean eligible) {
        cancel();
        if (!eligible || id < 0 || !Float.isFinite(y) || !NotesEdgeGesture.startEdge(x, 0, width, density, rtl)) {
            return -1;
        }
        pointer = id;
        this.width = width;
        this.slop = slop;
        this.rtl = rtl;
        this.density = density;
        downX = x;
        downY = y;
        down = now;
        phase = Phase.WATCHING;
        return generation;
    }

    boolean peek(long ticket, long now, boolean eligible) {
        if (ticket != generation || phase != Phase.WATCHING
                || now - down < NotesEdgeGesture.PEEK_DELAY_MS) return false;
        if (!eligible) {
            cancel();
            return false;
        }
        offset = Math.min(1, Math.round(NotesEdgeGesture.EDGE_DP * density) / (float) width);
        phase = Phase.PEEKING;
        return true;
    }

    boolean move(int id, float x, float y, boolean eligible) {
        if (phase == Phase.IDLE) return false;
        if (!valid(id, x, y, eligible)) {
            cancel();
            return false;
        }
        if (phase != Phase.DRAGGING) {
            float dx = x - downX;
            float dy = y - downY;
            if (!NotesEdgeGesture.mayTakeUnclaimedMove(dx, dy, slop, rtl)) {
                if (Math.max(Math.abs(dx), Math.abs(dy)) > slop) cancel();
                return false;
            }
            dragStart = x;
            dragBase = Math.max(offset, NotesEdgeGesture.offset(dx, width, rtl));
            phase = Phase.DRAGGING;
        }
        float delta = (rtl ? dragStart - x : x - dragStart) / width;
        offset = Math.min(1, Math.max(0, dragBase + delta));
        return true;
    }

    boolean release(int id, float x, float y, float velocity, boolean eligible) {
        // L3 releases the captured drawer from its current drawn position.
        // UP contributes velocity and validates the owner; it does not draw another move.
        boolean committed = phase == Phase.DRAGGING && valid(id, x, y, eligible)
                && NotesEdgeGesture.settleOpening(offset, width, velocity, density, rtl);
        cancel();
        return committed;
    }

    void cancel() {
        phase = Phase.IDLE;
        offset = 0;
        generation++;
    }

    float offset() { return offset; }

    boolean isWatching() { return phase != Phase.IDLE; }

    private boolean valid(int id, float x, float y, boolean eligible) {
        return eligible && id == pointer && Float.isFinite(x) && Float.isFinite(y);
    }
}
