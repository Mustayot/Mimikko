package com.annimon.stream.operator;

import def.iw;
import def.ks;
import def.kv;

/* compiled from: ObjMapIndexed.java */
/* loaded from: classes.dex */
public class cc<T, R> extends kv<R> {
    private final ks<? extends T> atL;
    private final iw<? super T, ? extends R> atS;

    public cc(ks<? extends T> ksVar, iw<? super T, ? extends R> iwVar) {
        this.atL = ksVar;
        this.atS = iwVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.atL.hasNext();
    }

    @Override // def.kv
    public R vx() {
        return this.atS.c(this.atL.getIndex(), this.atL.next());
    }
}
