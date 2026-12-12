package io.requery.proxy;

import java.util.ArrayList;
import java.util.Collection;

/* compiled from: CollectionChanges.java */
/* loaded from: classes2.dex */
public class c<T, E> implements io.requery.util.e<E> {
    private final io.requery.meta.a<T, ?> dFu;
    private final Collection<E> dFv = new ArrayList();
    private final Collection<E> dFw = new ArrayList();
    private final i<T> proxy;

    c(i<T> iVar, io.requery.meta.a<T, ?> aVar) {
        this.proxy = iVar;
        this.dFu = aVar;
    }

    public Collection<E> aHp() {
        return this.dFv;
    }

    public Collection<E> aHq() {
        return this.dFw;
    }

    @Override // io.requery.util.e
    public void bP(E e) {
        io.requery.util.i.cO(e);
        if (this.dFw.remove(e) || !this.dFv.add(e)) {
            return;
        }
        this.proxy.a(this.dFu, PropertyState.MODIFIED);
    }

    @Override // io.requery.util.e
    public void bQ(E e) {
        io.requery.util.i.cO(e);
        if (this.dFv.remove(e) || !this.dFw.add(e)) {
            return;
        }
        this.proxy.a(this.dFu, PropertyState.MODIFIED);
    }

    @Override // io.requery.util.e
    public void clear() {
        this.dFv.clear();
        this.dFw.clear();
    }
}
