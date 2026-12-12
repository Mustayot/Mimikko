package com.annimon.stream.operator;

import def.kx;

/* compiled from: DoubleSample.java */
/* loaded from: classes.dex */
public class n extends kx.a {
    private final kx.a aqn;
    private final int asM;

    public n(kx.a aVar, int i) {
        this.aqn = aVar;
        this.asM = i;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.aqn.hasNext();
    }

    @Override // def.kx.a
    public double nextDouble() {
        double nextDouble = this.aqn.nextDouble();
        for (int i = 1; i < this.asM && this.aqn.hasNext(); i++) {
            this.aqn.nextDouble();
        }
        return nextDouble;
    }
}
