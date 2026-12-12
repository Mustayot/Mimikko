package io.requery.proxy;

import def.btu;
import io.requery.query.aj;

/* compiled from: ResultInitializer.java */
/* loaded from: classes2.dex */
public class ab<E, V> implements aa<E, V>, o<E, V> {
    @Override // io.requery.proxy.o
    public V a(i<E> iVar, io.requery.meta.a<E, V> aVar) {
        return a(iVar, aVar, null);
    }

    @Override // io.requery.proxy.aa
    public <U> V a(i<E> iVar, io.requery.meta.a<E, V> aVar, btu<? extends aj<U>> btuVar) {
        Class<V> aGr = aVar.aGr();
        c cVar = new c(iVar, aVar);
        aj<U> ajVar = btuVar == null ? null : btuVar.get();
        if (!Iterable.class.isAssignableFrom(aGr)) {
            throw new IllegalStateException("Unsupported result type " + aGr);
        }
        return aVar.aGr().cast(new io.requery.query.aa(ajVar, cVar));
    }
}
