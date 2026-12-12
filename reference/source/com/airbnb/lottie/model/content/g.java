package com.airbnb.lottie.model.content;

import android.support.annotation.Nullable;
import def.aa;
import def.bj;
import def.bt;
import def.m;

/* compiled from: Repeater.java */
/* loaded from: classes.dex */
public class g implements b {
    private final bj ju;
    private final bj jv;
    private final bt jw;
    private final String name;

    public g(String str, bj bjVar, bj bjVar2, bt btVar) {
        this.name = str;
        this.ju = bjVar;
        this.jv = bjVar2;
        this.jw = btVar;
    }

    public String getName() {
        return this.name;
    }

    public bj dk() {
        return this.ju;
    }

    public bj dl() {
        return this.jv;
    }

    public bt dm() {
        return this.jw;
    }

    @Override // com.airbnb.lottie.model.content.b
    @Nullable
    public m a(com.airbnb.lottie.h hVar, com.airbnb.lottie.model.layer.a aVar) {
        return new aa(hVar, aVar, this);
    }
}
