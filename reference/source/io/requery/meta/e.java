package io.requery.meta;

import java.util.Collection;

/* compiled from: CollectionAttributeBuilder.java */
/* loaded from: classes2.dex */
public class e<T, C extends Collection, E> extends b<T, C> {
    public e(String str, Class<? extends Collection> cls, Class<E> cls2) {
        super(str, cls);
        this.dEA = (Class) io.requery.util.i.cO(cls2);
        a(new io.requery.proxy.d());
    }
}
