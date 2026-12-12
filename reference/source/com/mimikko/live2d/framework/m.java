package com.mimikko.live2d.framework;

import def.bvl;

/* compiled from: L2DTargetPoint.java */
/* loaded from: classes.dex */
public class m {
    public static final int bOn = 30;
    private float bOo = 0.0f;
    private float bOp = 0.0f;
    private float bOq = 0.0f;
    private float bOr = 0.0f;
    private float bOs = 0.0f;
    private float bOt = 0.0f;
    private long bOu = 0;

    public void set(float f, float f2) {
        this.bOo = f;
        this.bOp = f2;
    }

    public float getX() {
        return this.bOq;
    }

    public float getY() {
        return this.bOr;
    }

    public void update() {
        if (this.bOu == 0) {
            this.bOu = bvl.aMp();
            return;
        }
        this.bOu = bvl.aMp();
        float f = ((((r0 - this.bOu) * 30.0f) / 1000.0f) * 0.17777778f) / 4.5f;
        float f2 = this.bOo - this.bOq;
        float f3 = this.bOp - this.bOr;
        if (f2 == 0.0f && f3 == 0.0f) {
            return;
        }
        float sqrt = (float) Math.sqrt((f2 * f2) + (f3 * f3));
        float f4 = ((f2 * 0.17777778f) / sqrt) - this.bOs;
        float f5 = ((f3 * 0.17777778f) / sqrt) - this.bOt;
        float sqrt2 = (float) Math.sqrt((f4 * f4) + (f5 * f5));
        if (sqrt2 < (-f) || sqrt2 > f) {
            float f6 = f / sqrt2;
            f4 *= f6;
            f5 *= f6;
        }
        this.bOs += f4;
        this.bOt += f5;
        float sqrt3 = (((float) Math.sqrt(((f * f) + ((16.0f * f) * sqrt)) - ((8.0f * f) * sqrt))) - f) * 0.5f;
        float sqrt4 = (float) Math.sqrt((this.bOs * this.bOs) + (this.bOt * this.bOt));
        if (sqrt4 > sqrt3) {
            float f7 = sqrt3 / sqrt4;
            this.bOs *= f7;
            this.bOt *= f7;
        }
        this.bOq += this.bOs;
        this.bOr += this.bOt;
    }
}
