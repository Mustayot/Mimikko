package com.annimon.stream.operator;

import def.ja;
import def.kv;
import def.kx;

/* compiled from: IntMapToObj.java */
/* loaded from: classes.dex */
public class ag<R> extends kv<R> {
    private final kx.b aqt;
    private final ja<? extends R> asY;

    public ag(kx.b bVar, ja<? extends R> jaVar) {
        this.aqt = bVar;
        this.asY = jaVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.aqt.hasNext();
    }

    @Override // def.kv
    public R vx() {
        return this.asY.apply(this.aqt.nextInt());
    }
}
