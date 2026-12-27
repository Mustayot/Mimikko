package com.android.launcher3;

import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.Consumer;
import java.util.function.IntConsumer;

/** One transient, Activity-owned system confirmation. Never exported or restored from state. */
final class AppUninstallRequest {
    private static final int START = 0x5a00, END = 0x6000;
    private static final AtomicInteger NEXT = new AtomicInteger(START);
    private int pending = -1;
    private Consumer<Boolean> callback;
    private boolean disposed;

    boolean open(IntConsumer launch, Consumer<Boolean> result) {
        if (disposed || pending != -1) return false;
        int code = NEXT.getAndIncrement();
        if (code >= END) return false;
        pending = code;
        callback = result;
        try {
            launch.accept(code);
            return true;
        } catch (RuntimeException unavailable) {
            clear();
            throw unavailable;
        }
    }

    boolean accept(int requestCode, boolean removed) {
        if (requestCode < START || requestCode >= END) return false;
        if (requestCode == pending) {
            Consumer<Boolean> result = callback;
            clear();
            if (result != null) result.accept(removed);
        }
        return true;
    }

    void dispose() {
        disposed = true;
        clear();
    }

    private void clear() {
        callback = null;
        pending = -1;
    }
}
