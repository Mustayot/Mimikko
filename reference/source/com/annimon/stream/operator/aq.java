package com.annimon.stream.operator;

import def.kx;

/* compiled from: LongArray.java */
/* loaded from: classes.dex */
public class aq extends kx.c {
    private final long[] atl;
    private int index = 0;

    public aq(long[] jArr) {
        this.atl = jArr;
    }

    @Override // def.kx.c
    public long nextLong() {
        long[] jArr = this.atl;
        int i = this.index;
        this.index = i + 1;
        return jArr[i];
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.index < this.atl.length;
    }
}
