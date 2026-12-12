package io.requery.query;

import def.btr;
import def.btu;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import java.util.stream.Stream;

/* compiled from: ResultDelegate.java */
/* loaded from: classes.dex */
public class ak<E> implements aj<E> {
    protected final aj<E> dGi;

    public ak(aj<E> ajVar) {
        this.dGi = ajVar;
    }

    @Override // java.lang.Iterable
    /* renamed from: aHJ, reason: merged with bridge method [inline-methods] */
    public io.requery.util.d<E> iterator() {
        return this.dGi.iterator();
    }

    @Override // io.requery.query.aj
    public io.requery.util.d<E> cl(int i, int i2) {
        return this.dGi.cl(i, i2);
    }

    @Override // io.requery.query.aj, java.lang.AutoCloseable
    public void close() {
        this.dGi.close();
    }

    @Override // io.requery.query.aj
    public Stream<E> stream() {
        return this.dGi.stream();
    }

    @Override // io.requery.query.aj
    public <C extends Collection<E>> C f(C c) {
        return (C) this.dGi.f(c);
    }

    @Override // io.requery.query.aj
    public E first() throws NoSuchElementException {
        return this.dGi.first();
    }

    @Override // io.requery.query.aj
    public E bR(E e) {
        return this.dGi.bR(e);
    }

    @Override // io.requery.query.aj
    public E g(btu<E> btuVar) {
        return this.dGi.g(btuVar);
    }

    @Override // io.requery.query.aj
    public E aHI() {
        return this.dGi.aHI();
    }

    @Override // io.requery.query.aj
    public void a(btr<? super E> btrVar) {
        this.dGi.a(btrVar);
    }

    @Override // io.requery.query.aj
    public List<E> ve() {
        return this.dGi.ve();
    }

    @Override // io.requery.query.aj
    public <K> Map<K, E> a(l<K> lVar) {
        return this.dGi.a(lVar);
    }

    @Override // io.requery.query.aj
    public <K> Map<K, E> a(l<K> lVar, Map<K, E> map) {
        return this.dGi.a(lVar, map);
    }
}
