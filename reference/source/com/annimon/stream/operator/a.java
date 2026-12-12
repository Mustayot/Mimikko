package com.annimon.stream.operator;

import def.kx;

/* compiled from: DoubleArray.java */
/* loaded from: classes.dex */
public class a extends kx.a {
    private final double[] asw;
    private int index = 0;

    public a(double[] dArr) {
        this.asw = dArr;
    }

    @Override // def.kx.a
    public double nextDouble() {
        double[] dArr = this.asw;
        int i = this.index;
        this.index = i + 1;
        return dArr[i];
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.index < this.asw.length;
    }
}
