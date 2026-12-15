package org.mimikko.launcher.companion;

import java.util.Objects;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.Supplier;

/** Staged rollback, then exact-session ownership on one UI thread. */
final class PlaybackTrialOwner {
    private final Thread owner = Thread.currentThread();
    private final Consumer<BooleanSupplier> failureObserver;
    private Runnable releaseSurface;
    private Runnable releaseVoice;
    private ClassicSession session;
    private BooleanSupplier reportingWindow;
    private boolean closed;

    PlaybackTrialOwner(Consumer<BooleanSupplier> failureObserver) {
        this.failureObserver = Objects.requireNonNull(failureObserver);
    }

    void assertThread() {
        if (Thread.currentThread() != owner) throw new IllegalStateException("Trial owner thread only");
    }

    <T> T setup(Supplier<T> acquire) {
        assertThread();
        try {
            return acquire.get();
        } catch (RuntimeException | Error failure) {
            try {
                close();
            } catch (RuntimeException | Error cleanup) {
                if (cleanup != failure) failure.addSuppressed(cleanup);
            }
            throw failure;
        }
    }

    void ownSurface(Runnable release) {
        assertThread();
        if (closed || releaseSurface != null || session != null) throw new IllegalStateException("Trial surface owner");
        releaseSurface = Objects.requireNonNull(release);
    }

    void ownVoice(Runnable release) {
        assertThread();
        if (closed || releaseSurface == null || releaseVoice != null) throw new IllegalStateException("Trial voice owner");
        releaseVoice = Objects.requireNonNull(release);
    }

    void transfer(ClassicSession bound) {
        assertThread();
        if (closed || releaseSurface == null || releaseVoice == null || bound.closed()) {
            throw new IllegalStateException("Trial session owner");
        }
        session = bound;
        releaseSurface = null;
        releaseVoice = null;
    }

    void sessionReleased(Runnable observer) {
        assertThread();
        closed = true;
        session = null;
        observer.run();
    }

    private boolean current(ClassicSession expected, BooleanSupplier window) {
        assertThread();
        return expected != null && expected == session && !expected.closed()
                && window.getAsBoolean() && expected == session && !expected.closed();
    }

    void failed(BooleanSupplier window) {
        assertThread();
        ClassicSession bound = session;
        if (!current(bound, window) || (reportingWindow != null && current(bound, reportingWindow))) return;
        BooleanSupplier previous = reportingWindow;
        reportingWindow = window;
        try {
            failureObserver.accept(() -> current(bound, window));
        } catch (RuntimeException | LinkageError ignored) {
            // Observers are not owners. A broken report must not prevent an active teardown.
        } finally {
            reportingWindow = previous;
            if (current(bound, window)) close();
        }
    }

    void close() {
        assertThread();
        if (closed) return;
        closed = true;
        ClassicSession bound = session;
        session = null;
        Runnable voice = releaseVoice, surface = releaseSurface;
        releaseVoice = null;
        releaseSurface = null;
        if (bound != null) {
            bound.release();
        } else {
            try {
                if (voice != null) voice.run();
            } finally {
                if (surface != null) surface.run();
            }
        }
    }
}
