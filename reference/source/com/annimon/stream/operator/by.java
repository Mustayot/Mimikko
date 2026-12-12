package com.annimon.stream.operator;

import def.js;
import def.kv;

/* compiled from: ObjGenerate.java */
/* loaded from: classes.dex */
public class by<T> extends kv<T> {
    private final js<T> apW;

    @Override // java.util.Iterator
    public boolean hasNext() {
        return true;
    }

    public by(js<T> jsVar) {
        this.apW = jsVar;
    }

    @Override // def.kv
    public T vx() {
        return this.apW.get();
    }
}
