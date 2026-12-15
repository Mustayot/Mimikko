package org.mimikko.launcher.companion;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.SurfaceTexture;
import android.os.Bundle;
import android.view.Gravity;
import android.view.TextureView;
import android.widget.FrameLayout;

import java.io.IOException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Consumer;

/** Dedicated test activity. Never linked from Home or from the regular application manifest. */
public final class VisualProbeActivity extends Activity {
    private static final int WIDTH = 400, HEIGHT = 560;
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private FrameLayout host;
    private Trial active;
    private boolean disposed;

    @Override public void onCreate(Bundle saved) {
        super.onCreate(saved);
        host = new FrameLayout(this);
        host.setBackgroundColor(Color.BLACK);
        setContentView(host);
    }

    void start(boolean clearAtlases, Consumer<Outcome> done) {
        if (disposed || (active != null && !active.delivered)) {
            throw new IllegalStateException("A visual trial is already active or its owner has closed");
        }
        if (active != null) host.removeView(active.view);
        Trial next = new Trial(clearAtlases, done);
        active = next;
        host.addView(next.view, new FrameLayout.LayoutParams(WIDTH, HEIGHT, Gravity.CENTER));
    }

    @Override protected void onDestroy() {
        disposed = true;
        active = null;
        host.removeAllViews();
        // Do not interrupt an EGL owner or release its SurfaceTexture until the worker returns.
        worker.shutdown();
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
            texture = surface;
            surface.setDefaultBufferSize(WIDTH, HEIGHT);
            worker.execute(() -> {
                ClassicAndroidVisualProbe.Result outcome = null;
                Throwable error = null;
                try {
                    VisualProbeSpec spec = VisualProbeSpec.read(getFilesDir().toPath());
                    outcome = ClassicAndroidVisualProbe.render(surface, WIDTH, HEIGHT, spec.appFiles,
                            spec.release, spec.skin, spec.color, spec.pins, spec.placement, spec.view,
                            clearAtlases, lease::beforeSwap);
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
                inspectUpdatedTexture();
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
            if (active != this || disposed || delivered || surface != texture) return;
            lease.updated(surface.getTimestamp());
            inspectUpdatedTexture();
        }

        private void inspectUpdatedTexture() {
            if (result == null || !lease.inspectable() || delivered || !view.isAvailable()
                    || view.getSurfaceTexture() != texture) return;
            Bitmap image = view.getBitmap(WIDTH, HEIGHT);
            if (image == null) {
                fail(new IOException("Unable to read the updated TextureView"));
                return;
            }
            int[] pixels = new int[WIDTH * HEIGHT];
            image.getPixels(pixels, 0, WIDTH, 0, 0, WIDTH, HEIGHT);
            int visible = 0;
            for (int pixel : pixels) if (Color.alpha(pixel) != 0) visible++;
            if (clearAtlases ? visible != 0 : visible == 0 || visible == pixels.length) {
                image.recycle();
                fail(new IOException(clearAtlases ? "Cleared atlases visibly rendered"
                        : "No transparent figure in updated TextureView"));
                return;
            }
            delivered = true;
            done.accept(new Outcome(result, visible, image, null));
        }

        private void fail(Throwable failure) {
            if (active != this || disposed || delivered) return;
            delivered = true;
            done.accept(new Outcome(null, 0, null, failure));
        }
    }
}
