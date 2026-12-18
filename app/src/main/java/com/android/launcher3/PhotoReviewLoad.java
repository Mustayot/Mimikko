package com.android.launcher3;

import android.content.ContentResolver;
import android.content.res.AssetFileDescriptor;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.CancellationSignal;

import java.io.IOException;
import java.io.InputStream;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** One attempted read of one picker source. Cancellation never runs provider code on the UI. */
final class PhotoReviewLoad {
    private static final ThreadPoolExecutor ABORT = new ThreadPoolExecutor(2, 2, 5,
            TimeUnit.SECONDS, new ArrayBlockingQueue<>(4));
    static {
        ABORT.allowCoreThreadTimeOut(true);
    }

    private final CancellationSignal signal = new CancellationSignal();
    private boolean started, cancelled;
    private InputStream stream;

    Bitmap read(ContentResolver resolver, Uri source) throws IOException {
        synchronized (this) {
            if (cancelled) return null;
            started = true;
        }
        try (AssetFileDescriptor descriptor = resolver.openAssetFileDescriptor(source, "r", signal)) {
            if (descriptor == null) return null;
            try (InputStream input = descriptor.createInputStream()) {
                synchronized (this) {
                    if (cancelled) return null;
                    stream = input;
                }
                return PhotoActivity.decode(input);
            }
        } finally {
            synchronized (this) {
                stream = null;
                started = false;
            }
        }
    }

    void cancel() {
        InputStream input;
        synchronized (this) {
            if (cancelled) return;
            cancelled = true;
            if (!started) return;
            input = stream;
        }
        // A provider may block either operation. Do not make one abort wait for the other.
        abort(signal::cancel);
        if (input != null) {
            abort(() -> {
                try {
                    input.close();
                } catch (IOException ignored) {
                    // The retired load can never update the dialog or the editor.
                }
            });
        }
    }

    /** Resolver/stream cancellation may block; never call it from the Activity UI. */
    static void abort(Runnable call) {
        try {
            ABORT.execute(() -> {
                try {
                    call.run();
                } catch (RuntimeException unavailable) {
                    // A provider need not implement cancellation. Do not log its input or error.
                }
            });
        } catch (RejectedExecutionException saturated) {
            // No unbounded backlog of a provider's stuck aborts. UI ownership is already retired.
        }
    }
}
