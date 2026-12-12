package com.annimon.stream.operator;

import def.kx;

/* compiled from: IntArray.java */
/* loaded from: classes.dex */
public class u extends kx.b {
    private int index = 0;
    private final int[] values;

    public u(int[] iArr) {
        this.values = iArr;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.index < this.values.length;
    }

    @Override // def.kx.b
    public int nextInt() {
        int[] iArr = this.values;
        int i = this.index;
        this.index = i + 1;
        return iArr[i];
    }
}
