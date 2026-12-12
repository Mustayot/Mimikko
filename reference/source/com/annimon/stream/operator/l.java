package com.annimon.stream.operator;

import def.im;
import def.kv;
import def.kx;

/* compiled from: DoubleMapToObj.java */
/* loaded from: classes.dex */
public class l<R> extends kv<R> {
    private final kx.a aqn;
    private final im<? extends R> asC;

    public l(kx.a aVar, im<? extends R> imVar) {
        this.aqn = aVar;
        this.asC = imVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.aqn.hasNext();
    }

    @Override // def.kv
    public R vx() {
        return this.asC.apply(this.aqn.nextDouble());
    }
}
