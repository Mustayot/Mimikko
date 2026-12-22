package com.android.launcher3;

import android.app.ActivityManager;
import android.content.Context;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.IntConsumer;
import java.util.function.IntSupplier;

/** The M266 read-only aggregate; a retired Home control cannot sample or publish. */
final class FloatingMemory {
    private static final long INTERVAL_MS = 30_000;
    static final int UNAVAILABLE = -1;

    interface Post { boolean after(Runnable task, long delay); }

    private final BooleanSupplier eligible;
    private final IntSupplier read;
    private final IntConsumer show;
    private final Post post;
    private final Consumer<Runnable> cancel;
    private Visit current;

    FloatingMemory(BooleanSupplier eligible, IntSupplier read, IntConsumer show,
            Post post, Consumer<Runnable> cancel) {
        this.eligible = eligible;
        this.read = read;
        this.show = show;
        this.post = post;
        this.cancel = cancel;
    }

    boolean active() { return current != null; }

    void update() {
        if (!eligible.getAsBoolean()) stop();
        else if (current == null) {
            current = new Visit();
            current.run();
        }
    }

    void stop() {
        Visit old = current;
        current = null;
        if (old != null) cancel.accept(old);
    }

    private final class Visit implements Runnable {
        @Override public void run() {
            if (!owns()) return;
            int value = read.getAsInt();
            if (!owns()) return;
            show.accept(value);
            if (owns() && !post.after(this, INTERVAL_MS)) stop();
        }

        private boolean owns() {
            if (current != this) return false;
            if (eligible.getAsBoolean()) return true;
            stop();
            return false;
        }
    }

    static int read(Context context) {
        try {
            ActivityManager manager = context.getSystemService(ActivityManager.class);
            if (manager == null) return UNAVAILABLE;
            ActivityManager.MemoryInfo memory = new ActivityManager.MemoryInfo();
            manager.getMemoryInfo(memory);
            long total = memory.totalMem, available = memory.availMem;
            if (total <= 0 || total > Long.MAX_VALUE / 100L || available < 0 || available > total) {
                return UNAVAILABLE;
            }
            // L3 MemoryInfoProxy.ec truncates an integer percent of the platform aggregate.
            return (int) ((total - available) * 100L / total);
        } catch (RuntimeException unavailable) {
            return UNAVAILABLE;
        }
    }
}
