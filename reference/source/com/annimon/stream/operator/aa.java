package com.annimon.stream.operator;

import def.jc;
import def.kx;

/* compiled from: IntGenerate.java */
/* loaded from: classes.dex */
public class aa extends kx.b {
    private final jc atb;

    @Override // java.util.Iterator
    public boolean hasNext() {
        return true;
    }

    public aa(jc jcVar) {
        this.atb = jcVar;
    }

    @Override // def.kx.b
    public int nextInt() {
        return this.atb.getAsInt();
    }
}
