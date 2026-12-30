package com.android.launcher3;

import android.content.ContentResolver;
import android.content.res.AssetFileDescriptor;
import android.net.Uri;
import android.os.CancellationSignal;

import java.io.IOException;
import java.io.InputStream;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** One Restore page's inspection, independent from any later accepted model transaction. */
final class DesktopRestoreRead {
    interface Source {
        DesktopSnapshot read(DesktopRestoreRead owner) throws IOException;
    }

    private static final ThreadPoolExecutor ABORT = new ThreadPoolExecutor(2, 2, 5,
            TimeUnit.SECONDS, new ArrayBlockingQueue<>(4));
    static {
        ABORT.allowCoreThreadTimeOut(true);
    }

    private final CancellationSignal signal = new CancellationSignal();
    private boolean claimed;
    private boolean running;
    private boolean cancelled;
    private InputStream stream;

    DesktopSnapshot load(Source source) throws IOException {
        return loadOnce(source::read);
    }

    interface Read<T> { T read(DesktopRestoreRead owner) throws IOException; }
    <T> T loadOnce(Read<T> source) throws IOException {
        synchronized (this) {
            if (claimed || cancelled) return null;
            claimed = true;
            running = true;
        }
        try {
            T result = source.read(this);
            return isCancelled() ? null : result;
        } finally {
            synchronized (this) {
                stream = null;
                running = false;
            }
        }
    }

    DesktopSnapshot document(ContentResolver resolver, Uri uri) throws IOException {
        if (isCancelled()) return null;
        try (AssetFileDescriptor descriptor = resolver.openAssetFileDescriptor(uri, "r", signal)) {
            if (descriptor == null) throw new IOException();
            return snapshot(descriptor::createInputStream);
        }
    }

    DesktopSnapshot snapshot(LocalBackupRequest.Stream<InputStream> open) throws IOException {
        return snapshotRead(open, DesktopSnapshot::read);
    }

    interface Decoder<T> { T decode(InputStream input) throws IOException; }
    <T> T snapshotRead(LocalBackupRequest.Stream<InputStream> open, Decoder<T> decode) throws IOException {
        if (isCancelled()) return null;
        try (InputStream input = open.open()) {
            if (input == null) throw new IOException();
            synchronized (this) {
                if (cancelled) return null;
                stream = input;
            }
            return decode.decode(input);
        }
    }

    synchronized boolean isCancelled() {
        return cancelled;
    }

    void cancel() {
        InputStream input;
        synchronized (this) {
            if (cancelled) return;
            cancelled = true;
            if (!running) return;
            input = stream;
        }
        // Binder cancellation and stream close can each block. Never run them on the UI
        // or make one wait for the other; the panel is already retired either way.
        abort(signal::cancel);
        if (input != null) {
            abort(() -> {
                try {
                    input.close();
                } catch (IOException ignored) {
                    // The retired source may already have closed.
                }
            });
        }
    }

    private static void abort(Runnable operation) {
        try {
            ABORT.execute(() -> {
                try {
                    operation.run();
                } catch (RuntimeException ignored) {
                    // The provider can refuse to cooperate with cancellation.
                }
            });
        } catch (RejectedExecutionException ignored) {
            // Never queue unbounded work behind uncooperative providers.
        }
    }
}
