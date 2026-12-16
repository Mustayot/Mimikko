package org.mimikko.launcher;

import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.ImageView;

import java.io.IOException;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Cold and return-time rendering of the one app-private guest avatar, on owned image views only. */
public final class GuestAvatarDisplay {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ThreadPoolExecutor IO = new ThreadPoolExecutor(1, 1, 20,
            TimeUnit.SECONDS, new ArrayBlockingQueue<>(4));

    static { IO.allowCoreThreadTimeOut(true); }

    private GuestAvatarDisplay() { }

    public static void observe(ImageView image, int fallback) {
        Binding binding = new Binding(image, fallback);
        image.addOnAttachStateChangeListener(binding);
        if (image.isAttachedToWindow()) binding.onViewAttachedToWindow(image);
    }

    private static final class Binding implements View.OnAttachStateChangeListener {
        private final ImageView image;
        private final int fallback;
        private final GuestAvatarStore store;
        private ViewTreeObserver observer;
        private int generation;
        private final ViewTreeObserver.OnWindowFocusChangeListener focus = focused -> {
            if (focused) refresh();
            else generation++;
        };

        Binding(ImageView image, int fallback) {
            this.image = image;
            this.fallback = fallback;
            // This installation/profile's existing app-private path is the only source.
            store = new GuestAvatarStore(image.getContext().getNoBackupFilesDir().toPath());
        }

        @Override public void onViewAttachedToWindow(View view) {
            disconnect();
            observer = image.getViewTreeObserver();
            if (observer.isAlive()) observer.addOnWindowFocusChangeListener(focus);
            if (image.hasWindowFocus()) refresh();
        }

        @Override public void onViewDetachedFromWindow(View view) {
            disconnect();
            image.setImageResource(fallback);
        }

        private void disconnect() {
            generation++;
            if (observer != null && observer.isAlive()) observer.removeOnWindowFocusChangeListener(focus);
            observer = null;
        }

        private void refresh() {
            if (!image.isAttachedToWindow() || !image.hasWindowFocus()) return;
            int expected = ++generation;
            try {
                IO.execute(() -> {
                    Bitmap avatar = null;
                    try {
                        byte[] png = store.read().png();
                        if (png != null) avatar = BitmapFactory.decodeByteArray(png, 0, png.length);
                    } catch (IOException | RuntimeException unavailable) {
                        // Do not leak the local selection in diagnostics.
                    }
                    Bitmap result = avatar;
                    MAIN.post(() -> {
                        if (generation != expected || !image.isAttachedToWindow() || !image.hasWindowFocus()) return;
                        if (result == null) image.setImageResource(fallback);
                        else image.setImageBitmap(result);
                    });
                });
            } catch (RuntimeException busy) {
                image.setImageResource(fallback);
            }
        }
    }
}
