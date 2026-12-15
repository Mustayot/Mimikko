package org.mimikko.launcher.companion;

import java.util.function.LongSupplier;

/** UI-owned preparation ticket. Window, binding and lifecycle ownership are checked by Home. */
final class ClassicWardrobeStatus {
    static final long PREPARATION_TIMEOUT_MS = 10_000;

    enum Status { DISABLED, NO_SOURCE, PREPARING, UNAVAILABLE, ERROR, APPLYING, READY }

    static final class Attempt {
        private final Object dialog;

        private final long startedAt;

        private Attempt(Object dialog, long startedAt) {
            this.dialog = dialog;
            this.startedAt = startedAt;
        }
    }

    private final LongSupplier time;
    private Attempt pending;
    private boolean attempted;
    private boolean error;

    ClassicWardrobeStatus(LongSupplier time) { this.time = time; }

    Attempt start(boolean eligible, Object dialog, boolean cachedReady) {
        if (!eligible || pending != null || (attempted && dialog == null && !cachedReady)) return null;
        attempted = true;
        return pending = new Attempt(dialog, time.getAsLong());
    }

    boolean accepts(Attempt attempt, Object dialog, boolean showing) {
        return pending != null && pending == attempt
                && (pending.dialog == null || (pending.dialog == dialog && showing));
    }

    Attempt pending() { return pending; }

    boolean expired(Attempt attempt) {
        return pending != null && pending == attempt
                && time.getAsLong() - attempt.startedAt >= PREPARATION_TIMEOUT_MS;
    }

    boolean timeout(Attempt attempt) {
        if (!expired(attempt)) return false;
        pending = null;
        error = true;
        return true;
    }

    boolean finish(Attempt attempt, boolean failed) {
        if (pending == null || pending != attempt || expired(attempt)) return false;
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

    Status status(boolean eligible, boolean configured, boolean available, boolean applying) {
        if (!eligible) return Status.DISABLED;
        if (!configured) return Status.NO_SOURCE;
        if (applying) return Status.APPLYING;
        if (available) return Status.READY;
        if (pending != null) return Status.PREPARING;
        return error ? Status.ERROR : Status.UNAVAILABLE;
    }
}
