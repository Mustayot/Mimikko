package io.requery.query;

import def.btr;
import def.btt;
import def.btu;
import java.util.Collection;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.Spliterators;
import java.util.stream.Stream;
import java.util.stream.StreamSupport;

/* compiled from: ModifiableResult.java */
/* loaded from: classes2.dex */
public class aa<E> implements ab<E>, io.requery.util.j<E> {
    private final aj<E> dDf;
    private final io.requery.proxy.c<?, E> dGa;

    public aa(aj<E> ajVar, io.requery.proxy.c<?, E> cVar) {
        this.dDf = ajVar;
        this.dGa = cVar;
    }

    @Override // io.requery.util.j
    public io.requery.util.e<E> aIm() {
        return this.dGa;
    }

    @Override // io.requery.query.ab
    public void add(E e) {
        this.dGa.bP(e);
    }

    @Override // io.requery.query.ab
    public void remove(E e) {
        this.dGa.bQ(e);
    }

    @Override // java.lang.Iterable
    /* renamed from: aHJ */
    public io.requery.util.d<E> iterator() {
        final Iterator emptyIterator = this.dDf == null ? Collections.emptyIterator() : this.dDf.iterator();
        final io.requery.util.g gVar = new io.requery.util.g(new io.requery.util.f(emptyIterator, this.dGa.aHp().iterator()), new btt<E>() { // from class: io.requery.query.aa.1
            @Override // def.btt
            public boolean test(E e) {
                return !aa.this.dGa.aHq().contains(e);
            }
        });
        return new io.requery.util.d<E>() { // from class: io.requery.query.aa.2
            @Override // io.requery.util.d, java.lang.AutoCloseable
            public void close() {
                if (emptyIterator instanceof io.requery.util.d) {
                    ((io.requery.util.d) emptyIterator).close();
                }
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                return gVar.hasNext();
            }

            @Override // java.util.Iterator
            public E next() {
                return (E) gVar.next();
            }

            @Override // java.util.Iterator
            public void remove() {
                throw new UnsupportedOperationException();
            }
        };
    }

    @Override // io.requery.query.aj
    public io.requery.util.d<E> cl(int i, int i2) {
        return iterator();
    }

    @Override // io.requery.query.aj, java.lang.AutoCloseable
    public void close() {
        if (this.dDf != null) {
            this.dDf.close();
        }
    }

    @Override // io.requery.query.aj
    public List<E> ve() {
        return this.dDf == null ? Collections.emptyList() : this.dDf.ve();
    }

    @Override // io.requery.query.aj
    public <C extends Collection<E>> C f(C c) {
        return this.dDf != null ? (C) this.dDf.f(c) : c;
    }

    @Override // io.requery.query.aj
    public E first() throws NoSuchElementException {
        if (this.dDf == null) {
            throw new NoSuchElementException();
        }
        return this.dDf.first();
    }

    @Override // io.requery.query.aj
    public E bR(E e) {
        return this.dDf == null ? e : this.dDf.bR(e);
    }

    @Override // io.requery.query.aj
    public E aHI() {
        return bR(null);
    }

    @Override // io.requery.query.aj
    public E g(btu<E> btuVar) {
        if (this.dDf != null) {
            return this.dDf.g(btuVar);
        }
        return btuVar.get();
    }

    @Override // io.requery.query.aj
    public void a(btr<? super E> btrVar) {
        if (this.dDf != null) {
            this.dDf.a(btrVar);
        }
    }

    @Override // io.requery.query.aj
    public Stream<E> stream() {
        return this.dDf == null ? StreamSupport.stream(Spliterators.emptySpliterator(), false) : this.dDf.stream();
    }

    @Override // io.requery.query.aj
    public <K> Map<K, E> a(l<K> lVar) {
        return this.dDf == null ? Collections.emptyMap() : this.dDf.a(lVar);
    }

    @Override // io.requery.query.aj
    public <K> Map<K, E> a(l<K> lVar, Map<K, E> map) {
        return this.dDf != null ? this.dDf.a(lVar, map) : map;
    }
}
