package org.mimikko.launcher.companion;

import android.graphics.SurfaceTexture;
import android.os.Looper;

import java.io.IOException;
import java.nio.ByteBuffer;

import javax.microedition.khronos.opengles.GL10;

/** Experiment-only one-shot GLES capture. No Home, media, gesture, receipt or readiness. */
final class ClassicAndroidVisualProbe {
    private ClassicAndroidVisualProbe() {}

    static final class Result {
        final int width, height, visiblePixels;
        final int[] physicsReadback;
        final String renderer;

        Result(int width, int height, int visiblePixels, String renderer, int[] physicsReadback) {
            this.width = width;
            this.height = height;
            this.visiblePixels = visiblePixels;
            this.renderer = renderer;
            this.physicsReadback = physicsReadback;
        }
    }

    /**
     * Worker only. A disposable instrumentation owner supplies its own attached TextureView's
     * current SurfaceTexture and keeps that lease until this call returns. All phases receive
     * the same already verified geometry snapshot from the test runner.
     */
    static Result render(SurfaceTexture texture, int width, int height, VisualProbeSpec snapshot,
            VisualProbePhase phase, Runnable beforeSwap) throws IOException {
        if (Looper.myLooper() == Looper.getMainLooper()) throw new IllegalStateException("Worker only");
        if (texture == null || width < 1 || width > 1024 || height < 1 || height > 1024) {
            throw new IllegalArgumentException("Unsupported visual qualification window");
        }
        ClassicGlWindow window = new ClassicGlWindow();
        try {
            GL10 gl = window.open(texture);
            int surfaceWidth = window.width(), surfaceHeight = window.height();
            if (surfaceWidth != width || surfaceHeight != height) {
                throw new IOException("EGL buffer does not match the fixed TextureView");
            }
            ClassicGles model = ClassicGles.openVisualProbe(
                    gl, snapshot.geometry, snapshot.placement(), snapshot.view, phase.clear);
            try {
                if (phase.physics) model.drawPhysicsProbe(surfaceWidth, surfaceHeight, phase.simulate);
                else model.draw(surfaceWidth, surfaceHeight);
                ByteBuffer pixels = ByteBuffer.allocateDirect(surfaceWidth * surfaceHeight * 4);
                gl.glReadPixels(0, 0, surfaceWidth, surfaceHeight, GL10.GL_RGBA, GL10.GL_UNSIGNED_BYTE, pixels);
                if (gl.glGetError() != GL10.GL_NO_ERROR) throw new IOException("Visual readback failed");
                int visible = 0;
                for (int alpha = 3; alpha < pixels.capacity(); alpha += 4) {
                    if (pixels.get(alpha) != 0) visible++;
                }
                if (phase.clear ? visible != 0 : visible == 0 || visible == surfaceWidth * surfaceHeight) {
                    throw new IOException(phase.clear ? "Cleared atlases drew visible pixels" : "Expected transparent figure");
                }
                int[] physicsReadback = phase.physics ? new int[surfaceWidth * surfaceHeight] : null;
                if (physicsReadback != null) {
                    for (int i = 0; i < physicsReadback.length; i++) physicsReadback[i] = pixels.getInt(i * 4);
                }
                String renderer = gl.glGetString(GL10.GL_RENDERER);
                beforeSwap.run();
                window.swap();
                return new Result(surfaceWidth, surfaceHeight, visible, renderer, physicsReadback);
            } finally {
                model.release();
            }
        } finally {
            window.close();
        }
    }
}
