package com.android.launcher3;

import android.animation.TimeInterpolator;
import android.view.animation.DecelerateInterpolator;

/* compiled from: WorkspaceStateTransitionAnimation.java */
/* loaded from: classes.dex */
class bk implements TimeInterpolator {
    private final z MZ = new z(0.35f);
    private final DecelerateInterpolator Na = new DecelerateInterpolator(3.0f);

    bk() {
    }

    @Override // android.animation.TimeInterpolator
    public float getInterpolation(float f) {
        return this.Na.getInterpolation(this.MZ.getInterpolation(f));
    }
}
