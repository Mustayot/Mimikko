package com.mimikko.live2d.framework;

/* compiled from: L2DViewMatrix.java */
/* loaded from: classes.dex */
public class n extends f {
    private float bOA;
    private float bOB;
    private float bOC;
    private float bOD;
    private float bOE;
    private float bOv = 1.0f;
    private float bOw = 1.0f;
    private float bOx;
    private float bOy;
    private float bOz;

    public float getMaxScale() {
        return this.bOv;
    }

    public float getMinScale() {
        return this.bOw;
    }

    public void aR(float f) {
        this.bOv = f;
    }

    public void setMinScale(float f) {
        this.bOw = f;
    }

    public boolean Yi() {
        return getScaleX() == this.bOv;
    }

    public boolean Yj() {
        return getScaleX() == this.bOw;
    }

    public void x(float f, float f2) {
        if ((this.tr[0] * this.bOB) + this.tr[12] + f > this.bOx) {
            f = (this.bOx - (this.tr[0] * this.bOB)) - this.tr[12];
        }
        if ((this.tr[0] * this.bOC) + this.tr[12] + f < this.bOy) {
            f = (this.bOy - (this.tr[0] * this.bOC)) - this.tr[12];
        }
        if ((this.tr[5] * this.bOD) + this.tr[13] + f2 < this.bOz) {
            f2 = (this.bOz - (this.tr[5] * this.bOD)) - this.tr[13];
        }
        if ((this.tr[5] * this.bOE) + this.tr[13] + f2 > this.bOA) {
            f2 = (this.bOA - (this.tr[5] * this.bOE)) - this.tr[13];
        }
        a(new float[]{1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, f, f2, 0.0f, 1.0f}, this.tr, this.tr);
    }

    public void j(float f, float f2, float f3) {
        float f4;
        float f5 = this.tr[0] * f3;
        if (f5 < this.bOw) {
            if (this.tr[0] > 0.0f) {
                f4 = this.bOw / this.tr[0];
            }
            f4 = f3;
        } else {
            if (f5 > this.bOv && this.tr[0] > 0.0f) {
                f4 = this.bOv / this.tr[0];
            }
            f4 = f3;
        }
        a(new float[]{1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, -f, -f2, 0.0f, 1.0f}, this.tr, this.tr);
        a(new float[]{f4, 0.0f, 0.0f, 0.0f, 0.0f, f4, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f}, this.tr, this.tr);
        a(new float[]{1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, 0.0f, 0.0f, 0.0f, 1.0f, 0.0f, f, f2, 0.0f, 1.0f}, this.tr, this.tr);
    }

    public void e(float f, float f2, float f3, float f4) {
        this.bOx = f;
        this.bOy = f2;
        this.bOz = f4;
        this.bOA = f3;
    }

    public void f(float f, float f2, float f3, float f4) {
        this.bOB = f;
        this.bOC = f2;
        this.bOD = f4;
        this.bOE = f3;
    }

    public float Yk() {
        return this.bOx;
    }

    public float Yl() {
        return this.bOy;
    }

    public float Ym() {
        return this.bOA;
    }

    public float Yn() {
        return this.bOz;
    }

    public float Yo() {
        return this.bOB;
    }

    public float Yp() {
        return this.bOC;
    }

    public float Yq() {
        return this.bOE;
    }

    public float Yr() {
        return this.bOD;
    }
}
