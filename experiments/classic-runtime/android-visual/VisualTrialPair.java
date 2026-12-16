package org.mimikko.launcher.companion;

import java.util.Objects;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;

/** One retained two-phase input; all visual owners in the isolated process share one legacy worker. */
final class VisualTrialPair<T> {
    private static final ExecutorService WORKER = Executors.newSingleThreadExecutor(task -> {
        Thread thread = new Thread(task, "classic-visual");
        thread.setDaemon(true);
        return thread;
    });

    private final T snapshot;

    VisualTrialPair(T snapshot) { this.snapshot = Objects.requireNonNull(snapshot); }

    void submit(Consumer<T> render) { WORKER.execute(() -> render.accept(snapshot)); }
}
