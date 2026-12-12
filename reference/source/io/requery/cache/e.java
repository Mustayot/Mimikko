package io.requery.cache;

import io.requery.meta.r;

/* compiled from: SerializationContext.java */
/* loaded from: classes2.dex */
class e {
    private static final io.requery.util.b<r<?>> dEn = new io.requery.util.b<>();

    public static void a(io.requery.meta.f fVar) {
        for (r<?> rVar : fVar.aHm()) {
            dEn.put(rVar.aGr(), rVar);
        }
    }

    public static <E> r<E> an(Class<E> cls) {
        r<E> rVar = (r) dEn.get(cls);
        if (rVar != null) {
            return rVar;
        }
        throw new IllegalStateException();
    }

    private e() {
    }
}
