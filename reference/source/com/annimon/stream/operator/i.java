package com.annimon.stream.operator;

import def.ir;
import def.kx;

/* compiled from: DoubleMap.java */
/* loaded from: classes.dex */
public class i extends kx.a {
    private final kx.a aqn;
    private final ir asI;

    public i(kx.a aVar, ir irVar) {
        this.aqn = aVar;
        this.asI = irVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.aqn.hasNext();
    }

    @Override // def.kx.a
    public double nextDouble() {
        return this.asI.applyAsDouble(this.aqn.nextDouble());
    }
}
