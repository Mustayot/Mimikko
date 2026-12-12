package com.android.launcher3;

import android.animation.TimeInterpolator;

/* compiled from: WorkspaceStateTransitionAnimation.java */
/* loaded from: classes.dex */
class z implements TimeInterpolator {
    private bj zd;

    public z(float f) {
        this.zd = new bj(f);
    }

    @Override // android.animation.TimeInterpolator
    public float getInterpolation(float f) {
        return 1.0f - this.zd.getInterpolation(1.0f - f);
    }
}
