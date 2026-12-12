package com.airbnb.lottie.model.content;

import android.graphics.PointF;
import def.bn;
import def.bu;
import def.m;
import def.p;

/* compiled from: CircleShape.java */
/* loaded from: classes.dex */
public class a implements b {
    private final bu<PointF, PointF> iK;
    private final bn iQ;
    private final boolean iR;
    private final String name;

    public a(String str, bu<PointF, PointF> buVar, bn bnVar, boolean z) {
        this.name = str;
        this.iK = buVar;
        this.iQ = bnVar;
        this.iR = z;
    }

    @Override // com.airbnb.lottie.model.content.b
    public m a(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar) {
        return new p(hVar, aVar, this);
    }

    public String getName() {
        return this.name;
    }

    public bu<PointF, PointF> cE() {
        return this.iK;
    }

    public bn cL() {
        return this.iQ;
    }

    public boolean cM() {
        return this.iR;
    }
}
