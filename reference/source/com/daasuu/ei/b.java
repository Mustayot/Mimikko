package com.daasuu.ei;

import android.animation.TimeInterpolator;
import android.support.annotation.NonNull;

/* compiled from: EasingInterpolator.java */
/* loaded from: classes.dex */
public class b implements TimeInterpolator {
    private final Ease aOQ;

    public b(@NonNull Ease ease) {
        this.aOQ = ease;
    }

    @Override // android.animation.TimeInterpolator
    public float getInterpolation(float f) {
        return c.a(this.aOQ, f);
    }

    public Ease FN() {
        return this.aOQ;
    }
}
