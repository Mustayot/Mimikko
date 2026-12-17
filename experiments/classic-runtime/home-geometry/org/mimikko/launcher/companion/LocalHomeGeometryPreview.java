package org.mimikko.launcher.companion;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.TextureView;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.io.IOException;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** A private Home underlay diagnostic: no role, session, speech, gesture or saved state. */
final class LocalHomeGeometryPreview extends FrameLayout implements HomeCompanion.GeometryPreview,
        TextureView.SurfaceTextureListener {
    private static final int WIDTH = 400, HEIGHT = 560;
    private static final String ASSETS = "historical-geometry/";
    private static final Executor RENDER = Executors.newSingleThreadExecutor();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final TextureView image;
    private final TextView label;
    private Window current;
    private boolean presented;

    LocalHomeGeometryPreview(Context context) {
        super(context);
        setClickable(false);
        setFocusable(false);
        image = new TextureView(context);
        image.setOpaque(false);
        image.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        image.setSurfaceTextureListener(this);
        addView(image, new LayoutParams(WIDTH, HEIGHT, Gravity.CENTER));
        label = new TextView(context);
        label.setGravity(Gravity.CENTER);
        label.setBackgroundColor(Color.BLACK);
        label.setTextColor(Color.WHITE);
        label.setText("Historical geometry preview: no motion or voice");
        label.setVisibility(INVISIBLE);
        addView(label, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT,
                Gravity.BOTTOM));
    }

    @Override public boolean framePresented() { return presented; }

    @Override public void onSurfaceTextureAvailable(SurfaceTexture surface, int width, int height) {
        if (current != null || !isAttachedToWindow() || !image.isHardwareAccelerated()
                || width != WIDTH || height != HEIGHT) return;
        surface.setDefaultBufferSize(width, height);
        Window window = new Window(surface);
        current = window;
        RENDER.execute(() -> {
            ClassicAndroidVisualProbe.Result result = null;
            try {
                VisualProbeSpec spec = VisualProbeSpec.fromAssets(
                        key -> getContext().getAssets().open(ASSETS + key));
                if (!window.retired) {
                    result = ClassicAndroidVisualProbe.render(surface, width, height,
                            spec, false, () -> {
                                if (window.retired) throw new IllegalStateException("Home no longer owns window");
                                window.lease.beforeSwap();
                            });
                }
            } catch (IOException | RuntimeException | LinkageError rejected) {
                // The fixture or blank Home remains the product path.
            }
            ClassicAndroidVisualProbe.Result outcome = result;
            ui.post(() -> {
                if (window.lease.returnedOnUi()) surface.release();
                if (!active(window)) return;
                if (outcome == null) reject();
                else latch(window, outcome, SystemClock.uptimeMillis() + 3000);
            });
        });
    }

    @Override public void onSurfaceTextureSizeChanged(SurfaceTexture surface, int width, int height) {
        if (current != null && current.surface == surface && (width != WIDTH || height != HEIGHT)) {
            reject();
        }
    }

    @Override public boolean onSurfaceTextureDestroyed(SurfaceTexture surface) {
        Window window = current;
        if (window == null || window.surface != surface) return true;
        retire();
        current = null;
        return window.lease.destroyed();
    }

    @Override public void onSurfaceTextureUpdated(SurfaceTexture surface) {
        Window window = current;
        if (window != null && window.surface == surface && active(window)) window.lease.updated();
    }

    @Override protected void onDetachedFromWindow() {
        retire();
        super.onDetachedFromWindow();
    }

    private void retire() {
        if (current != null) current.retired = true;
        presented = false;
        label.setVisibility(INVISIBLE);
        if (getParent() instanceof View) ((View) getParent()).invalidate();
    }

    private void reject() {
        retire();
        image.setVisibility(INVISIBLE);
    }

    private boolean active(Window w) {
        return current == w && !w.retired && isAttachedToWindow() && image.isAvailable()
                && image.getSurfaceTexture() == w.surface;
    }

    private void latch(Window w, ClassicAndroidVisualProbe.Result outcome, long deadline) {
        if (!active(w)) return;
        if (SystemClock.uptimeMillis() >= deadline) {
            reject();
            return;
        }
        long timestamp = w.surface.getTimestamp();
        if (!w.lease.inspectable(true, timestamp)) {
            ui.postDelayed(() -> latch(w, outcome, deadline), 16);
            return;
        }
        Bitmap snapshot = Bitmap.createBitmap(WIDTH, HEIGHT, Bitmap.Config.ARGB_8888);
        try {
            int[] first = copy(snapshot, VisualSurfaceLease.COPY_START_A);
            int[] second = copy(snapshot, VisualSurfaceLease.COPY_START_B);
            int visible = VisualSurfaceLease.copiedVisible(first, second);
            if (!active(w)) return;
            if (timestamp != w.surface.getTimestamp()
                    || !HistoricalGeometryFootprint.positive(second, outcome.visiblePixels, visible)) {
                reject();
                return;
            }
            presented = true;
            label.setVisibility(VISIBLE);
            if (getParent() instanceof View) ((View) getParent()).invalidate();
        } catch (IOException | RuntimeException unavailable) {
            // No proof means no preview admission; never change original readiness.
            if (active(w)) reject();
        } finally {
            snapshot.recycle();
        }
    }

    private int[] copy(Bitmap bitmap, int sentinel) throws IOException {
        bitmap.eraseColor(sentinel);
        if (image.getBitmap(bitmap) != bitmap) throw new IOException("Historical frame not readable");
        int[] pixels = new int[WIDTH * HEIGHT];
        bitmap.getPixels(pixels, 0, WIDTH, 0, 0, WIDTH, HEIGHT);
        return pixels;
    }

    private static final class Window {
        final SurfaceTexture surface;
        final VisualSurfaceLease lease = new VisualSurfaceLease();
        volatile boolean retired;

        Window(SurfaceTexture surface) {
            this.surface = surface;
            lease.begin(surface.getTimestamp());
        }
    }
}
