package com.android.launcher3;

/** One admitted two-finger stream. Coordinates and ownership come from Workspace. */
final class WorkspaceOverviewPinch {
    private static final float CLOSE_RATIO = 0.7f;
    private static final float OPEN_RATIO = 2.5f;

    enum Mode { UNAVAILABLE, HOME, OVERVIEW }

    private Mode startMode = Mode.UNAVAILABLE;
    private Mode request = Mode.UNAVAILABLE;
    private Object startPage;
    private int firstId = -1;
    private int secondId = -1;
    private float initialSpan;
    private boolean stopped;
    private boolean hadPair;
    private boolean captured;
    private boolean newCapture;
    private boolean requested;

    void begin(Mode mode, Object page, int pointerId) {
        reset();
        startMode = mode;
        startPage = page;
        firstId = pointerId;
    }

    void pair(Mode mode, Object page, int a, int b, float span) {
        if (!isLive(mode, page) || firstId < 0 || a == b || (a != firstId && b != firstId)) {
            stop();
            return;
        }
        if (hadPair) {
            if (!samePointers(a, b)) stop();
            return;
        }
        hadPair = true;
        secondId = a == firstId ? b : a;
        if (span > 0 && Float.isFinite(span)) initialSpan = span;
        else stop();
    }

    boolean move(Mode mode, Object page, int a, int b, float span, int slop,
            boolean mayIntercept, boolean directTouch) {
        if (!hadPair) return captured;
        if (!isLive(mode, page) || !samePointers(a, b) || span < 0 || !Float.isFinite(span)) {
            stop();
            return captured;
        }
        float ratio = span / initialSpan;
        Mode destination = Mode.UNAVAILABLE;
        if (mode == Mode.HOME && ratio < CLOSE_RATIO) destination = Mode.OVERVIEW;
        if (mode == Mode.OVERVIEW && ratio > OPEN_RATIO) destination = Mode.HOME;
        if (!captured && ((mayIntercept || directTouch) && Math.abs(span - initialSpan) > slop
                || directTouch && destination != Mode.UNAVAILABLE)) {
            captured = newCapture = true;
        }
        if (captured && !requested && destination != Mode.UNAVAILABLE) {
            request = destination;
            requested = true;
        }
        return captured;
    }

    boolean isLive(Mode mode, Object page) {
        return !stopped && mode != Mode.UNAVAILABLE && startMode == mode
                && page != null && startPage == page;
    }

    boolean takeNewCapture() {
        boolean result = newCapture;
        newCapture = false;
        return result;
    }

    Mode takeRequest() {
        Mode result = request;
        request = Mode.UNAVAILABLE;
        return result;
    }

    boolean isCaptured() { return captured; }
    boolean hadPair() { return hadPair; }

    /** Do not re-arm on a replacement pointer; an acquired stream is still consumed to its end. */
    void stop() {
        request = Mode.UNAVAILABLE;
        stopped = true;
    }

    void reset() {
        stop();
        stopped = hadPair = captured = newCapture = requested = false;
        startMode = Mode.UNAVAILABLE;
        startPage = null;
        firstId = secondId = -1;
        initialSpan = 0;
    }

    private boolean samePointers(int a, int b) {
        return (a == firstId && b == secondId) || (a == secondId && b == firstId);
    }
}
