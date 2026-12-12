package com.annimon.stream.operator;

import def.kx;

/* compiled from: DoubleLimit.java */
/* loaded from: classes.dex */
public class h extends kx.a {
    private final kx.a aqn;
    private long index = 0;
    private final long maxSize;

    public h(kx.a aVar, long j) {
        this.aqn = aVar;
        this.maxSize = j;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.index < this.maxSize && this.aqn.hasNext();
    }

    @Override // def.kx.a
    public double nextDouble() {
        this.index++;
        return this.aqn.nextDouble();
    }
}
