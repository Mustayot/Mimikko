package com.annimon.stream.operator;

import def.jd;
import def.kx;

/* compiled from: IntMapToDouble.java */
/* loaded from: classes.dex */
public class ae extends kx.a {
    private final kx.b aqt;
    private final jd ate;

    public ae(kx.b bVar, jd jdVar) {
        this.aqt = bVar;
        this.ate = jdVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.aqt.hasNext();
    }

    @Override // def.kx.a
    public double nextDouble() {
        return this.ate.applyAsDouble(this.aqt.nextInt());
    }
}
