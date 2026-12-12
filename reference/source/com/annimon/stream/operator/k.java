package com.annimon.stream.operator;

import def.iq;
import def.kx;

/* compiled from: DoubleMapToLong.java */
/* loaded from: classes.dex */
public class k extends kx.c {
    private final kx.a aqn;
    private final iq asK;

    public k(kx.a aVar, iq iqVar) {
        this.aqn = aVar;
        this.asK = iqVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.aqn.hasNext();
    }

    @Override // def.kx.c
    public long nextLong() {
        return this.asK.applyAsLong(this.aqn.nextDouble());
    }
}
