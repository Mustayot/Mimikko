package com.android.launcher3.folder;

import android.graphics.drawable.Drawable;

/* compiled from: PreviewItemDrawingParams.java */
/* loaded from: classes.dex */
class g {
    float abl;
    float abm;
    float abn;
    d abo;
    public boolean abp;
    Drawable abq;
    float scale;

    g(float f, float f2, float f3, float f4) {
        this.abl = f;
        this.abm = f2;
        this.scale = f3;
        this.abn = f4;
    }

    public void d(float f, float f2, float f3) {
        if (this.abo != null) {
            if (this.abo.aag == f || this.abo.aah == f2 || this.abo.ud == f3) {
                return;
            } else {
                this.abo.cancel();
            }
        }
        this.abl = f;
        this.abm = f2;
        this.scale = f3;
    }
}
