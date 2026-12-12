package com.android.launcher3.util;

import android.util.LongSparseArray;
import java.util.Iterator;

/* compiled from: LongArrayMap.java */
/* loaded from: classes.dex */
public class n<E> extends LongSparseArray<E> implements Iterable<E> {
    public boolean containsKey(long j) {
        return indexOfKey(j) >= 0;
    }

    public boolean isEmpty() {
        return size() <= 0;
    }

    @Override // android.util.LongSparseArray
    /* renamed from: sV, reason: merged with bridge method [inline-methods] */
    public n<E> clone() {
        return (n) super.clone();
    }

    @Override // java.lang.Iterable
    public Iterator<E> iterator() {
        return new a();
    }

    /* compiled from: LongArrayMap.java */
    class a implements Iterator<E> {
        private int amG = 0;

        a() {
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.amG < n.this.size();
        }

        @Override // java.util.Iterator
        public E next() {
            n nVar = n.this;
            int i = this.amG;
            this.amG = i + 1;
            return nVar.valueAt(i);
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }
    }
}
