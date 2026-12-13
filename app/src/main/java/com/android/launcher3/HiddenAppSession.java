package com.android.launcher3;

import java.io.IOException;
import java.security.GeneralSecurityException;
import java.util.Arrays;

import static com.android.launcher3.HiddenAppCredential.Mode;
import static com.android.launcher3.HiddenAppCredential.same;
import static com.android.launcher3.HiddenAppCredential.valid;

/** The lock owns enrollment, authenticated replacement and every protected operation. */
final class HiddenAppSession {
    enum State { SETUP, CONFIRM, UNLOCK, VERIFY_CHANGE, VERIFY_SWITCH, OPEN, UNAVAILABLE, CLOSED }
    enum Outcome { CONTINUE, REJECTED, UPDATED, UNLOCKED, UNAVAILABLE }

    private final HiddenAppCredential.Store store;
    private final Object lifetime = new Object();
    private volatile boolean closed;
    private HiddenAppCredential current, proposed;
    private State state;
    private Mode mode;

    HiddenAppSession(HiddenAppCredential.Store store) {
        this.store = store;
        reload();
    }

    synchronized State state() {
        return closed ? State.CLOSED : state;
    }

    synchronized Mode mode() {
        return mode;
    }

    private void reload() {
        proposed = null;
        try {
            current = store.read();
            mode = current == null ? Mode.GESTURE : current.mode;
            state = current == null ? State.SETUP : State.UNLOCK;
        } catch (IOException unavailable) {
            state = State.UNAVAILABLE;
        }
    }

    synchronized void toggleMode() {
        if (closed) return;
        if (state == State.SETUP) mode = other(mode);
        if (state == State.UNLOCK) state = State.VERIFY_SWITCH;
    }

    synchronized void change() {
        if (!closed && state == State.UNLOCK) state = State.VERIFY_CHANGE;
    }

    synchronized void cancelChange() {
        if (!closed && (state == State.VERIFY_CHANGE || state == State.VERIFY_SWITCH
                || (current != null && (state == State.SETUP || state == State.CONFIRM)))) {
            reload();
        }
    }

    synchronized Outcome submit(char[] input) {
        char[] normalized = input;
        try {
            if (closed || state == State.UNAVAILABLE) return Outcome.UNAVAILABLE;
            if (mode == Mode.GESTURE) normalized = HiddenPatternPath.canonical(input);
            if (!valid(mode, normalized)) return Outcome.REJECTED;
            switch (state) {
                case SETUP:
                    proposed = HiddenAppCredential.create(mode, normalized);
                    state = State.CONFIRM;
                    return Outcome.CONTINUE;
                case CONFIRM:
                    if (!proposed.matches(mode, normalized)) {
                        proposed = null;
                        state = State.SETUP;
                        return Outcome.REJECTED;
                    }
                    synchronized (lifetime) {
                        if (closed) return Outcome.UNAVAILABLE;
                        if (!store.replace(current, proposed)) {
                            reload();
                            return Outcome.UNAVAILABLE;
                        }
                    }
                    current = proposed;
                    proposed = null;
                    state = State.UNLOCK;
                    return Outcome.UPDATED;
                case UNLOCK:
                case VERIFY_CHANGE:
                case VERIFY_SWITCH:
                    if (current == null || !same(current, store.read())) {
                        reload();
                        return Outcome.UNAVAILABLE;
                    }
                    if (!current.matches(mode, normalized)) {
                        if (state == State.VERIFY_SWITCH) {
                            // The old mode again owns the prompt; no automatic change on retry.
                            mode = current.mode;
                            state = State.UNLOCK;
                        }
                        return Outcome.REJECTED;
                    }
                    if (closed) return Outcome.UNAVAILABLE;
                    if (state == State.VERIFY_CHANGE || state == State.VERIFY_SWITCH) {
                        if (state == State.VERIFY_SWITCH) mode = other(mode);
                        state = State.SETUP;
                        return Outcome.CONTINUE;
                    }
                    state = State.OPEN;
                    return Outcome.UNLOCKED;
                default:
                    return Outcome.REJECTED;
            }
        } catch (IOException | GeneralSecurityException unavailable) {
            state = State.UNAVAILABLE;
            return Outcome.UNAVAILABLE;
        } finally {
            Arrays.fill(input, '\0');
            if (normalized != input) Arrays.fill(normalized, '\0');
        }
    }

    synchronized boolean withUnlocked(Runnable operation) {
        if (closed || state != State.OPEN) return false;
        synchronized (HiddenAppCredential.Store.class) {
            try {
                if (!closed && same(current, store.read())) {
                    operation.run();
                    return true;
                }
            } catch (IOException unavailable) {
                state = State.UNAVAILABLE;
                return false;
            }
            reload();
            return false;
        }
    }

    void close() {
        // Do not wait for an in-flight derivation. An already-started atomic write may finish.
        synchronized (lifetime) {
            closed = true;
        }
    }

    private static Mode other(Mode mode) {
        return mode == Mode.GESTURE ? Mode.PIN : Mode.GESTURE;
    }
}
