package com.mimikko.mimikkoui.launcher3.customization.shadowlayer;

import com.tencent.bugly.beta.tinker.TinkerReport;

/* compiled from: ShadowLayerPresenter.java */
/* loaded from: classes2.dex */
public class c {
    private static final String TAG = "ShadowLayerPresenter";
    private a crS;
    private final int crT = 1000;
    private final int crU = TinkerReport.KEY_APPLIED_VERSION_CHECK;

    public c(a aVar) {
        this.crS = aVar;
    }

    public void setAlpha(float f) {
        this.crS.getAnimationDrawable().setAlpha((int) (f * 180.0f));
    }
}
