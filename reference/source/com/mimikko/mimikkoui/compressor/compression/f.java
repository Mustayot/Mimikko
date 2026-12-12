package com.mimikko.mimikkoui.compressor.compression;

import android.annotation.TargetApi;
import android.graphics.SurfaceTexture;
import android.opengl.GLES20;
import android.opengl.Matrix;
import java.nio.Buffer;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.FloatBuffer;

/* compiled from: TextureRenderer.java */
@TargetApi(16)
/* loaded from: classes.dex */
public class f {
    private static final int bSW = 4;
    private static final int bSX = 20;
    private static final int bSY = 0;
    private static final int bSZ = 3;
    private static final float[] bTa = {-1.0f, -1.0f, 0.0f, 0.0f, 0.0f, 1.0f, -1.0f, 0.0f, 1.0f, 0.0f, -1.0f, 1.0f, 0.0f, 0.0f, 1.0f, 1.0f, 1.0f, 0.0f, 1.0f, 1.0f};
    private static final String bTc = "uniform mat4 uMVPMatrix;\nuniform mat4 uSTMatrix;\nattribute vec4 aPosition;\nattribute vec4 aTextureCoord;\nvarying vec2 vTextureCoord;\nvoid main() {\n  gl_Position = uMVPMatrix * aPosition;\n  vTextureCoord = (uSTMatrix * aTextureCoord).xy;\n}\n";
    private static final String bTd = "#extension GL_OES_EGL_image_external : require\nprecision mediump float;\nvarying vec2 vTextureCoord;\nuniform samplerExternalOES sTexture;\nvoid main() {\n  gl_FragColor = texture2D(sTexture, vTextureCoord);\n}\n";
    private int bTg;
    private int bTi;
    private int bTj;
    private int bTk;
    private int bTl;
    private int bTm;
    private float[] bTe = new float[16];
    private float[] bTf = new float[16];
    private int bTh = -12345;
    private FloatBuffer bTb = ByteBuffer.allocateDirect(bTa.length * 4).order(ByteOrder.nativeOrder()).asFloatBuffer();

    public f(int i) {
        this.bTm = 0;
        this.bTm = i;
        this.bTb.put(bTa).position(0);
        Matrix.setIdentityM(this.bTf, 0);
    }

    public int aag() {
        return this.bTh;
    }

    public void a(SurfaceTexture surfaceTexture, boolean z) {
        fj("onDrawFrame start");
        surfaceTexture.getTransformMatrix(this.bTf);
        if (z) {
            this.bTf[5] = -this.bTf[5];
            this.bTf[13] = 1.0f - this.bTf[13];
        }
        GLES20.glUseProgram(this.bTg);
        fj("glUseProgram");
        GLES20.glActiveTexture(33984);
        GLES20.glBindTexture(36197, this.bTh);
        this.bTb.position(0);
        GLES20.glVertexAttribPointer(this.bTk, 3, 5126, false, 20, (Buffer) this.bTb);
        fj("glVertexAttribPointer maPosition");
        GLES20.glEnableVertexAttribArray(this.bTk);
        fj("glEnableVertexAttribArray maPositionHandle");
        this.bTb.position(3);
        GLES20.glVertexAttribPointer(this.bTl, 2, 5126, false, 20, (Buffer) this.bTb);
        fj("glVertexAttribPointer maTextureHandle");
        GLES20.glEnableVertexAttribArray(this.bTl);
        fj("glEnableVertexAttribArray maTextureHandle");
        GLES20.glUniformMatrix4fv(this.bTj, 1, false, this.bTf, 0);
        GLES20.glUniformMatrix4fv(this.bTi, 1, false, this.bTe, 0);
        GLES20.glDrawArrays(5, 0, 4);
        fj("glDrawArrays");
        GLES20.glFinish();
    }

    public void aah() {
        this.bTg = V(bTc, bTd);
        if (this.bTg == 0) {
            throw new RuntimeException("failed creating program");
        }
        this.bTk = GLES20.glGetAttribLocation(this.bTg, "aPosition");
        fj("glGetAttribLocation aPosition");
        if (this.bTk == -1) {
            throw new RuntimeException("Could not get attrib location for aPosition");
        }
        this.bTl = GLES20.glGetAttribLocation(this.bTg, "aTextureCoord");
        fj("glGetAttribLocation aTextureCoord");
        if (this.bTl == -1) {
            throw new RuntimeException("Could not get attrib location for aTextureCoord");
        }
        this.bTi = GLES20.glGetUniformLocation(this.bTg, "uMVPMatrix");
        fj("glGetUniformLocation uMVPMatrix");
        if (this.bTi == -1) {
            throw new RuntimeException("Could not get attrib location for uMVPMatrix");
        }
        this.bTj = GLES20.glGetUniformLocation(this.bTg, "uSTMatrix");
        fj("glGetUniformLocation uSTMatrix");
        if (this.bTj == -1) {
            throw new RuntimeException("Could not get attrib location for uSTMatrix");
        }
        int[] iArr = new int[1];
        GLES20.glGenTextures(1, iArr, 0);
        this.bTh = iArr[0];
        GLES20.glBindTexture(36197, this.bTh);
        fj("glBindTexture mTextureID");
        GLES20.glTexParameterf(36197, 10241, 9728.0f);
        GLES20.glTexParameterf(36197, 10240, 9729.0f);
        GLES20.glTexParameteri(36197, 10242, 33071);
        GLES20.glTexParameteri(36197, 10243, 33071);
        fj("glTexParameter");
        Matrix.setIdentityM(this.bTe, 0);
        if (this.bTm != 0) {
            Matrix.rotateM(this.bTe, 0, this.bTm, 0.0f, 0.0f, 1.0f);
        }
    }

    public void fi(String str) {
        GLES20.glDeleteProgram(this.bTg);
        this.bTg = V(bTc, str);
        if (this.bTg == 0) {
            throw new RuntimeException("failed creating program");
        }
    }

    private int t(int i, String str) {
        int glCreateShader = GLES20.glCreateShader(i);
        fj("glCreateShader type=" + i);
        GLES20.glShaderSource(glCreateShader, str);
        GLES20.glCompileShader(glCreateShader);
        int[] iArr = new int[1];
        GLES20.glGetShaderiv(glCreateShader, 35713, iArr, 0);
        if (iArr[0] != 0) {
            return glCreateShader;
        }
        GLES20.glDeleteShader(glCreateShader);
        return 0;
    }

    private int V(String str, String str2) {
        int t;
        int t2 = t(35633, str);
        if (t2 == 0 || (t = t(35632, str2)) == 0) {
            return 0;
        }
        int glCreateProgram = GLES20.glCreateProgram();
        fj("glCreateProgram");
        if (glCreateProgram == 0) {
            return 0;
        }
        GLES20.glAttachShader(glCreateProgram, t2);
        fj("glAttachShader");
        GLES20.glAttachShader(glCreateProgram, t);
        fj("glAttachShader");
        GLES20.glLinkProgram(glCreateProgram);
        int[] iArr = new int[1];
        GLES20.glGetProgramiv(glCreateProgram, 35714, iArr, 0);
        if (iArr[0] == 1) {
            return glCreateProgram;
        }
        GLES20.glDeleteProgram(glCreateProgram);
        return 0;
    }

    public void fj(String str) {
        int glGetError = GLES20.glGetError();
        if (glGetError == 0) {
            return;
        }
        throw new RuntimeException(str + ": glError " + glGetError);
    }
}
