package org.mimikko.launcher.companion;

import android.graphics.SurfaceTexture;

import javax.microedition.khronos.egl.EGL10;
import javax.microedition.khronos.egl.EGL11;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.egl.EGLContext;
import javax.microedition.khronos.egl.EGLDisplay;
import javax.microedition.khronos.egl.EGLSurface;
import javax.microedition.khronos.opengles.GL10;

/** EGL10 + GLES1, with an alpha channel for the workspace underlay. GL thread only. */
final class ClassicGlWindow {
    private final EGL10 egl = (EGL10) EGLContext.getEGL();
    private EGLDisplay display = EGL10.EGL_NO_DISPLAY;
    private EGLContext context = EGL10.EGL_NO_CONTEXT;
    private EGLSurface window = EGL10.EGL_NO_SURFACE;
    private boolean initialized;

    GL10 open(SurfaceTexture target) {
        display = egl.eglGetDisplay(EGL10.EGL_DEFAULT_DISPLAY);
        require(display != EGL10.EGL_NO_DISPLAY && egl.eglInitialize(display, new int[2]));
        initialized = true;
        EGLConfig[] configs = new EGLConfig[1];
        int[] count = new int[1];
        int[] attributes = {
                EGL10.EGL_SURFACE_TYPE, EGL10.EGL_WINDOW_BIT,
                EGL10.EGL_RENDERABLE_TYPE, 1, // EGL_OPENGL_ES_BIT
                EGL10.EGL_RED_SIZE, 8, EGL10.EGL_GREEN_SIZE, 8,
                EGL10.EGL_BLUE_SIZE, 8, EGL10.EGL_ALPHA_SIZE, 8, EGL10.EGL_NONE
        };
        require(egl.eglChooseConfig(display, attributes, configs, 1, count) && count[0] > 0);
        context = egl.eglCreateContext(display, configs[0], EGL10.EGL_NO_CONTEXT,
                new int[] {EGL10.EGL_NONE});
        require(context != EGL10.EGL_NO_CONTEXT);
        window = egl.eglCreateWindowSurface(display, configs[0], target, null);
        require(window != EGL10.EGL_NO_SURFACE);
        require(egl.eglMakeCurrent(display, window, window, context));
        return (GL10) context.getGL();
    }

    int width() { return dimension(EGL10.EGL_WIDTH); }

    int height() { return dimension(EGL10.EGL_HEIGHT); }

    private int dimension(int attribute) {
        int[] value = new int[1];
        require(egl.eglQuerySurface(display, window, attribute, value) && value[0] > 0);
        return value[0];
    }

    void swap() {
        if (egl.eglSwapBuffers(display, window)) return;
        if (egl.eglGetError() == EGL11.EGL_CONTEXT_LOST) throw new ClassicRenderLoop.ContextLost();
        require(false);
    }

    void close() {
        if (!initialized) return;
        initialized = false;
        egl.eglMakeCurrent(display, EGL10.EGL_NO_SURFACE, EGL10.EGL_NO_SURFACE,
                EGL10.EGL_NO_CONTEXT);
        if (window != EGL10.EGL_NO_SURFACE) egl.eglDestroySurface(display, window);
        if (context != EGL10.EGL_NO_CONTEXT) egl.eglDestroyContext(display, context);
        egl.eglTerminate(display);
    }

    private static void require(boolean ok) {
        if (!ok) throw new IllegalStateException("Classic EGL window unavailable");
    }
}
