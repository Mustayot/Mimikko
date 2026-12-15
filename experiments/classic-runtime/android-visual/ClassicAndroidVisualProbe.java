package org.mimikko.launcher.companion;

import android.graphics.SurfaceTexture;
import android.os.Looper;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.file.Path;
import java.util.Map;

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
     * current SurfaceTexture and keeps that lease until this call returns. appFiles must be the
     * test app's private files root. Inputs are explicitly authorized readable assets.
     */
    static Result render(SurfaceTexture texture, int width, int height, Path appFiles,
            String release, String skin, String color, Map<String, ClassicVerifiedFiles.Pin> pins,
            float[] placement, ClassicGaze.View view, boolean clearAtlases,
            Runnable beforeSwap) throws IOException {
        if (Looper.myLooper() == Looper.getMainLooper()) throw new IllegalStateException("Worker only");
        if (texture == null || width < 1 || width > 1024 || height < 1 || height > 1024) {
            throw new IllegalArgumentException("Unsupported visual qualification window");
        }
        ClassicVisualPack visual = ClassicVisualPack.prepare(
                ClassicVerifiedFiles.read(appFiles, release, pins), skin, color);
        ClassicGlWindow window = new ClassicGlWindow();
        try {
            GL10 gl = window.open(texture);
            int surfaceWidth = window.width(), surfaceHeight = window.height();
            if (surfaceWidth != width || surfaceHeight != height) {
                throw new IOException("EGL buffer does not match the fixed TextureView");
            }
            ClassicGles model = ClassicGles.openVisualProbe(gl, visual, placement, view, clearAtlases);
            try {
                model.draw(surfaceWidth, surfaceHeight);
                ByteBuffer pixels = ByteBuffer.allocateDirect(surfaceWidth * surfaceHeight * 4);
                gl.glReadPixels(0, 0, surfaceWidth, surfaceHeight, GL10.GL_RGBA, GL10.GL_UNSIGNED_BYTE, pixels);
                if (gl.glGetError() != GL10.GL_NO_ERROR) throw new IOException("Visual readback failed");
                int visible = 0;
                for (int alpha = 3; alpha < pixels.capacity(); alpha += 4) {
                    if (pixels.get(alpha) != 0) visible++;
                }
                if (clearAtlases ? visible != 0 : visible == 0 || visible == surfaceWidth * surfaceHeight) {
                    throw new IOException(clearAtlases ? "Cleared atlases drew visible pixels" : "Expected transparent figure");
                }
                String renderer = gl.glGetString(GL10.GL_RENDERER);
                beforeSwap.run();
                window.swap();
                return new Result(surfaceWidth, surfaceHeight, visible, renderer);
            } finally {
                model.release();
            }
        } finally {
            window.close();
        }
    }
}
