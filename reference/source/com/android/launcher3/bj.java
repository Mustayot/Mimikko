package com.android.launcher3;

import android.animation.TimeInterpolator;

/* compiled from: WorkspaceStateTransitionAnimation.java */
/* loaded from: classes.dex */
class bj implements TimeInterpolator {
    private float MY;

    public bj(float f) {
        this.MY = f;
    }

    @Override // android.animation.TimeInterpolator
    public float getInterpolation(float f) {
        return (1.0f - (this.MY / (this.MY + f))) / (1.0f - (this.MY / (this.MY + 1.0f)));
    }
}
