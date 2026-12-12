package com.annimon.stream.operator;

import def.ji;
import def.kv;
import def.kx;

/* compiled from: LongMapToObj.java */
/* loaded from: classes.dex */
public class bb<R> extends kv<R> {
    private final kx.c aqx;
    private final ji<? extends R> atp;

    public bb(kx.c cVar, ji<? extends R> jiVar) {
        this.aqx = cVar;
        this.atp = jiVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.aqx.hasNext();
    }

    @Override // def.kv
    public R vx() {
        return this.atp.apply(this.aqx.nextLong());
    }
}
