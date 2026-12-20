package com.android.launcher3;

import java.io.IOException;
import java.util.concurrent.Executor;
import java.util.function.BiConsumer;

/** A display-only batch: a replaced/departed deck cannot paint into a newer one. */
final class WallpaperDeckThumbnails {
    interface Read<T> { T slot(int slot) throws IOException; }
    private volatile Object visit;

    void retire() { visit = null; }

    // Called on the UI owner thread, like retire() and all sink deliveries.
    <T> void load(WallpaperSlots state, WallpaperSlots.Mode deck, Executor worker,
            Executor ui, Read<T> read, BiConsumer<Integer, T> sink) {
        Object now = new Object();
        visit = now;
        worker.execute(() -> {
            for (int i = 0; i < WallpaperSlots.COUNT && visit == now; i++) {
                if (state.get(deck, i) == null) continue;
                final int slot = i;
                try {
                    T image = read.slot(slot);
                    if (image != null && visit == now) {
                        ui.execute(() -> {
                            if (visit == now) sink.accept(slot, image);
                        });
                    }
                } catch (IOException | RuntimeException unavailable) {
                    // A removed or unreadable slot is blank, never another slot's picture.
                }
            }
        });
    }
}
