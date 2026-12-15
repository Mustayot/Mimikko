package org.mimikko.launcher.companion;

import android.app.Activity;
import android.app.Instrumentation;
import android.media.MediaExtractor;
import android.media.MediaFormat;
import android.media.MediaPlayer;
import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLSurface;
import android.opengl.GLES10;
import android.os.Bundle;
import android.os.Handler;
import android.os.HandlerThread;
import android.os.SystemClock;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;

/** Disposable Android platform check. No model, character, SDK or candidate readiness signal. */
public final class ClassicPlatformProbe extends Instrumentation {
    @Override public void onCreate(Bundle args) {
        super.onCreate(args);
        start();
    }

    @Override public void onStart() {
        Bundle report = new Bundle();
        boolean gl = false, voice = false;
        try {
            graphics();
            report.putString("gles1", "PASS");
            gl = true;
        } catch (Exception | AssertionError error) {
            report.putString("gles1", failure(error));
        }
        try {
            speech();
            report.putString("vorbis", "PASS");
            voice = true;
        } catch (Exception | AssertionError error) {
            report.putString("vorbis", failure(error));
        }
        finish(gl && voice ? Activity.RESULT_OK : Activity.RESULT_CANCELED, report);
    }

    private static String failure(Throwable error) {
        return error instanceof AssertionError ? "FAIL_" + error.getMessage()
                : "ERROR_" + error.getClass().getSimpleName();
    }

    private static void check(boolean ok, String stage) {
        if (!ok) throw new AssertionError(stage);
    }

    private static void graphics() {
        EGLDisplay display = EGL14.eglGetDisplay(EGL14.EGL_DEFAULT_DISPLAY);
        int[] version = new int[2];
        check(EGL14.eglInitialize(display, version, 0, version, 1), "init");
        try {
            int[] spec = {EGL14.EGL_SURFACE_TYPE, EGL14.EGL_PBUFFER_BIT,
                    EGL14.EGL_RENDERABLE_TYPE, EGL14.EGL_OPENGL_ES_BIT,
                    EGL14.EGL_RED_SIZE, 8, EGL14.EGL_GREEN_SIZE, 8, EGL14.EGL_BLUE_SIZE, 8,
                    EGL14.EGL_ALPHA_SIZE, 8, EGL14.EGL_DEPTH_SIZE, 16, EGL14.EGL_NONE};
            EGLConfig[] config = new EGLConfig[1];
            int[] count = new int[1];
            check(EGL14.eglChooseConfig(display, spec, 0, config, 0, 1, count, 0)
                    && count[0] > 0, "rgba_depth");
            draw(display, config[0], 0);
            draw(display, config[0], 1);
        } finally {
            EGL14.eglTerminate(display);
        }
    }

    private static void draw(EGLDisplay display, EGLConfig config, int channel) {
        EGLContext context = EGL14.eglCreateContext(display, config, EGL14.EGL_NO_CONTEXT,
                new int[] {EGL14.EGL_CONTEXT_CLIENT_VERSION, 1, EGL14.EGL_NONE}, 0);
        check(!EGL14.EGL_NO_CONTEXT.equals(context), "context_" + channel);
        EGLSurface surface = EGL14.eglCreatePbufferSurface(display, config,
                new int[] {EGL14.EGL_WIDTH, 8, EGL14.EGL_HEIGHT, 8, EGL14.EGL_NONE}, 0);
        try {
            check(!EGL14.EGL_NO_SURFACE.equals(surface)
                    && EGL14.eglMakeCurrent(display, surface, surface, context), "pbuffer");
            int[] id = new int[1];
            check(EGL14.eglQueryContext(display, context, EGL14.EGL_CONTEXT_CLIENT_VERSION,
                    id, 0) && id[0] == 1, "not_es1");
            GLES10.glViewport(0, 0, 8, 8);
            GLES10.glClearColor(0, 0, 0, 0);
            GLES10.glClear(GLES10.GL_COLOR_BUFFER_BIT);
            GLES10.glEnable(GLES10.GL_BLEND);
            GLES10.glBlendFunc(GLES10.GL_ONE, GLES10.GL_ONE_MINUS_SRC_ALPHA);
            GLES10.glEnable(GLES10.GL_TEXTURE_2D);
            GLES10.glGenTextures(1, id, 0);
            GLES10.glBindTexture(GLES10.GL_TEXTURE_2D, id[0]);
            GLES10.glTexParameterf(GLES10.GL_TEXTURE_2D, GLES10.GL_TEXTURE_MIN_FILTER, GLES10.GL_NEAREST);
            GLES10.glTexParameterf(GLES10.GL_TEXTURE_2D, GLES10.GL_TEXTURE_MAG_FILTER, GLES10.GL_NEAREST);
            // Premultiplied 50% red, then green after a complete unshared context recreation.
            ByteBuffer texel = ByteBuffer.allocateDirect(4);
            for (int i = 0; i < 3; i++) texel.put(i, (byte) (i == channel ? 128 : 0));
            texel.put(3, (byte) 128);
            GLES10.glTexImage2D(GLES10.GL_TEXTURE_2D, 0, GLES10.GL_RGBA, 1, 1, 0,
                    GLES10.GL_RGBA, GLES10.GL_UNSIGNED_BYTE, texel);
            FloatBuffer vertices = floats(-1, -1, 0, -1, -1, 1, 0, 1);
            FloatBuffer uv = floats(0, 0, 1, 0, 0, 1, 1, 1);
            GLES10.glEnableClientState(GLES10.GL_VERTEX_ARRAY);
            GLES10.glEnableClientState(GLES10.GL_TEXTURE_COORD_ARRAY);
            GLES10.glVertexPointer(2, GLES10.GL_FLOAT, 0, vertices);
            GLES10.glTexCoordPointer(2, GLES10.GL_FLOAT, 0, uv);
            GLES10.glDrawArrays(GLES10.GL_TRIANGLE_STRIP, 0, 4);
            ByteBuffer pixels = ByteBuffer.allocateDirect(8 * 8 * 4);
            GLES10.glReadPixels(0, 0, 8, 8, GLES10.GL_RGBA, GLES10.GL_UNSIGNED_BYTE, pixels);
            check(GLES10.glGetError() == GLES10.GL_NO_ERROR, "draw_" + channel);
            for (int i = 0; i < 4; i++) {
                int expected = i == channel || i == 3 ? 128 : 0;
                check(Math.abs((pixels.get(4 * (3 * 8 + 2) + i) & 255) - expected) <= 1,
                        "texel_" + channel);
                check(pixels.get(4 * (3 * 8 + 6) + i) == 0, "transparent_" + channel);
            }
        } finally {
            EGL14.eglMakeCurrent(display, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE,
                    EGL14.EGL_NO_CONTEXT);
            if (!EGL14.EGL_NO_SURFACE.equals(surface)) EGL14.eglDestroySurface(display, surface);
            check(EGL14.eglDestroyContext(display, context), "destroy");
        }
    }

    private static FloatBuffer floats(float... data) {
        FloatBuffer result = ByteBuffer.allocateDirect(data.length * 4)
                .order(ByteOrder.nativeOrder()).asFloatBuffer();
        result.put(data);
        result.position(0);
        return result;
    }

    private void speech() throws Exception {
        File clip = new File(getTargetContext().getCacheDir(), "isolated-platform-probe.ogg");
        try (InputStream in = getContext().getAssets().open("host-tone.ogg");
                FileOutputStream out = new FileOutputStream(clip)) {
            byte[] block = new byte[4096];
            int n;
            while ((n = in.read(block)) != -1) out.write(block, 0, n);
        }
        MediaExtractor extractor = new MediaExtractor();
        try {
            extractor.setDataSource(clip.getPath());
            check(extractor.getTrackCount() == 1 && "audio/vorbis".equals(
                    extractor.getTrackFormat(0).getString(MediaFormat.KEY_MIME)), "mime");
        } finally {
            extractor.release();
        }
        HandlerThread thread = new HandlerThread("ProbeOutput");
        thread.start();
        Handler worker = new Handler(thread.getLooper());
        CountDownLatch done = new CountDownLatch(1);
        AtomicReference<String> result = new AtomicReference<>("timeout");
        MediaPlayer[] held = new MediaPlayer[1];
        try {
            worker.post(() -> {
                try (FileInputStream stream = new FileInputStream(clip)) {
                    MediaPlayer player = new MediaPlayer();
                    held[0] = player;
                    player.setOnErrorListener((p, what, extra) -> {
                        result.set("media_error");
                        done.countDown();
                        return true;
                    });
                    player.setDataSource(stream.getFD());
                    player.prepare();
                    check(Math.abs(player.getDuration() - 1000) < 100, "duration");
                    long start = SystemClock.elapsedRealtime();
                    player.setOnCompletionListener(p -> {
                        long elapsed = SystemClock.elapsedRealtime() - start;
                        result.set(elapsed >= 600 ? "completed" : "early");
                        done.countDown();
                    });
                    player.start();
                } catch (Exception | AssertionError error) {
                    result.set(failure(error));
                    done.countDown();
                }
            });
            check(done.await(15, TimeUnit.SECONDS) && "completed".equals(result.get()), result.get());
        } finally {
            worker.post(() -> { if (held[0] != null) held[0].release(); });
            thread.quitSafely();
            thread.join(3000);
            if (!thread.isAlive() && !clip.delete()) {
                throw new IllegalStateException("Cannot remove temporary synthetic clip");
            }
        }
    }
}
