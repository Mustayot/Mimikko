package org.mimikko.launcher.companion;

import android.graphics.SurfaceTexture;
import android.os.Looper;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.function.BooleanSupplier;

import javax.microedition.khronos.opengles.GL10;

/** Experiment-only one-shot GLES capture. No Home, media, gesture, receipt or readiness. */
final class ClassicAndroidVisualProbe {
    private ClassicAndroidVisualProbe() {}

    static final class Result {
        final int width, height, visiblePixels;
        final String renderer;

        Result(int width, int height, int visiblePixels, String renderer) {
            this.width = width;
            this.height = height;
            this.visiblePixels = visiblePixels;
            this.renderer = renderer;
        }
    }

    /**
     * Worker only. A disposable instrumentation owner supplies its own attached TextureView's
     * current SurfaceTexture and keeps that lease until this call returns. Both phases receive
     * the same already verified geometry snapshot from the test runner.
     */
    static Result render(SurfaceTexture texture, int width, int height, VisualProbeSpec snapshot,
            boolean clearAtlases, Runnable beforeSwap) throws IOException {
        try (Scene scene = Scene.open(texture, width, height, snapshot, clearAtlases)) {
            return scene.firstFrame(clearAtlases, beforeSwap);
        }
    }

    /** One worker-owned texture and model; ready to draw later frames after initial readback. */
    static final class Scene implements AutoCloseable {
        private final ClassicGlWindow window;
        private final GL10 gl;
        private final ClassicGles model;
        private final int width, height;

        private Scene(ClassicGlWindow window, GL10 gl, ClassicGles model, int width, int height) {
            this.window = window;
            this.gl = gl;
            this.model = model;
            this.width = width;
            this.height = height;
        }

        static Scene open(SurfaceTexture texture, int width, int height, VisualProbeSpec snapshot,
                boolean clearAtlases) throws IOException {
            if (Looper.myLooper() == Looper.getMainLooper()) throw new IllegalStateException("Worker only");
            if (texture == null || width < 1 || width > 1024 || height < 1 || height > 1024) {
                throw new IllegalArgumentException("Unsupported visual qualification window");
            }
            ClassicGlWindow window = new ClassicGlWindow();
            boolean opened = false;
            try {
                GL10 gl = window.open(texture);
                if (window.width() != width || window.height() != height) {
                    throw new IOException("EGL buffer does not match the fixed TextureView");
                }
                ClassicGles model = ClassicGles.openVisualProbe(
                        gl, snapshot.geometry, snapshot.placement(), snapshot.view, clearAtlases);
                Scene scene = new Scene(window, gl, model, width, height);
                opened = true;
                return scene;
            } finally {
                if (!opened) window.close();
            }
        }

        Result firstFrame(boolean clearAtlases, Runnable beforeSwap) throws IOException {
            model.draw(width, height);
            ByteBuffer pixels = ByteBuffer.allocateDirect(width * height * 4);
            gl.glReadPixels(0, 0, width, height, GL10.GL_RGBA, GL10.GL_UNSIGNED_BYTE, pixels);
            if (gl.glGetError() != GL10.GL_NO_ERROR) throw new IOException("Visual readback failed");
            int visible = 0;
            for (int alpha = 3; alpha < pixels.capacity(); alpha += 4) {
                if (pixels.get(alpha) != 0) visible++;
            }
            if (clearAtlases ? visible != 0 : visible == 0 || visible == width * height) {
                throw new IOException(clearAtlases ? "Cleared atlases drew visible pixels" : "Expected transparent figure");
            }
            String renderer = gl.glGetString(GL10.GL_RENDERER);
            beforeSwap.run();
            window.swap();
            return new Result(width, height, visible, renderer);
        }

        // Only the Home owner resizes after the fixed, independently checked first frame.
        // Query EGL on its worker. A swap can be required before the new buffer size takes effect.
        void drawPose(int viewWidth, int viewHeight, boolean tracking, float x, float y,
                BooleanSupplier beforeSwap) {
            int w = window.width(), h = window.height();
            // Keep the staged view from Scene.open. While EGL catches up after resize,
            // map TextureView input into the same buffer coordinate system that draws it.
            model.look(tracking, x * w / viewWidth, y * h / viewHeight, w, h);
            model.draw(w, h);
            if (beforeSwap.getAsBoolean()) window.swap();
        }

        @Override public void close() {
            try {
                model.release();
            } finally {
                window.close();
            }
        }
    }
}
