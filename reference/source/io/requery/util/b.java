package io.requery.util;

import java.util.Collection;
import java.util.IdentityHashMap;
import java.util.Map;
import java.util.Set;
import javax.annotation.Nonnull;

/* compiled from: ClassMap.java */
/* loaded from: classes.dex */
public class b<V> implements Map<Class<?>, V> {
    private final IdentityHashMap<Class<?>, V> dLf = new IdentityHashMap<>();
    private Class[] dLg;

    private Class<?> aD(Class<?> cls) {
        if (this.dLg == null) {
            Set<Class<?>> keySet = keySet();
            this.dLg = (Class[]) keySet.toArray(new Class[keySet.size()]);
        }
        for (Class<?> cls2 : this.dLg) {
            if (cls2 == cls) {
                return cls2;
            }
        }
        for (Class<?> cls3 : this.dLg) {
            if (cls3.isAssignableFrom(cls)) {
                return cls3;
            }
        }
        return null;
    }

    @Override // java.util.Map
    public int size() {
        return this.dLf.size();
    }

    @Override // java.util.Map
    public boolean isEmpty() {
        return this.dLf.isEmpty();
    }

    @Override // java.util.Map
    public boolean containsKey(Object obj) {
        return this.dLf.containsKey(aD((Class) obj));
    }

    @Override // java.util.Map
    public boolean containsValue(Object obj) {
        return this.dLf.containsValue(obj);
    }

    @Override // java.util.Map
    public V get(Object obj) {
        return this.dLf.get(aD((Class) obj));
    }

    @Override // java.util.Map
    /* renamed from: m, reason: merged with bridge method [inline-methods] */
    public V put(Class<?> cls, V v) {
        if (cls == null) {
            throw new IllegalArgumentException();
        }
        this.dLg = null;
        return this.dLf.put(cls, v);
    }

    @Override // java.util.Map
    public V remove(Object obj) {
        return this.dLf.remove(obj);
    }

    @Override // java.util.Map
    public void putAll(@Nonnull Map<? extends Class<?>, ? extends V> map) {
        for (Map.Entry<? extends Class<?>, ? extends V> entry : map.entrySet()) {
            put(entry.getKey(), entry.getValue());
        }
    }

    @Override // java.util.Map
    public void clear() {
        this.dLf.clear();
    }

    @Override // java.util.Map
    @Nonnull
    public Set<Class<?>> keySet() {
        return this.dLf.keySet();
    }

    @Override // java.util.Map
    @Nonnull
    public Collection<V> values() {
        return this.dLf.values();
    }

    @Override // java.util.Map
    @Nonnull
    public Set<Map.Entry<Class<?>, V>> entrySet() {
        return this.dLf.entrySet();
    }
}
