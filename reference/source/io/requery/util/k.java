package io.requery.util;

import java.util.Collection;
import java.util.Iterator;
import javax.annotation.Nonnull;
import javax.annotation.Nullable;

/* compiled from: ObservableCollectionIterator.java */
/* loaded from: classes.dex */
class k<T> implements Iterator<T> {
    private final e<T> dLl;
    private T dLm;
    private final Iterator<T> iterator;

    public k(@Nonnull Collection<T> collection, @Nullable e<T> eVar) {
        this.iterator = collection.iterator();
        this.dLl = eVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return this.iterator.hasNext();
    }

    @Override // java.util.Iterator
    public T next() {
        this.dLm = this.iterator.next();
        return this.dLm;
    }

    @Override // java.util.Iterator
    public void remove() {
        this.iterator.remove();
        if (this.dLl == null || this.dLm == null) {
            return;
        }
        this.dLl.bQ(this.dLm);
    }
}
