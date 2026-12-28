package org.mimikko.launcher.companion;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.SurfaceTexture;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.TextureView;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.io.IOException;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** A private Home underlay diagnostic: no role, session, action dispatch, voice or saved state. */
final class LocalHomeGeometryPreview extends FrameLayout implements HomeCompanion.GeometryPreview,
        TextureView.SurfaceTextureListener {
    private static final int WIDTH = 400, HEIGHT = 560, FRAME_MS = 33;
    private static final String ASSETS = "historical-geometry/";
    private static final Executor RENDER = Executors.newSingleThreadExecutor();
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final TextureView image;
    private final FrameLayout layer;
    private final int[] ownerOrigin = new int[2], imageOrigin = new int[2];
    private final TextView label;
    private Window current;
    private boolean mounted, presented, rejected;

    LocalHomeGeometryPreview(Context context) {
        super(context);
        setClickable(false);
        setFocusable(false);
        image = new TextureView(context);
        image.setOpaque(false);
        image.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        image.setSurfaceTextureListener(this);
        layer = new FrameLayout(context);
        layer.setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        layer.addView(image, new LayoutParams(WIDTH, HEIGHT, Gravity.CENTER));
        label = new TextView(context);
        label.setGravity(Gravity.CENTER);
        label.setBackgroundColor(Color.BLACK);
        label.setTextColor(Color.WHITE);
        label.setText("Historical geometry preview: no original motion or voice");
        label.setVisibility(INVISIBLE);
        addView(label, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT,
                Gravity.BOTTOM));
    }

    @Override public boolean framePresented() {
        Window window = current;
        return presented && window != null && active(window);
    }

    @Override protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        mounted = true;
        // L1 draws behind the dock. CellLayout clips its own children at the last icon row.
        // Keep the page as lifecycle and touch owner, with a passive surface behind Launcher.
        post(() -> {
            if (!mounted || !isAttachedToWindow() || layer.getParent() != null) return;
            View content = getRootView().findViewById(android.R.id.content);
            FrameLayout host = content instanceof FrameLayout ? (FrameLayout) content : this;
            host.addView(layer, 0, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        });
    }

    @Override public void onSurfaceTextureAvailable(SurfaceTexture surface, int width, int height) {
        beginQualification(surface, width, height);
    }

    private void beginQualification(SurfaceTexture surface, int width, int height) {
        if (current != null || !mounted || rejected || !isAttachedToWindow()
                || !image.isHardwareAccelerated() || !image.isAvailable()
                || image.getSurfaceTexture() != surface || width != WIDTH || height != HEIGHT
                || image.getWidth() != WIDTH || image.getHeight() != HEIGHT) return;
        surface.setDefaultBufferSize(WIDTH, HEIGHT);
        Window window = new Window(surface);
        current = window;
        RENDER.execute(() -> {
            ClassicAndroidVisualProbe.Result result = null;
            try {
                if (window.retired) return;
                VisualProbeSpec spec = VisualProbeSpec.fromAssets(
                        key -> getContext().getAssets().open(ASSETS + key));
                if (window.retired) return;
                window.scene = ClassicAndroidVisualProbe.Scene.open(surface, width, height, spec, false);
                result = window.scene.firstFrame(false, () -> {
                    if (window.retired) throw new IllegalStateException("Home no longer owns window");
                    window.lease.beforeSwap();
                });
            } catch (IOException | RuntimeException | LinkageError rejected) {
                // The fixture or blank Home remains the product path.
            } finally {
                ClassicAndroidVisualProbe.Result outcome = result;
                ui.post(() -> {
                    if (!active(window)) return;
                    if (outcome == null) {
                        reject();
                    } else {
                        window.lease.frameReadyOnUi();
                        latch(window, outcome, SystemClock.uptimeMillis() + 3000);
                    }
                });
            }
        });
    }

    @Override public void observe(MotionEvent local) {
        Window w = current;
        if (!presented || w == null || !active(w)) return;
        int action = local.getActionMasked();
        HistoricalGeometryInput.Point previous = w.input.point();
        if (local.getPointerCount() != 1 || local.getToolType(0) != MotionEvent.TOOL_TYPE_FINGER) {
            w.input.cancel();
        } else {
            getLocationInWindow(ownerOrigin);
            image.getLocationInWindow(imageOrigin);
            float x = local.getX() + ownerOrigin[0] - imageOrigin[0];
            float y = local.getY() + ownerOrigin[1] - imageOrigin[1];
            long time = local.getDownTime();
            int id = local.getPointerId(0);
            if (action == MotionEvent.ACTION_DOWN) {
                w.input.down(time, id, x, y, image.getWidth(), image.getHeight());
            } else if (action == MotionEvent.ACTION_MOVE) {
                w.input.move(time, id, x, y);
            } else if (action == MotionEvent.ACTION_UP) {
                w.input.up(time, id);
            } else {
                w.input.cancel();
            }
        }
        if (previous != w.input.point()) requestFrame(w);
    }

    @Override public void cancel() {
        Window w = current;
        if (w == null || w.input.point() == null) return;
        w.input.cancel();
        requestFrame(w);
    }

    // The verified Home window owns one render at a time. Gaze is optional: the original
    // timed breath, posture and hair are evaluated by draw() even when the user is not touching.
    private void requestFrame(Window w) {
        if (!presented || !active(w) || w.framePending) return;
        w.framePending = true;
        ui.postDelayed(() -> {
            if (!presented || !active(w)) return;
            RENDER.execute(() -> {
                if (w.retired) return;
                HistoricalGeometryInput.Point point = w.input.point();
                ClassicGaze.View placement = w.placement;
                try {
                    w.scene.drawPose(placement, point != null,
                            point == null ? 0 : point.x, point == null ? 0 : point.y,
                            () -> !w.retired && w.input.canPresent(point) && w.placement == placement);
                    ui.post(() -> {
                        if (!active(w)) return;
                        w.framePending = false;
                        requestFrame(w);
                    });
                } catch (RuntimeException | LinkageError rejected) {
                    ui.post(() -> {
                        if (active(w)) reject();
                    });
                }
            });
        }, FRAME_MS);
    }

    @Override public void onSurfaceTextureSizeChanged(SurfaceTexture surface, int width, int height) {
        Window w = current;
        if (w == null) {
            // Available can precede the resize back from the expanded layout. Only start
            // once this same, still-current TextureView has its exact qualification size.
            beginQualification(surface, width, height);
            return;
        }
        if (w.surface != surface || !active(w)) return;
        if (!presented) {
            if (width != WIDTH || height != HEIGHT) reject();
            return;
        }
        if (width <= 0 || height <= 0) {
            reject();
            return;
        }
        w.input.cancel();
        surface.setDefaultBufferSize(width, height);
        w.placement = homeView(width, height);
        requestFrame(w);
    }

    // PROVISIONAL P1. L1 portrait shows the ears near the top and crops the lower legs.
    // Keep the 2480 x 3507 formula canvas centered horizontally and project in width units.
    private static ClassicGaze.View homeView(int width, int height) {
        float scale = 1.7f;
        float top = (float) height / width - .08f;
        return new ClassicGaze.View(scale, scale, 0, top - scale * 3507f / 2480f);
    }

    @Override public boolean onSurfaceTextureDestroyed(SurfaceTexture surface) {
        Window window = current;
        if (window == null || window.surface != surface) return true;
        retire();
        current = null;
        // The Android TextureView may stay attached after losing its SurfaceTexture.
        // Do not leave it expanded, or reuse the old window's readback on its successor.
        image.setLayoutParams(new LayoutParams(WIDTH, HEIGHT, Gravity.CENTER));
        return window.lease.destroyed();
    }

    @Override public void onSurfaceTextureUpdated(SurfaceTexture surface) {
        Window window = current;
        if (window != null && window.surface == surface && active(window)) window.lease.updated();
    }

    @Override protected void onDetachedFromWindow() {
        mounted = false;
        retire();
        if (layer.getParent() instanceof FrameLayout) {
            FrameLayout host = (FrameLayout) layer.getParent();
            layer.setVisibility(INVISIBLE);
            ui.post(() -> {
                if (layer.getParent() == host) host.removeView(layer);
            });
        }
        super.onDetachedFromWindow();
    }

    private void retire() {
        Window w = current;
        if (w != null && !w.retired) {
            w.retired = true;
            w.input.cancel();
            RENDER.execute(() -> {
                try {
                    if (w.scene != null) w.scene.close();
                } finally {
                    ui.post(() -> {
                        if (w.lease.returnedOnUi()) w.surface.release();
                    });
                }
            });
        }
        presented = false;
        label.setVisibility(INVISIBLE);
        if (getParent() instanceof View) ((View) getParent()).invalidate();
    }

    private void reject() {
        rejected = true;
        retire();
        image.setVisibility(INVISIBLE);
    }

    private boolean active(Window w) {
        return current == w && !w.retired && mounted && isAttachedToWindow() && image.isAvailable()
                && image.getSurfaceTexture() == w.surface;
    }

    private void latch(Window w, ClassicAndroidVisualProbe.Result outcome, long deadline) {
        if (!active(w)) return;
        if (SystemClock.uptimeMillis() >= deadline) {
            reject();
            return;
        }
        long timestamp = w.surface.getTimestamp();
        if (image.getWidth() != WIDTH || image.getHeight() != HEIGHT
                || !w.lease.inspectable(true, timestamp)) {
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
            // The 400 x 560 readback above remains a qualification surface only. Render
            // subsequent frames at workspace resolution, including live gaze and physics.
            w.placement = homeView(image.getWidth(), image.getHeight());
            image.setLayoutParams(new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
            requestFrame(w);
            // Keep the diagnostic caption for an embedded preview, outside the full Home surface.
            if (layer.getParent() == this) label.setVisibility(VISIBLE);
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
        final HistoricalGeometryInput input = new HistoricalGeometryInput();
        volatile boolean retired;
        volatile ClassicGaze.View placement;
        boolean framePending;
        ClassicAndroidVisualProbe.Scene scene; // GL worker only.

        Window(SurfaceTexture surface) {
            this.surface = surface;
            lease.begin(surface.getTimestamp());
        }
    }
}
