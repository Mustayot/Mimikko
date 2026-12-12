package io.requery.sql;

import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;

/* compiled from: CollectionResult.java */
/* loaded from: classes2.dex */
public class i<E> extends io.requery.query.d<E> {
    private Collection<E> dHJ;

    i() {
        this((Collection) Collections.emptySet());
    }

    i(E e) {
        this((Collection) Collections.singleton(e));
    }

    i(Collection<E> collection) {
        super(1);
        this.dHJ = collection;
    }

    @Override // io.requery.query.d, io.requery.query.aj
    public io.requery.util.d<E> cl(int i, int i2) {
        final Iterator<E> it = this.dHJ.iterator();
        return new io.requery.util.d<E>() { // from class: io.requery.sql.i.1
            @Override // io.requery.util.d, java.lang.AutoCloseable
            public void close() {
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                return it.hasNext();
            }

            @Override // java.util.Iterator
            public E next() {
                return (E) it.next();
            }
        };
    }
}
