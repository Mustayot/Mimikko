package org.mimikko.launcher;

import android.content.Context;

import org.mimikko.launcher.companion.ClassicReadiness;

import java.util.Objects;

/** One First Run overlay owns only its own ticket, not the shared original preparation worker. */
final class ClassicPreparation implements Preparation.Source {
    interface Backend {
        ClassicReadiness.Snapshot current();
        ClassicReadiness.Request prepare(ClassicReadiness.Callback callback);
    }

    private static final class Attempt {
        final Preparation page;
        ClassicReadiness.Request ticket;
        ClassicReadiness.Snapshot verified;
        boolean delivered;

        Attempt(Preparation page) { this.page = page; }
    }

    private final Backend backend;
    private Attempt active;

    ClassicPreparation(Backend backend) { this.backend = Objects.requireNonNull(backend); }

    static Preparation.Source forOwner(Context owner) {
        if (!ClassicReadiness.hasOriginalSource()) return Preparation.MISSING;
        Context app = owner.getApplicationContext();
        return new ClassicPreparation(new Backend() {
            @Override public ClassicReadiness.Snapshot current() { return ClassicReadiness.current(); }
            @Override public ClassicReadiness.Request prepare(ClassicReadiness.Callback callback) {
                return ClassicReadiness.prepare(app, callback);
            }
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
        try {
            ClassicReadiness.Request ticket = backend.prepare(snapshot -> completed(attempt, snapshot));
            if (active == attempt && !attempt.delivered) attempt.ticket = ticket;
            else if (!attempt.delivered) ticket.cancel();
        } catch (RuntimeException | LinkageError unavailable) {
            if (active == attempt && !attempt.delivered) {
                attempt.delivered = true;
                page.error();
            }
        }
    }

    private void completed(Attempt attempt, ClassicReadiness.Snapshot snapshot) {
        if (active != attempt || attempt.delivered) return;
        attempt.delivered = true;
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

    @Override public void load(Preparation page) {
        if (active == null || active.page != page) return;
        if (verified()) page.loaded();
        else page.unavailable();
    }

    @Override public void detach(Preparation page) {
        Attempt attempt = active;
        if (attempt == null || attempt.page != page) return;
        active = null;
        if (attempt.ticket != null) attempt.ticket.cancel();
    }
}
