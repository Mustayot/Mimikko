package com.annimon.stream.operator;

import def.jf;
import def.kx;

/* compiled from: IntIterate.java */
/* loaded from: classes.dex */
public class ab extends kx.b {
    private int asU;
    private final jf atc;

    @Override // java.util.Iterator
    public boolean hasNext() {
        return true;
    }

    public ab(int i, jf jfVar) {
        this.atc = jfVar;
        this.asU = i;
    }

    @Override // def.kx.b
    public int nextInt() {
        int i = this.asU;
        this.asU = this.atc.applyAsInt(this.asU);
        return i;
    }
}
