package com.google.gson.internal;

import java.lang.reflect.Type;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/* compiled from: Primitives.java */
/* loaded from: classes.dex */
public final class i {
    private static final Map<Class<?>, Class<?>> aVV;
    private static final Map<Class<?>, Class<?>> aVW;

    private i() {
        throw new UnsupportedOperationException();
    }

    static {
        HashMap hashMap = new HashMap(16);
        HashMap hashMap2 = new HashMap(16);
        a(hashMap, hashMap2, Boolean.TYPE, Boolean.class);
        a(hashMap, hashMap2, Byte.TYPE, Byte.class);
        a(hashMap, hashMap2, Character.TYPE, Character.class);
        a(hashMap, hashMap2, Double.TYPE, Double.class);
        a(hashMap, hashMap2, Float.TYPE, Float.class);
        a(hashMap, hashMap2, Integer.TYPE, Integer.class);
        a(hashMap, hashMap2, Long.TYPE, Long.class);
        a(hashMap, hashMap2, Short.TYPE, Short.class);
        a(hashMap, hashMap2, Void.TYPE, Void.class);
        aVV = Collections.unmodifiableMap(hashMap);
        aVW = Collections.unmodifiableMap(hashMap2);
    }

    private static void a(Map<Class<?>, Class<?>> map, Map<Class<?>, Class<?>> map2, Class<?> cls, Class<?> cls2) {
        map.put(cls, cls2);
        map2.put(cls2, cls);
    }

    public static boolean h(Type type) {
        return aVV.containsKey(type);
    }

    public static boolean i(Type type) {
        return aVW.containsKey(a.checkNotNull(type));
    }

    public static <T> Class<T> N(Class<T> cls) {
        Class<T> cls2 = (Class) aVV.get(a.checkNotNull(cls));
        return cls2 == null ? cls : cls2;
    }

    public static <T> Class<T> O(Class<T> cls) {
        Class<T> cls2 = (Class) aVW.get(a.checkNotNull(cls));
        return cls2 == null ? cls : cls2;
    }
}
