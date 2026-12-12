package com.annimon.stream.operator;

import def.kv;
import java.util.Iterator;

/* compiled from: ObjLimit.java */
/* loaded from: classes.dex */
public class ca<T> extends kv<T> {
    private long index = 0;
    private final Iterator<? extends T> iterator;
    private final long maxSize;

    public ca(Iterator<? extends T> it, long j) {
        this.iterator = it;
        this.maxSize = j;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.index < this.maxSize && this.iterator.hasNext();
    }

    @Override // def.kv
    public T vx() {
        this.index++;
        return this.iterator.next();
    }
}
