package com.annimon.stream.operator;

import def.km;
import def.kv;

/* compiled from: ObjIterate.java */
/* loaded from: classes.dex */
public class bz<T> extends kv<T> {
    private final km<T> atQ;
    private T atR;

    @Override // java.util.Iterator
    public boolean hasNext() {
        return true;
    }

    public bz(T t, km<T> kmVar) {
        this.atQ = kmVar;
        this.atR = t;
    }

    @Override // def.kv
    public T vx() {
        T t = this.atR;
        this.atR = this.atQ.apply(this.atR);
        return t;
    }
}
