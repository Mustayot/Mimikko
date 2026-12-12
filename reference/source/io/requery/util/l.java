package io.requery.util;

import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import javax.annotation.Nonnull;

/* compiled from: ObservableList.java */
/* loaded from: classes.dex */
public class l<E> implements j<E>, List<E> {
    private final List<E> caC;
    private final e<E> dLl;

    public l(List<E> list, e<E> eVar) {
        this.caC = list;
        this.dLl = eVar;
    }

    @Override // io.requery.util.j
    public e<E> aIm() {
        return this.dLl;
    }

    @Override // java.util.List, java.util.Collection
    public int size() {
        return this.caC.size();
    }

    @Override // java.util.List, java.util.Collection
    public boolean isEmpty() {
        return this.caC.isEmpty();
    }

    @Override // java.util.List, java.util.Collection
    public boolean contains(Object obj) {
        return this.caC.contains(obj);
    }

    @Override // java.util.List, java.util.Collection, java.lang.Iterable
    @Nonnull
    public Iterator<E> iterator() {
        return new k(this.caC, this.dLl);
    }

    @Override // java.util.List, java.util.Collection
    @Nonnull
    public Object[] toArray() {
        return this.caC.toArray();
    }

    @Override // java.util.List, java.util.Collection
    @Nonnull
    public <T> T[] toArray(@Nonnull T[] tArr) {
        return (T[]) this.caC.toArray(tArr);
    }

    @Override // java.util.List, java.util.Collection
    public boolean add(E e) {
        boolean add = this.caC.add(e);
        if (add && this.dLl != null) {
            this.dLl.bP(e);
        }
        return add;
    }

    @Override // java.util.List, java.util.Collection
    public boolean remove(Object obj) {
        boolean remove = this.caC.remove(obj);
        if (remove && this.dLl != null) {
            this.dLl.bQ(obj);
        }
        return remove;
    }

    @Override // java.util.List, java.util.Collection
    public boolean containsAll(@Nonnull Collection<?> collection) {
        return this.caC.containsAll(collection);
    }

    @Override // java.util.List, java.util.Collection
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

    @Override // java.util.List
    public boolean addAll(int i, @Nonnull Collection<? extends E> collection) {
        return this.caC.addAll(collection);
    }

    @Override // java.util.List, java.util.Collection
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

    @Override // java.util.List, java.util.Collection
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

    @Override // java.util.List, java.util.Collection
    public void clear() {
        if (this.dLl != null) {
            Iterator<E> it = iterator();
            while (it.hasNext()) {
                this.dLl.bQ(it.next());
            }
        }
        this.caC.clear();
    }

    @Override // java.util.List
    public E get(int i) {
        return this.caC.get(i);
    }

    @Override // java.util.List
    public E set(int i, E e) {
        i.cO(e);
        E e2 = this.caC.set(i, e);
        if (this.dLl != null) {
            if (e2 != null) {
                this.dLl.bQ(e);
            }
            this.dLl.bP(e);
        }
        return e2;
    }

    @Override // java.util.List
    public void add(int i, E e) {
        i.cO(e);
        this.caC.add(i, e);
        if (this.dLl != null) {
            this.dLl.bP(e);
        }
    }

    @Override // java.util.List
    public E remove(int i) {
        E remove = this.caC.remove(i);
        if (remove != null && this.dLl != null) {
            this.dLl.bQ(remove);
        }
        return remove;
    }

    @Override // java.util.List
    public int indexOf(Object obj) {
        return this.caC.indexOf(obj);
    }

    @Override // java.util.List
    public int lastIndexOf(Object obj) {
        return this.caC.lastIndexOf(obj);
    }

    @Override // java.util.List
    @Nonnull
    public ListIterator<E> listIterator() {
        return this.caC.listIterator();
    }

    @Override // java.util.List
    @Nonnull
    public ListIterator<E> listIterator(int i) {
        return this.caC.listIterator(i);
    }

    @Override // java.util.List
    @Nonnull
    public List<E> subList(int i, int i2) {
        return this.caC.subList(i, i2);
    }
}
