package com.annimon.stream.operator;

import def.ix;
import def.ks;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* compiled from: ObjFilterIndexed.java */
/* loaded from: classes.dex */
public class bt<T> implements Iterator<T> {
    private boolean asB;
    private final ks<? extends T> atL;
    private final ix<? super T> atM;
    private boolean hasNext;
    private T next;

    public bt(ks<? extends T> ksVar, ix<? super T> ixVar) {
        this.atL = ksVar;
        this.atM = ixVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        if (!this.asB) {
            vw();
            this.asB = true;
        }
        return this.hasNext;
    }

    @Override // java.util.Iterator
    public T next() {
        if (!this.asB) {
            this.hasNext = hasNext();
        }
        if (!this.hasNext) {
            throw new NoSuchElementException();
        }
        this.asB = false;
        return this.next;
    }

    private void vw() {
        while (this.atL.hasNext()) {
            int index = this.atL.getIndex();
            this.next = this.atL.next();
            if (this.atM.e(index, this.next)) {
                this.hasNext = true;
                return;
            }
        }
        this.hasNext = false;
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException("remove not supported");
    }
}
