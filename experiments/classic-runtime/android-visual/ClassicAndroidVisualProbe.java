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
            float[] placement, ClassicGaze.View view) throws IOException {
        if (Looper.myLooper() == Looper.getMainLooper()) throw new IllegalStateException("Worker only");
        if (texture == null || width < 1 || width > 1024 || height < 1 || height > 1024) {
            throw new IllegalArgumentException("Unsupported visual qualification window");
        }
        ClassicVisualPack visual = ClassicVisualPack.prepare(
                ClassicVerifiedFiles.read(appFiles, release, pins), skin, color);
        ClassicGlWindow window = new ClassicGlWindow();
        try {
            GL10 gl = window.open(texture);
            ClassicGles model = ClassicGles.openVisualProbe(gl, visual, placement, view);
            try {
                model.draw(width, height);
                ByteBuffer pixels = ByteBuffer.allocateDirect(width * height * 4);
                gl.glReadPixels(0, 0, width, height, GL10.GL_RGBA, GL10.GL_UNSIGNED_BYTE, pixels);
                if (gl.glGetError() != GL10.GL_NO_ERROR) throw new IOException("Visual readback failed");
                int visible = 0;
                for (int alpha = 3; alpha < pixels.capacity(); alpha += 4) {
                    if (pixels.get(alpha) != 0) visible++;
                }
                if (visible == 0 || visible == width * height) throw new IOException("Expected transparent figure");
                String renderer = gl.glGetString(GL10.GL_RENDERER);
                window.swap();
                return new Result(width, height, visible, renderer);
            } finally {
                model.release();
            }
        } finally {
            window.close();
        }
    }
}
