package org.mimikko.launcher.planner;

/** One secured mount. Never revive a detached or rejected pane, even for the same window. */
final class NotebookMount {
    private enum State { EMPTY, BOUND, REJECTED, CLOSED }

    private State state = State.EMPTY;
    private Object mountedRoot;

    boolean bind(boolean secure, Object surfaceRoot, Object viewRoot) {
        if (state != State.EMPTY) return false;
        if (!matches(secure, surfaceRoot, viewRoot)) {
            state = State.REJECTED;
            return false;
        }
        mountedRoot = surfaceRoot;
        state = State.BOUND;
        return true;
    }

    boolean valid(boolean secure, Object surfaceRoot, Object viewRoot) {
        return state == State.BOUND && mountedRoot == surfaceRoot && matches(secure, surfaceRoot, viewRoot);
    }

    private static boolean matches(boolean secure, Object surfaceRoot, Object viewRoot) {
        return secure && surfaceRoot != null && surfaceRoot == viewRoot;
    }

    boolean close() {
        if (state == State.CLOSED) return false;
        mountedRoot = null;
        state = State.CLOSED;
        return true;
    }
}
