package com.annimon.stream.operator;

import def.il;
import def.kx;

/* compiled from: DoublePeek.java */
/* loaded from: classes.dex */
public class m extends kx.a {
    private final kx.a aqn;
    private final il asL;

    public m(kx.a aVar, il ilVar) {
        this.aqn = aVar;
        this.asL = ilVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.aqn.hasNext();
    }

    @Override // def.kx.a
    public double nextDouble() {
        double nextDouble = this.aqn.nextDouble();
        this.asL.accept(nextDouble);
        return nextDouble;
    }
}
