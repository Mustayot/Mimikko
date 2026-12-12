package io.requery.proxy;

import java.util.Map;

/* compiled from: CompositeKey.java */
/* loaded from: classes2.dex */
public class f<T> extends io.requery.query.ac {
    public f(Map<? extends io.requery.meta.a<T, ?>, ?> map) {
        super(map.size());
        if (map.isEmpty()) {
            throw new IllegalArgumentException();
        }
        int i = 0;
        for (Map.Entry<? extends io.requery.meta.a<T, ?>, ?> entry : map.entrySet()) {
            set(i, (io.requery.query.l) entry.getKey(), entry.getValue());
            i++;
        }
    }
}
