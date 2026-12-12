package com.annimon.stream.operator;

import def.iz;
import def.kx;

/* compiled from: IntPeek.java */
/* loaded from: classes.dex */
public class ah extends kx.b {
    private final kx.b aqt;
    private final iz atg;

    public ah(kx.b bVar, iz izVar) {
        this.aqt = bVar;
        this.atg = izVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.aqt.hasNext();
    }

    @Override // def.kx.b
    public int nextInt() {
        int nextInt = this.aqt.nextInt();
        this.atg.accept(nextInt);
        return nextInt;
    }
}
