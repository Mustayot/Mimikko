package org.mimikko.launcher;

/** One M144 attempt. A new attempt owns new callbacks; late events cannot advance its state. */
final class Preparation {
    static final int VERSION = 6;
    enum State { PREPARING, PROGRESS, ERROR, CANCELLED, UNAVAILABLE, READY }
    interface VerifiedPackage {
        boolean verified();
        void persist(int version);
    }

    private State state = State.PREPARING;
    private int progress;

    State state() { return state; }
    int progress() { return progress; }

    private boolean active() {
        return state == State.PREPARING || state == State.PROGRESS;
    }

    void prepared() {
        if (active()) state = State.PROGRESS;
    }

    void progress(int value) {
        if (!active()) return;
        prepared();
        progress = Math.max(0, Math.min(100, value));
    }

    void complete(VerifiedPackage content) {
        if (!active()) return;
        if (!content.verified()) {
            unavailable();
            return;
        }
        content.persist(VERSION);
        state = State.READY;
    }

    void error() { if (active()) state = State.ERROR; }
    void cancel() { if (active()) state = State.CANCELLED; }
    void unavailable() { if (active()) state = State.UNAVAILABLE; }
}
