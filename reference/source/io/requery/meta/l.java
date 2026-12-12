package io.requery.meta;

import java.util.Map;

/* compiled from: MapAttributeBuilder.java */
/* loaded from: classes2.dex */
public class l<T, M extends Map<K, V>, K, V> extends b<T, M> {
    public l(String str, Class<? extends Map> cls, Class<K> cls2, Class<V> cls3) {
        super(str, cls);
        this.dEM = (Class) io.requery.util.i.cO(cls2);
        this.dEA = (Class) io.requery.util.i.cO(cls3);
    }
}
