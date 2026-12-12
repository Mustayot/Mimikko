package com.annimon.stream.operator;

import def.jr;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* compiled from: ObjFilter.java */
/* loaded from: classes.dex */
public class bs<T> implements Iterator<T> {
    private boolean asB;
    private final jr<? super T> atK;
    private boolean hasNext;
    private final Iterator<? extends T> iterator;
    private T next;

    public bs(Iterator<? extends T> it, jr<? super T> jrVar) {
        this.iterator = it;
        this.atK = jrVar;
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
        while (this.iterator.hasNext()) {
            this.next = this.iterator.next();
            if (this.atK.test(this.next)) {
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
