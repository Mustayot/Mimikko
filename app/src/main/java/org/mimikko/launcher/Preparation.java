package org.mimikko.launcher;

/** One M144 attempt. The owner and the local loader deliver callbacks on the UI thread. */
final class Preparation {
    static final int VERSION = 6;
    enum State { PREPARING, PROGRESS, ERROR, CANCELLED, UNAVAILABLE, READY }

    interface Source {
        // Cheap current check, not a test of the saved version.
        boolean verified();
        void prepare(Preparation attempt);
        void load(Preparation attempt);
        default void detach(Preparation attempt) {}
    }

    // No qualified #11 input. Do not start a file operation, show progress or claim readiness.
    static final Source MISSING = new Source() {
        @Override public boolean verified() { return false; }
        @Override public void prepare(Preparation attempt) { attempt.unavailable(); }
        @Override public void load(Preparation attempt) { attempt.unavailable(); }
    };

    private final Source source;
    private final Runnable recordVersion;
    private Runnable render;
    private State state = State.PREPARING;
    private int progress;
    private boolean loading;

    Preparation(Source source, Runnable recordVersion, Runnable render) {
        this.source = source;
        this.recordVersion = recordVersion;
        this.render = render;
    }

    State state() { return state; }
    int progress() { return progress; }

    boolean retryable() {
        return state == State.ERROR || state == State.CANCELLED || state == State.UNAVAILABLE;
    }

    private boolean active() {
        return state == State.PREPARING || state == State.PROGRESS;
    }

    void begin() {
        if (active() && !loading) show(State.PREPARING);
    }

    void prepared() {
        if (active() && !loading) show(State.PROGRESS);
    }

    // AbstractFileTask.i: preserve single precision and truncate, then apply the bar's limits.
    void progress(long done, long total) {
        if (!active() || loading) return;
        int value = (int) ((float) done / (total > 0 ? total : 1) * 100f);
        progress = Math.max(0, Math.min(100, value));
        show(State.PROGRESS);
    }

    // ServantInitUtils.UnzipReceiver: COMPLETE hands off to the entity load, not to Home.
    // Leave the current progress display untouched until that load returns.
    void filesComplete() {
        if (!active() || loading) return;
        loading = true;
        source.load(this);
    }

    void loaded() {
        if (!active() || !loading) return;
        if (!source.verified()) {
            unavailable();
            return;
        }
        try {
            recordVersion.run();
        } catch (RuntimeException unavailable) {
            error();
            return;
        }
        if (active()) {
            if (source.verified()) show(State.READY);
            else unavailable();
        }
    }

    // The footer may have been covered while this exact snapshot was replaced.
    void recheckReady() {
        if (state == State.READY && !source.verified()) state = State.UNAVAILABLE;
    }

    void error() { if (active()) show(State.ERROR); }
    void cancel() {
        if (!active()) return;
        state = State.CANCELLED;
        source.detach(this);
        if (render != null) render.run();
    }
    void unavailable() { if (active()) show(State.UNAVAILABLE); }

    void detach() {
        render = null;
        if (active()) state = State.CANCELLED;
        source.detach(this);
    }

    private void show(State result) {
        state = result;
        render.run();
    }
}
