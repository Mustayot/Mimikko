package io.requery.sql;

import def.btt;
import def.btu;
import java.util.Collection;
import java.util.LinkedHashSet;

/* compiled from: Attributes.java */
/* loaded from: classes2.dex */
final class a {
    a() {
    }

    static <E, V> io.requery.meta.n<E, V> n(io.requery.meta.a aVar) {
        if (aVar instanceof btu) {
            return h((btu) aVar);
        }
        return (io.requery.meta.n) aVar;
    }

    static <E, V> io.requery.meta.n<E, V> h(btu btuVar) {
        return n((io.requery.meta.a) btuVar.get());
    }

    static <E> io.requery.meta.a<E, ?>[] qJ(int i) {
        return new io.requery.meta.a[i];
    }

    static <E> io.requery.meta.a<E, ?>[] a(Collection<io.requery.meta.a<E, ?>> collection, btt<io.requery.meta.a<E, ?>> bttVar) {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (io.requery.meta.a<E, ?> aVar : collection) {
            if (bttVar == null || bttVar.test(aVar)) {
                linkedHashSet.add(aVar);
            }
        }
        return (io.requery.meta.a[]) linkedHashSet.toArray(new io.requery.meta.a[linkedHashSet.size()]);
    }

    static Object a(Object obj, io.requery.meta.a aVar) {
        if (obj == null) {
            return obj;
        }
        io.requery.meta.n h = h(aVar.aGL());
        return ((io.requery.proxy.i) h.aGw().aHj().apply(obj)).a((io.requery.meta.a) h, false);
    }
}
