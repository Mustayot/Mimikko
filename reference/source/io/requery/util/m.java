package io.requery.util;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.Set;
import javax.annotation.Nonnull;

/* compiled from: ObservableSet.java */
/* loaded from: classes.dex */
public class m<E> implements j<E>, Set<E> {
    private final Set<E> atJ;
    private final e<E> dLl;

    public m(Set<E> set, e<E> eVar) {
        this.atJ = (Set) i.cO(set);
        this.dLl = eVar;
    }

    @Override // io.requery.util.j
    public e<E> aIm() {
        return this.dLl;
    }

    @Override // java.util.Set, java.util.Collection
    public int size() {
        return this.atJ.size();
    }

    @Override // java.util.Set, java.util.Collection
    public boolean isEmpty() {
        return this.atJ.isEmpty();
    }

    @Override // java.util.Set, java.util.Collection
    public boolean contains(Object obj) {
        return this.atJ.contains(obj);
    }

    @Override // java.util.Set, java.util.Collection, java.lang.Iterable
    @Nonnull
    public Iterator<E> iterator() {
        return new k(this.atJ, this.dLl);
    }

    @Override // java.util.Set, java.util.Collection
    @Nonnull
    public Object[] toArray() {
        return this.atJ.toArray();
    }

    @Override // java.util.Set, java.util.Collection
    @Nonnull
    public <T> T[] toArray(@Nonnull T[] tArr) {
        return (T[]) this.atJ.toArray(tArr);
    }

    @Override // java.util.Set, java.util.Collection
    public boolean add(E e) {
        boolean add = this.atJ.add(e);
        if (add && this.dLl != null) {
            this.dLl.bP(e);
        }
        return add;
    }

    @Override // java.util.Set, java.util.Collection
    public boolean remove(Object obj) {
        boolean remove = this.atJ.remove(obj);
        if (remove && this.dLl != null) {
            this.dLl.bQ(obj);
        }
        return remove;
    }

    @Override // java.util.Set, java.util.Collection
    public boolean containsAll(@Nonnull Collection<?> collection) {
        return this.atJ.containsAll(collection);
    }

    @Override // java.util.Set, java.util.Collection
    public boolean addAll(@Nonnull Collection<? extends E> collection) {
        Iterator<? extends E> it = collection.iterator();
        boolean z = false;
        while (it.hasNext()) {
            boolean add = add(it.next());
            if (!z && add) {
                z = true;
            }
        }
        return z;
    }

    @Override // java.util.Set, java.util.Collection
    public boolean retainAll(@Nonnull Collection<?> collection) {
        ArrayList arrayList = new ArrayList();
        Iterator<E> it = iterator();
        while (it.hasNext()) {
            E next = it.next();
            if (!collection.contains(next)) {
                arrayList.add(next);
            }
        }
        return removeAll(arrayList);
    }

    @Override // java.util.Set, java.util.Collection
    public boolean removeAll(@Nonnull Collection<?> collection) {
        Iterator<?> it = collection.iterator();
        boolean z = false;
        while (it.hasNext()) {
            boolean remove = remove(it.next());
            if (!z && remove) {
                z = true;
            }
        }
        return z;
    }

    @Override // java.util.Set, java.util.Collection
    public void clear() {
        if (this.dLl != null) {
            Iterator<E> it = iterator();
            while (it.hasNext()) {
                this.dLl.bQ(it.next());
            }
        }
        this.atJ.clear();
    }
}
