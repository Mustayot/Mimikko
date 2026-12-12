package io.requery.util;

import def.btt;
import java.util.Iterator;

/* compiled from: FilteringIterator.java */
/* loaded from: classes2.dex */
public class g<E> implements Iterator<E> {
    private final btt<? super E> dLh;
    private E dLi;
    private boolean hasNext;
    private final Iterator<E> iterator;

    public g(Iterator<E> it, btt<? super E> bttVar) {
        this.iterator = (Iterator) i.cO(it);
        this.dLh = (btt) i.cO(bttVar);
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        if (this.hasNext) {
            return true;
        }
        while (this.iterator.hasNext()) {
            E next = this.iterator.next();
            if (this.dLh.test(next)) {
                this.dLi = next;
                this.hasNext = true;
                return true;
            }
        }
        return false;
    }

    @Override // java.util.Iterator
    public E next() {
        if (this.hasNext) {
            E e = this.dLi;
            this.dLi = null;
            this.hasNext = false;
            return e;
        }
        E next = this.iterator.next();
        return this.dLh.test(next) ? next : next();
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException();
    }
}
