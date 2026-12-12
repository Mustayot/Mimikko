package com.annimon.stream.operator;

import def.io;
import def.kx;

/* compiled from: DoubleGenerate.java */
/* loaded from: classes.dex */
public class f extends kx.a {
    private final io asF;

    @Override // java.util.Iterator
    public boolean hasNext() {
        return true;
    }

    public f(io ioVar) {
        this.asF = ioVar;
    }

    @Override // def.kx.a
    public double nextDouble() {
        return this.asF.getAsDouble();
    }
}
