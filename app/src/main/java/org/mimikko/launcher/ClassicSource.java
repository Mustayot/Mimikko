package org.mimikko.launcher;

import android.content.Context;

import org.mimikko.launcher.companion.ClassicReadiness;

/** M144 uses the same process-local, worker-validated generation as the Home renderer. */
final class ClassicSource implements Preparation.Source {
    private final Context application;
    private ClassicReadiness.Request request;
    private ClassicReadiness.Snapshot binding;
    private Preparation owner;

    ClassicSource(Context context) {
        application = context.getApplicationContext();
        binding = ClassicReadiness.current();
    }

    @Override public boolean verified() {
        return binding != null && binding.ready && binding == ClassicReadiness.current();
    }

    @Override public void prepare(Preparation attempt) {
        close();
        owner = attempt;
        request = ClassicReadiness.prepare(application, result -> {
            if (owner != attempt) return;
            request = null;
            if (result != ClassicReadiness.current()) {
                attempt.cancel();
            } else if (result.ready) {
                binding = result;
                attempt.filesComplete();
            } else if ("missing".equals(result.reason)) {
                attempt.unavailable();
            } else {
                attempt.error();
            }
        });
    }

    @Override public void load(Preparation attempt) {
        // The worker's result already includes the entity load; no synthetic file progress.
        if (attempt == owner && verified()) attempt.loaded();
        else attempt.cancel();
    }

    void close() {
        owner = null;
        binding = null;
        if (request != null) request.cancel();
        request = null;
    }
}
