package org.mimikko.launcher.companion;

import java.util.concurrent.Executor;
import java.util.function.Consumer;
import java.util.function.Supplier;

/** Prepare audio on a worker. Only the latest complete look may reach the View and local store. */
final class BirdSelection {
    static final class Look {
        final boolean owl, cape, teal, hoot;
        final short[] pcm;

        private Look(boolean owl, boolean cape, boolean teal, boolean hoot, short[] pcm) {
            this.owl = owl;
            this.cape = cape;
            this.teal = teal;
            this.hoot = hoot;
            this.pcm = pcm;
        }
    }

    private final Executor worker;
    private final Executor ui;
    private long generation;

    BirdSelection(Executor worker, Executor ui) {
        this.worker = worker;
        this.ui = ui;
    }

    // request and cancel are UI-thread operations. A null result retains the previous selection.
    void request(boolean owl, boolean cape, boolean teal, Supplier<short[]> clip,
            Consumer<Look> ready) {
        request(owl, cape, teal, owl, clip, ready);
    }

    void request(boolean owl, boolean cape, boolean teal, boolean hoot, Supplier<short[]> clip,
            Consumer<Look> ready) {
        long token = ++generation;
        worker.execute(() -> {
            short[] pcm = clip.get();
            int expected = Chirp.RATE * (hoot ? Hoot.DURATION_MS : 180) / 1000;
            Look next = pcm != null && pcm.length == expected
                    ? new Look(owl, cape, teal, hoot, pcm) : null;
            ui.execute(() -> {
                if (token == generation) ready.accept(next);
            });
        });
    }

    void cancel() {
        generation++;
    }
}
