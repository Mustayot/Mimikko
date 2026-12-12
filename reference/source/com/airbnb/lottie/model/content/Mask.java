package com.airbnb.lottie.model.content;

import def.bl;
import def.bp;

/* loaded from: classes.dex */
public class Mask {
    private final bl iN;
    private final MaskMode ji;
    private final bp jj;

    public enum MaskMode {
        MaskModeAdd,
        MaskModeSubtract,
        MaskModeIntersect
    }

    public Mask(MaskMode maskMode, bp bpVar, bl blVar) {
        this.ji = maskMode;
        this.jj = bpVar;
        this.iN = blVar;
    }

    public MaskMode da() {
        return this.ji;
    }

    public bp db() {
        return this.jj;
    }

    public bl cH() {
        return this.iN;
    }
}
