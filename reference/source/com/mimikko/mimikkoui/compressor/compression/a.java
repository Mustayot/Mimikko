package com.mimikko.mimikkoui.compressor.compression;

import android.annotation.TargetApi;
import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLExt;
import android.opengl.EGLSurface;
import android.view.Surface;

/* compiled from: InputSurface.java */
@TargetApi(18)
/* loaded from: classes.dex */
public class a {
    private static final int EGL_OPENGL_ES2_BIT = 4;
    private static final int EGL_RECORDABLE_ANDROID = 12610;
    private static final boolean bSj = false;
    private EGLDisplay bSk;
    private EGLContext bSl;
    private EGLSurface bSm;
    private Surface bSn;

    public a(Surface surface) {
        if (surface == null) {
            throw new NullPointerException();
        }
        this.bSn = surface;
        ZW();
    }

    private void ZW() {
        this.bSk = EGL14.eglGetDisplay(0);
        if (this.bSk == EGL14.EGL_NO_DISPLAY) {
            throw new RuntimeException("unable to get EGL14 display");
        }
        int[] iArr = new int[2];
        if (!EGL14.eglInitialize(this.bSk, iArr, 0, iArr, 1)) {
            this.bSk = null;
            throw new RuntimeException("unable to initialize EGL14");
        }
        EGLConfig[] eGLConfigArr = new EGLConfig[1];
        if (!EGL14.eglChooseConfig(this.bSk, new int[]{12324, 8, 12323, 8, 12322, 8, 12352, 4, EGL_RECORDABLE_ANDROID, 1, 12344}, 0, eGLConfigArr, 0, eGLConfigArr.length, new int[1], 0)) {
            throw new RuntimeException("unable to find RGB888+recordable ES2 EGL config");
        }
        this.bSl = EGL14.eglCreateContext(this.bSk, eGLConfigArr[0], EGL14.EGL_NO_CONTEXT, new int[]{12440, 2, 12344}, 0);
        fg("eglCreateContext");
        if (this.bSl == null) {
            throw new RuntimeException("null context");
        }
        this.bSm = EGL14.eglCreateWindowSurface(this.bSk, eGLConfigArr[0], this.bSn, new int[]{12344}, 0);
        fg("eglCreateWindowSurface");
        if (this.bSm == null) {
            throw new RuntimeException("surface was null");
        }
    }

    public void release() {
        if (EGL14.eglGetCurrentContext().equals(this.bSl)) {
            EGL14.eglMakeCurrent(this.bSk, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT);
        }
        EGL14.eglDestroySurface(this.bSk, this.bSm);
        EGL14.eglDestroyContext(this.bSk, this.bSl);
        this.bSn.release();
        this.bSk = null;
        this.bSl = null;
        this.bSm = null;
        this.bSn = null;
    }

    public void ZX() {
        if (!EGL14.eglMakeCurrent(this.bSk, this.bSm, this.bSm, this.bSl)) {
            throw new RuntimeException("eglMakeCurrent failed");
        }
    }

    public boolean ZY() {
        return EGL14.eglSwapBuffers(this.bSk, this.bSm);
    }

    public Surface getSurface() {
        return this.bSn;
    }

    public void bY(long j) {
        EGLExt.eglPresentationTimeANDROID(this.bSk, this.bSm, j);
    }

    private void fg(String str) {
        boolean z = false;
        while (EGL14.eglGetError() != 12288) {
            z = true;
        }
        if (z) {
            throw new RuntimeException("EGL error encountered (see log)");
        }
    }
}
