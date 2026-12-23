package org.mimikko.launcher;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;

import org.mimikko.launcher.companion.ClassicReadiness;

import java.util.Objects;

/** One First Run overlay owns only its own ticket, not the shared original preparation worker. */
final class ClassicPreparation implements Preparation.Source {
    static final long TIMEOUT_MS = 10_000;

    interface Timer {
        long now();
        boolean post(Runnable action, long delay);
        void remove(Runnable action);
    }

    interface Backend {
        ClassicReadiness.Snapshot current();
        ClassicReadiness.Request prepare(ClassicReadiness.Callback callback);
    }

    private final class Attempt {
        final Preparation page;
        final long started = timer.now();
        final Runnable expiry = () -> timeout(this);
        ClassicReadiness.Request ticket;
        ClassicReadiness.Snapshot verified;
        boolean delivered;

        Attempt(Preparation page) { this.page = page; }
    }

    private final Backend backend;
    private final Timer timer;
    private Attempt active;

    ClassicPreparation(Backend backend, Timer timer) {
        this.backend = Objects.requireNonNull(backend);
        this.timer = Objects.requireNonNull(timer);
    }

    static Preparation.Source forOwner(Context owner) {
        if (!ClassicReadiness.hasOriginalSource()) return Preparation.MISSING;
        Context app = owner.getApplicationContext();
        Handler ui = new Handler(Looper.getMainLooper());
        return new ClassicPreparation(new Backend() {
            @Override public ClassicReadiness.Snapshot current() { return ClassicReadiness.current(); }
            @Override public ClassicReadiness.Request prepare(ClassicReadiness.Callback callback) {
                return ClassicReadiness.prepare(app, callback);
            }
        }, new Timer() {
            @Override public long now() { return SystemClock.elapsedRealtime(); }
            @Override public boolean post(Runnable action, long delay) { return ui.postDelayed(action, delay); }
            @Override public void remove(Runnable action) { ui.removeCallbacks(action); }
        });
    }

    @Override public boolean verified() {
        ClassicReadiness.Snapshot live = backend.current();
        return live.isPreparedOriginal() && (active == null || active.verified == live);
    }

    @Override public void prepare(Preparation page) {
        if (active != null) throw new IllegalStateException("Previous preparation must detach");
        Attempt attempt = new Attempt(page);
        active = attempt;
        page.begin(); // The local reader has no byte progress; do not invent a percentage.
        if (active != attempt) return;
        long delay = remaining(attempt);
        if (delay <= 0 || !timer.post(attempt.expiry, delay)) {
            page.cancel();
            return;
        }
        try {
            ClassicReadiness.Request ticket = backend.prepare(snapshot -> completed(attempt, snapshot));
            if (active == attempt && !attempt.delivered) attempt.ticket = ticket;
            else if (!attempt.delivered) ticket.cancel();
        } catch (RuntimeException | LinkageError unavailable) {
            if (active == attempt && !attempt.delivered) {
                attempt.delivered = true;
                timer.remove(attempt.expiry);
                page.error();
            }
        }
    }

    private void completed(Attempt attempt, ClassicReadiness.Snapshot snapshot) {
        if (active != attempt || attempt.delivered) return;
        // A delayed main-thread timer is not permission to admit an already expired pack.
        if (remaining(attempt) <= 0) {
            attempt.page.cancel();
            return;
        }
        attempt.delivered = true;
        timer.remove(attempt.expiry);
        attempt.ticket = null;
        if (snapshot != backend.current()) {
            attempt.page.cancel();
        } else if (snapshot.isPreparedOriginal()) {
            attempt.verified = snapshot;
            attempt.page.filesComplete(); // Preserve M144's separate entity admission.
        } else if ("error".equals(snapshot.reason)) {
            attempt.page.error();
        } else {
            attempt.page.unavailable();
        }
    }

    private long remaining(Attempt attempt) {
        return TIMEOUT_MS - (timer.now() - attempt.started);
    }

    private void timeout(Attempt attempt) {
        if (active != attempt || attempt.delivered) return;
        long delay = remaining(attempt);
        if (delay > 0 && timer.post(attempt.expiry, delay)) return;
        // Only this First Run ticket is retired. Home can still own the same worker.
        attempt.page.cancel();
    }

    @Override public void load(Preparation page) {
        if (active == null || active.page != page) return;
        if (verified()) page.loaded();
        else page.unavailable();
    }

    @Override public void detach(Preparation page) {
        Attempt attempt = active;
        if (attempt == null || attempt.page != page) return;
        active = null;
        timer.remove(attempt.expiry);
        if (attempt.ticket != null) attempt.ticket.cancel();
    }
}
