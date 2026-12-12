package com.annimon.stream.operator;

import def.kx;

/* compiled from: LongSkip.java */
/* loaded from: classes.dex */
public class bh extends kx.c {
    private final kx.c aqx;
    private long asP = 0;
    private final long n;

    public bh(kx.c cVar, long j) {
        this.aqx = cVar;
        this.n = j;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        while (this.aqx.hasNext() && this.asP != this.n) {
            this.aqx.nextLong();
            this.asP++;
        }
        return this.aqx.hasNext();
    }

    @Override // def.kx.c
    public long nextLong() {
        return this.aqx.nextLong();
    }
}
