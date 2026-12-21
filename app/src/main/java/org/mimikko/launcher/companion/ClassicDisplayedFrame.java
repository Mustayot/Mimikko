package org.mimikko.launcher.companion;

import android.graphics.Bitmap;
import android.graphics.SurfaceTexture;
import android.view.TextureView;

import java.util.Arrays;
import java.util.function.BooleanSupplier;

/** One optional outfit cue: verify a newly consumed layer, not just the producer's pose. UI only. */
final class ClassicDisplayedFrame {
    enum Result { WAIT, VISIBLE, UNAVAILABLE }

    private static final int EDGE = 48;
    private static final int MAX_ATTEMPTS = 3;
    private static final int MAX_UPDATES = 8;
    private final TextureView view;
    private final SurfaceTexture source;
    private final long committedAt;
    private int attempts;
    private int updates;
    private long lastTried;
    private boolean reading;
    private boolean closed;

    ClassicDisplayedFrame(TextureView view, SurfaceTexture source) {
        this.view = view;
        this.source = source;
        committedAt = source.getTimestamp();
    }

    boolean reading() { return reading; }

    Result update(BooleanSupplier owns) {
        if (reading) return Result.WAIT;
        Bitmap bitmap = null;
        try {
            if (closed || !current(owns)) return Result.UNAVAILABLE;
            updates++;
            long before = source.getTimestamp();
            if (before <= committedAt || before <= lastTried) return missed();
            lastTried = before;
            attempts++;
            reading = true;
            bitmap = Bitmap.createBitmap(EDGE, EDGE, Bitmap.Config.ARGB_8888);
            int[] first = copy(bitmap, 0xFF193F63);
            if (!sameFrame(before, owns)) return missed();
            int[] second = copy(bitmap, 0xFFE1C5A2);
            if (!sameFrame(before, owns) || first == null || !Arrays.equals(first, second)) return missed();
            boolean clear = false, color = false;
            for (int pixel : first) {
                if ((pixel >>> 24) == 0) clear = true;
                else color = true;
            }
            // Reject a masked swap as well as an opaque filler returned by an unsupported copy.
            if (!clear || !color) return missed();
            closed = true;
            return Result.VISIBLE;
        } catch (RuntimeException | LinkageError unsupported) {
            closed = true;
            return Result.UNAVAILABLE;
        } finally {
            if (bitmap != null) bitmap.recycle();
            reading = false;
        }
    }

    private Result missed() {
        closed = attempts >= MAX_ATTEMPTS || updates >= MAX_UPDATES;
        return closed ? Result.UNAVAILABLE : Result.WAIT;
    }

    private boolean current(BooleanSupplier owns) {
        return owns.getAsBoolean() && view.isAttachedToWindow() && view.isAvailable()
                && view.getSurfaceTexture() == source;
    }

    private boolean sameFrame(long stamp, BooleanSupplier owns) {
        return current(owns) && source.getTimestamp() == stamp;
    }

    private int[] copy(Bitmap bitmap, int sentinel) {
        bitmap.eraseColor(sentinel);
        if (view.getBitmap(bitmap) != bitmap) return null;
        int[] pixels = new int[EDGE * EDGE];
        bitmap.getPixels(pixels, 0, EDGE, 0, 0, EDGE, EDGE);
        return pixels;
    }
}
