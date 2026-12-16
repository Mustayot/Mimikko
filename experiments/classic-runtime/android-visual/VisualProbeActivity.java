package org.mimikko.launcher.companion;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.SurfaceTexture;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.TextureView;
import android.widget.FrameLayout;

import java.io.IOException;
import java.util.function.Consumer;

/** Dedicated test activity. Never linked from Home or from the regular application manifest. */
public final class VisualProbeActivity extends Activity {
    private static final int WIDTH = 400, HEIGHT = 560;
    private static final int LATCH_TIMEOUT_MS = 3000, LATCH_POLL_MS = 16;
    private final Handler ui = new Handler(Looper.getMainLooper());
    private VisualTrialPair<VisualProbeSpec> pair;
    private FrameLayout host;
    private Trial active;
    private boolean disposed;

    @Override public void onCreate(Bundle saved) {
        super.onCreate(saved);
        host = new FrameLayout(this);
        host.setBackgroundColor(Color.BLACK);
        setContentView(host);
    }

    void start(VisualTrialPair<VisualProbeSpec> accepted, boolean clearAtlases, Consumer<Outcome> done) {
        if (disposed || (pair != null && pair != accepted) || (active != null && !active.delivered)) {
            done.accept(new Outcome(null, 0, null, new IOException("Visual trial owner unavailable")));
            return;
        }
        pair = accepted;
        if (active != null) host.removeView(active.view);
        Trial next = new Trial(clearAtlases, done);
        active = next;
        host.addView(next.view, new FrameLayout.LayoutParams(WIDTH, HEIGHT, Gravity.CENTER));
    }

    @Override protected void onDestroy() {
        if (active != null) active.fail(new IOException("Visual trial owner destroyed"));
        disposed = true;
        active = null;
        host.removeAllViews();
        // No worker shutdown here: any owning trial must return and release its retained texture.
        super.onDestroy();
    }

    static final class Outcome {
        final ClassicAndroidVisualProbe.Result rendered;
        final int displayedPixels;
        final Bitmap image;
        final Throwable error;

        Outcome(ClassicAndroidVisualProbe.Result rendered, int displayedPixels, Bitmap image,
                Throwable error) {
            this.rendered = rendered;
            this.displayedPixels = displayedPixels;
            this.image = image;
            this.error = error;
        }
    }

    private final class Trial implements TextureView.SurfaceTextureListener {
        final TextureView view = new TextureView(VisualProbeActivity.this);
        final VisualSurfaceLease lease = new VisualSurfaceLease();
        final boolean clearAtlases;
        final Consumer<Outcome> done;
        SurfaceTexture texture;
        ClassicAndroidVisualProbe.Result result;
        boolean delivered;

        Trial(boolean clearAtlases, Consumer<Outcome> done) {
            this.clearAtlases = clearAtlases;
            this.done = done;
            view.setOpaque(false);
            view.setSurfaceTextureListener(this);
        }

        @Override public void onSurfaceTextureAvailable(SurfaceTexture surface, int w, int h) {
            if (active != this || delivered || disposed || texture != null) return;
            if (!view.isHardwareAccelerated() || w != WIDTH || h != HEIGHT) {
                fail(new IOException("Expected a fixed hardware-accelerated TextureView"));
                return;
            }
            surface.setDefaultBufferSize(WIDTH, HEIGHT);
            lease.begin(surface.getTimestamp());
            texture = surface;
            pair.submit(snapshot -> {
                ClassicAndroidVisualProbe.Result outcome = null;
                Throwable error = null;
                try {
                    outcome = ClassicAndroidVisualProbe.render(
                            surface, WIDTH, HEIGHT, snapshot, clearAtlases, lease::beforeSwap);
                } catch (IOException | RuntimeException | LinkageError failure) {
                    error = failure;
                }
                ClassicAndroidVisualProbe.Result evidence = outcome;
                Throwable failure = error;
                runOnUiThread(() -> finished(surface, evidence, failure));
            });
        }

        private void finished(SurfaceTexture surface, ClassicAndroidVisualProbe.Result readback,
                Throwable error) {
            if (lease.returnedOnUi()) surface.release();
            if (active != this || disposed || delivered) return;
            if (error != null) fail(error);
            else {
                result = readback;
                long deadline = SystemClock.uptimeMillis() + LATCH_TIMEOUT_MS;
                ui.post(() -> awaitLatchedFrame(surface, deadline));
            }
        }

        @Override public void onSurfaceTextureSizeChanged(SurfaceTexture surface, int w, int h) {
            if (surface == texture && (w != WIDTH || h != HEIGHT)) fail(new IOException("Test surface resized"));
        }

        @Override public boolean onSurfaceTextureDestroyed(SurfaceTexture surface) {
            if (surface != texture) return true;
            boolean releaseNow = lease.destroyed();
            if (active == this && !disposed && !delivered) fail(new IOException("Test surface was destroyed"));
            return releaseNow;
        }

        @Override public void onSurfaceTextureUpdated(SurfaceTexture surface) {
            // TextureView may only have queued its RenderThread update. Never copy from this listener.
            if (isCurrent(surface)) lease.updated();
        }

        private boolean isCurrent(SurfaceTexture surface) {
            return active == this && !disposed && !delivered && surface == texture
                    && view.isAttachedToWindow() && view.isAvailable() && view.getSurfaceTexture() == surface;
        }

        private void awaitLatchedFrame(SurfaceTexture surface, long deadline) {
            if (active != this || disposed || delivered) return;
            if (SystemClock.uptimeMillis() >= deadline) {
                fail(new IOException("No current post-swap TextureView latch"));
                return;
            }
            boolean current = isCurrent(surface);
            long timestamp = current ? surface.getTimestamp() : 0;
            if (!lease.inspectable(current, timestamp)) {
                ui.postDelayed(() -> awaitLatchedFrame(surface, deadline), LATCH_POLL_MS);
                return;
            }
            inspectLatchedFrame(surface, timestamp);
        }

        private void inspectLatchedFrame(SurfaceTexture surface, long timestamp) {
            Bitmap image = Bitmap.createBitmap(WIDTH, HEIGHT, Bitmap.Config.ARGB_8888);
            boolean successful = false;
            try {
                int[] first = copyPixels(image, VisualSurfaceLease.COPY_START_A);
                int[] second = copyPixels(image, VisualSurfaceLease.COPY_START_B);
                if (!isCurrent(surface) || surface.getTimestamp() != timestamp) {
                    throw new IOException("TextureView changed during capture");
                }
                int visible = VisualSurfaceLease.copiedVisible(first, second);
                if (clearAtlases ? visible != 0 : visible == 0 || visible == first.length) {
                    throw new IOException(clearAtlases ? "Cleared atlases visibly rendered"
                            : "No transparent figure in updated TextureView");
                }
                successful = true;
                delivered = true;
                done.accept(new Outcome(result, visible, image, null));
            } catch (IOException | RuntimeException error) {
                fail(error);
            } finally {
                if (!successful) image.recycle();
            }
        }

        private int[] copyPixels(Bitmap image, int sentinel) throws IOException {
            image.eraseColor(sentinel);
            if (view.getBitmap(image) != image) throw new IOException("TextureView copy not available");
            int[] pixels = new int[WIDTH * HEIGHT];
            image.getPixels(pixels, 0, WIDTH, 0, 0, WIDTH, HEIGHT);
            return pixels;
        }

        private void fail(Throwable failure) {
            if (active != this || disposed || delivered) return;
            delivered = true;
            done.accept(new Outcome(null, 0, null, failure));
        }
    }
}
