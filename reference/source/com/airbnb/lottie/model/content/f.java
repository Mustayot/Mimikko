package com.airbnb.lottie.model.content;

import android.graphics.PointF;
import def.bj;
import def.bn;
import def.bu;
import def.m;
import def.z;

/* compiled from: RectangleShape.java */
/* loaded from: classes.dex */
public class f implements b {
    private final bu<PointF, PointF> iK;
    private final bn iQ;
    private final bj jt;
    private final String name;

    public f(String str, bu<PointF, PointF> buVar, bn bnVar, bj bjVar) {
        this.name = str;
        this.iK = buVar;
        this.iQ = bnVar;
        this.jt = bjVar;
    }

    public String getName() {
        return this.name;
    }

    public bj dj() {
        return this.jt;
    }

    public bn cL() {
        return this.iQ;
    }

    public bu<PointF, PointF> cE() {
        return this.iK;
    }

    @Override // com.airbnb.lottie.model.content.b
    public m a(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar) {
        return new z(hVar, aVar, this);
    }

    public String toString() {
        return "RectangleShape{position=" + this.iK + ", size=" + this.iQ + '}';
    }
}
