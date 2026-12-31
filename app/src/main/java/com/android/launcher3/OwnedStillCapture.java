package com.android.launcher3;

import android.app.Activity;
import android.app.KeyguardManager;
import android.graphics.Bitmap;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** One explicit private camera capture; still by default, or a bounded local video poster. */
final class OwnedStillCapture {
    private static final AtomicInteger NEXT = new AtomicInteger(0x5000);
    private static final ThreadPoolExecutor READS = new ThreadPoolExecutor(1, 1, 20,
            TimeUnit.SECONDS, new ArrayBlockingQueue<>(2));
    static { READS.allowCoreThreadTimeOut(true); }

    interface Decoder { Bitmap read(FileInputStream input) throws IOException; }

    private final Activity owner;
    private final BooleanSupplier foreground;
    private int request;
    private File file;
    private Consumer<Bitmap> completion;
    private Decoder decoder;
    private boolean returned, decoding;
    private long generation;

    OwnedStillCapture(Activity owner, BooleanSupplier foreground) {
        this.owner = owner;
        this.foreground = foreground;
    }

    void reapAbandoned() { CameraProvider.reap(owner.getApplicationContext(), file); }

    boolean pending() { return completion != null; }

    private boolean unlocked() {
        KeyguardManager lock = owner.getSystemService(KeyguardManager.class);
        return lock != null && !lock.isKeyguardLocked() && !lock.isDeviceLocked();
    }

    boolean begin(Consumer<Bitmap> result) {
        return begin(PhotoActivity::decode, result);
    }

    boolean begin(Decoder read, Consumer<Bitmap> result) {
        return begin(read, result, false);
    }

    boolean beginVideo(Decoder read, Consumer<Bitmap> result) {
        return begin(read, result, true);
    }

    private boolean begin(Decoder read, Consumer<Bitmap> result, boolean video) {
        if (pending() || !foreground.getAsBoolean() || !unlocked()) return false;
        int next = NEXT.getAndIncrement();
        if (next < 0x5000 || next >= 0x6200) return false;
        generation++;
        request = next;
        completion = result;
        decoder = read;
        try {
            file = video ? CaptureFile.createVideo(owner.getCacheDir()) : CaptureFile.create(owner.getCacheDir());
            owner.startActivityForResult(video ? CameraProvider.requestVideo(owner, file)
                    : CameraProvider.request(owner, file), request);
            return true;
        } catch (IOException | RuntimeException unavailable) {
            close();
            return false;
        }
    }

    /** Ignore receipt data. Only the exact app-owned output is accepted. */
    boolean receive(int code, int result) {
        if (!pending() || returned || code != request) return false;
        returned = true;
        if (result != Activity.RESULT_OK || !unlocked() || file == null) {
            CameraProvider.discard(owner, file);
            file = null;
        } else {
            try {
                if (!CameraProvider.revoke(owner, file.getName())
                        || !file.equals(CaptureFile.find(owner.getCacheDir(), file.getName()))) {
                    throw new IOException();
                }
            } catch (IOException | RuntimeException unavailable) {
                CameraProvider.discard(owner, file);
                file = null;
            }
        }
        deliver();
        return true;
    }

    /** Activity results may precede onResume; decoding starts only on a focused owner. */
    void deliver() {
        if (!pending() || !returned || decoding || !foreground.getAsBoolean()) return;
        if (file == null || !unlocked()) {
            complete(generation, null);
            return;
        }
        final Decoder read = decoder;
        final File source = file;
        final long ticket = generation;
        decoding = true;
        try {
            READS.execute(() -> {
                Bitmap image = null;
                try (FileInputStream input = new FileInputStream(source)) {
                    image = read.read(input);
                } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                    // Fail closed; never use the receipt's data or thumbnail.
                    if (image != null) image.recycle();
                    image = null;
                } finally {
                    CameraProvider.discard(owner, source);
                }
                final Bitmap ready = image;
                owner.runOnUiThread(() -> complete(ticket, ready));
            });
        } catch (RuntimeException unavailable) {
            complete(ticket, null);
        }
    }

    private void complete(long ticket, Bitmap bitmap) {
        if (ticket != generation || !pending() || !foreground.getAsBoolean() || !unlocked()) {
            if (bitmap != null) bitmap.recycle();
            if (ticket == generation) close();
            return;
        }
        Consumer<Bitmap> callback = completion;
        close();
        callback.accept(bitmap);
    }

    /** Camera cover precedes receipt and is allowed; a cover during decode retires it. */
    boolean cancelDecode() {
        if (!decoding) return false;
        close();
        return true;
    }

    void close() {
        generation++;
        completion = null;
        decoder = null;
        request = 0;
        returned = decoding = false;
        CameraProvider.discard(owner, file);
        file = null;
    }
}
