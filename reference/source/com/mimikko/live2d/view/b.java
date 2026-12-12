package com.mimikko.live2d.view;

import android.opengl.GLSurfaceView;
import com.mimikko.live2d.framework.n;
import def.aud;
import def.bgl;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

/* compiled from: Live2dRenderer.java */
/* loaded from: classes.dex */
public class b implements GLSurfaceView.Renderer {
    private static final String TAG = "Live2dRenderer";
    private static final long bQA = 16;
    private a bQB;
    private volatile float[] bQD;
    private long bQE;
    private float bMS = 0.0f;
    private float bMT = 0.0f;
    private boolean bQC = false;

    public b(a aVar) {
        this.bQB = aVar;
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceCreated(GL10 gl10, EGLConfig eGLConfig) {
        bgl.d(TAG, "onSurfaceCreated");
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceChanged(GL10 gl10, int i, int i2) {
        bgl.d(TAG, "onSurfaceChanged width=" + i + ", height=" + i2);
        this.bQB.onSurfaceChanged(gl10, i, i2);
        gl10.glViewport(0, 0, i, i2);
        gl10.glMatrixMode(5889);
        gl10.glLoadIdentity();
        n viewMatrix = this.bQB.getViewMatrix();
        if (viewMatrix != null) {
            gl10.glOrthof(viewMatrix.Yk(), viewMatrix.Yl(), viewMatrix.Ym(), viewMatrix.Yn(), 0.5f, -0.5f);
        }
        gl10.glMatrixMode(5888);
        gl10.glLoadIdentity();
        gl10.glClearColor(0.0f, 0.0f, 0.0f, 0.0f);
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onDrawFrame(GL10 gl10) {
        if (this.bQC) {
            if (this.bQE < 16) {
                try {
                    Thread.sleep(16 - this.bQE);
                } catch (InterruptedException e) {
                    e.printStackTrace();
                }
            }
            long currentTimeMillis = System.currentTimeMillis();
            gl10.glClear(16384);
            this.bQB.f(gl10);
            gl10.glMatrixMode(5888);
            gl10.glLoadIdentity();
            gl10.glDisable(2929);
            gl10.glDisable(2884);
            gl10.glEnable(3042);
            gl10.glBlendFunc(1, 771);
            gl10.glEnable(3553);
            gl10.glEnableClientState(32888);
            gl10.glEnableClientState(32884);
            gl10.glTexParameterx(3553, 10242, 33071);
            gl10.glTexParameterx(3553, 10243, 33071);
            gl10.glColor4f(1.0f, 1.0f, 1.0f, 1.0f);
            if (this.bQB.Zj()) {
                return;
            }
            gl10.glPushMatrix();
            n viewMatrix = this.bQB.getViewMatrix();
            if (viewMatrix != null) {
                this.bQD = viewMatrix.getArray();
                gl10.glMultMatrixf(this.bQD, 0);
            }
            aud Zm = this.bQB.Zm();
            if (Zm != null && Zm.isInitialized() && !Zm.XZ()) {
                Zm.update();
                Zm.c(gl10);
            }
            gl10.glPopMatrix();
            this.bQE = System.currentTimeMillis() - currentTimeMillis;
        }
    }

    public void i(float f, float f2, float f3) {
        this.bMS = f;
        this.bMT = f2;
    }

    public void cJ(boolean z) {
        this.bQC = z;
    }
}
