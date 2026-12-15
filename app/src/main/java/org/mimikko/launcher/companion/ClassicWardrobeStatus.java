package org.mimikko.launcher.companion;

/** UI-owned preparation ticket. Window, binding and lifecycle ownership are checked by Home. */
final class ClassicWardrobeStatus {
    enum Status { DISABLED, PREPARING, UNAVAILABLE, ERROR, APPLYING, READY }

    static final class Attempt {
        private Attempt() {}
    }

    private Attempt pending;
    private boolean attempted;
    private boolean error;

    Attempt start(boolean eligible, boolean explicit, boolean cachedReady) {
        if (!eligible || pending != null || (attempted && !explicit && !cachedReady)) return null;
        attempted = true;
        return pending = new Attempt();
    }

    Attempt pending() { return pending; }

    boolean finish(Attempt attempt, boolean failed) {
        if (pending == null || pending != attempt) return false;
        pending = null;
        error = failed;
        return true;
    }

    boolean cancel(Attempt attempt, boolean tryAgainOnResume) {
        if (pending == null || pending != attempt) return false;
        pending = null;
        attempted = !tryAgainOnResume;
        return true;
    }

    void markError() {
        attempted = true;
        error = true;
    }

    void reset() {
        pending = null;
        attempted = false;
        error = false;
    }

    Status status(boolean eligible, boolean available, boolean applying) {
        if (!eligible) return Status.DISABLED;
        if (applying) return Status.APPLYING;
        if (available) return Status.READY;
        if (pending != null) return Status.PREPARING;
        return error ? Status.ERROR : Status.UNAVAILABLE;
    }
}
