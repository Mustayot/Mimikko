package com.annimon.stream.operator;

import def.kx;

/* compiled from: IntLimit.java */
/* loaded from: classes.dex */
public class ac extends kx.b {
    private final kx.b aqt;
    private long index = 0;
    private final long maxSize;

    public ac(kx.b bVar, long j) {
        this.aqt = bVar;
        this.maxSize = j;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.index < this.maxSize && this.aqt.hasNext();
    }

    @Override // def.kx.b
    public int nextInt() {
        this.index++;
        return this.aqt.nextInt();
    }
}
