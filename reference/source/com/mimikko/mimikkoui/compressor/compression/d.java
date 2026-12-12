package com.mimikko.mimikkoui.compressor.compression;

import android.annotation.TargetApi;
import android.graphics.SurfaceTexture;
import android.opengl.GLES20;
import android.view.Surface;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import javax.microedition.khronos.egl.EGL10;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.egl.EGLContext;
import javax.microedition.khronos.egl.EGLDisplay;
import javax.microedition.khronos.egl.EGLSurface;

/* compiled from: OutputSurface.java */
@TargetApi(16)
/* loaded from: classes.dex */
public class d implements SurfaceTexture.OnFrameAvailableListener {
    private static final int EGL_CONTEXT_CLIENT_VERSION = 12440;
    private static final int EGL_OPENGL_ES2_BIT = 4;
    private EGL10 bSM;
    private EGLDisplay bSN;
    private EGLContext bSO;
    private EGLSurface bSP;
    private SurfaceTexture bSQ;
    private final Object bSR;
    private boolean bSS;
    private f bST;
    private int bSU;
    private ByteBuffer bSV;
    private Surface bSn;
    private int mHeight;
    private int mWidth;

    public d(int i, int i2, int i3) {
        this.bSN = null;
        this.bSO = null;
        this.bSP = null;
        this.bSR = new Object();
        this.bSU = 0;
        if (i <= 0 || i2 <= 0) {
            throw new IllegalArgumentException();
        }
        this.mWidth = i;
        this.mHeight = i2;
        this.bSU = i3;
        this.bSV = ByteBuffer.allocateDirect(this.mWidth * this.mHeight * 4);
        this.bSV.order(ByteOrder.LITTLE_ENDIAN);
        bi(i, i2);
        ZX();
        setup();
    }

    public d() {
        this.bSN = null;
        this.bSO = null;
        this.bSP = null;
        this.bSR = new Object();
        this.bSU = 0;
        setup();
    }

    private void setup() {
        this.bST = new f(this.bSU);
        this.bST.aah();
        this.bSQ = new SurfaceTexture(this.bST.aag());
        this.bSQ.setOnFrameAvailableListener(this);
        this.bSn = new Surface(this.bSQ);
    }

    private void bi(int i, int i2) {
        this.bSM = (EGL10) EGLContext.getEGL();
        this.bSN = this.bSM.eglGetDisplay(EGL10.EGL_DEFAULT_DISPLAY);
        if (this.bSN == EGL10.EGL_NO_DISPLAY) {
            throw new RuntimeException("unable to get EGL10 display");
        }
        if (!this.bSM.eglInitialize(this.bSN, null)) {
            this.bSN = null;
            throw new RuntimeException("unable to initialize EGL10");
        }
        EGLConfig[] eGLConfigArr = new EGLConfig[1];
        if (!this.bSM.eglChooseConfig(this.bSN, new int[]{12324, 8, 12323, 8, 12322, 8, 12321, 8, 12339, 1, 12352, 4, 12344}, eGLConfigArr, eGLConfigArr.length, new int[1])) {
            throw new RuntimeException("unable to find RGB888+pbuffer EGL config");
        }
        this.bSO = this.bSM.eglCreateContext(this.bSN, eGLConfigArr[0], EGL10.EGL_NO_CONTEXT, new int[]{EGL_CONTEXT_CLIENT_VERSION, 2, 12344});
        fg("eglCreateContext");
        if (this.bSO == null) {
            throw new RuntimeException("null context");
        }
        this.bSP = this.bSM.eglCreatePbufferSurface(this.bSN, eGLConfigArr[0], new int[]{12375, i, 12374, i2, 12344});
        fg("eglCreatePbufferSurface");
        if (this.bSP == null) {
            throw new RuntimeException("surface was null");
        }
    }

    public void release() {
        if (this.bSM != null) {
            if (this.bSM.eglGetCurrentContext().equals(this.bSO)) {
                this.bSM.eglMakeCurrent(this.bSN, EGL10.EGL_NO_SURFACE, EGL10.EGL_NO_SURFACE, EGL10.EGL_NO_CONTEXT);
            }
            this.bSM.eglDestroySurface(this.bSN, this.bSP);
            this.bSM.eglDestroyContext(this.bSN, this.bSO);
        }
        this.bSn.release();
        this.bSN = null;
        this.bSO = null;
        this.bSP = null;
        this.bSM = null;
        this.bST = null;
        this.bSn = null;
        this.bSQ = null;
    }

    public void ZX() {
        if (this.bSM == null) {
            throw new RuntimeException("not configured for makeCurrent");
        }
        fg("before makeCurrent");
        if (!this.bSM.eglMakeCurrent(this.bSN, this.bSP, this.bSP, this.bSO)) {
            throw new RuntimeException("eglMakeCurrent failed");
        }
    }

    public Surface getSurface() {
        return this.bSn;
    }

    public void fi(String str) {
        this.bST.fi(str);
    }

    public void aae() {
        synchronized (this.bSR) {
            do {
                if (!this.bSS) {
                    try {
                        this.bSR.wait(UserCardPresenter.cxy);
                    } catch (InterruptedException e) {
                        throw new RuntimeException(e);
                    }
                } else {
                    this.bSS = false;
                }
            } while (this.bSS);
            throw new RuntimeException("Surface frame wait timed out");
        }
        this.bST.fj("before updateTexImage");
        this.bSQ.updateTexImage();
    }

    public void cL(boolean z) {
        this.bST.a(this.bSQ, z);
    }

    @Override // android.graphics.SurfaceTexture.OnFrameAvailableListener
    public void onFrameAvailable(SurfaceTexture surfaceTexture) {
        synchronized (this.bSR) {
            if (this.bSS) {
                throw new RuntimeException("mFrameAvailable already set, frame could be dropped");
            }
            this.bSS = true;
            this.bSR.notifyAll();
        }
    }

    public ByteBuffer aaf() {
        this.bSV.rewind();
        GLES20.glReadPixels(0, 0, this.mWidth, this.mHeight, 6408, 5121, this.bSV);
        return this.bSV;
    }

    private void fg(String str) {
        if (this.bSM.eglGetError() != 12288) {
            throw new RuntimeException("EGL error encountered (see log)");
        }
    }
}
