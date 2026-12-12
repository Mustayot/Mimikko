package io.requery.meta;

import io.requery.proxy.ab;
import java.lang.Iterable;

/* compiled from: ResultAttributeBuilder.java */
/* loaded from: classes2.dex */
public class p<T, V extends Iterable<E>, E> extends b<T, V> {
    public p(String str, Class<? extends Iterable> cls, Class<E> cls2) {
        super(str, cls);
        this.dEA = (Class) io.requery.util.i.cO(cls2);
        a(new ab());
    }
}
