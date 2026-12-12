package com.mimikko.mimikkoui.photo_process.durban.model;

import android.graphics.RectF;

/* compiled from: ImageState.java */
/* loaded from: classes2.dex */
public class c {
    private float LK;
    private RectF cIY;
    private RectF cIZ;
    private float cJa;

    public c(RectF rectF, RectF rectF2, float f, float f2) {
        this.cIY = rectF;
        this.cIZ = rectF2;
        this.LK = f;
        this.cJa = f2;
    }

    public RectF arS() {
        return this.cIY;
    }

    public RectF arT() {
        return this.cIZ;
    }

    public float getCurrentScale() {
        return this.LK;
    }

    public float getCurrentAngle() {
        return this.cJa;
    }
}
