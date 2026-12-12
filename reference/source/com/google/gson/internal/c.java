package com.google.gson.internal;

import com.google.gson.l;
import def.zx;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collection;
import java.util.EnumSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Queue;
import java.util.Set;
import java.util.SortedMap;
import java.util.SortedSet;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.ConcurrentNavigableMap;
import java.util.concurrent.ConcurrentSkipListMap;

/* compiled from: ConstructorConstructor.java */
/* loaded from: classes.dex */
public final class c {
    private final Map<Type, com.google.gson.g<?>> aUN;

    public c(Map<Type, com.google.gson.g<?>> map) {
        this.aUN = map;
    }

    public <T> h<T> b(zx<T> zxVar) {
        final Type fb = zxVar.fb();
        Class<? super T> IA = zxVar.IA();
        final com.google.gson.g<?> gVar = this.aUN.get(fb);
        if (gVar != null) {
            return new h<T>() { // from class: com.google.gson.internal.c.1
                @Override // com.google.gson.internal.h
                public T Ia() {
                    return (T) gVar.b(fb);
                }
            };
        }
        final com.google.gson.g<?> gVar2 = this.aUN.get(IA);
        if (gVar2 != null) {
            return new h<T>() { // from class: com.google.gson.internal.c.7
                @Override // com.google.gson.internal.h
                public T Ia() {
                    return (T) gVar2.b(fb);
                }
            };
        }
        h<T> J = J(IA);
        if (J != null) {
            return J;
        }
        h<T> c = c(fb, IA);
        return c != null ? c : d(fb, IA);
    }

    private <T> h<T> J(Class<? super T> cls) {
        try {
            final Constructor<? super T> declaredConstructor = cls.getDeclaredConstructor(new Class[0]);
            if (!declaredConstructor.isAccessible()) {
                declaredConstructor.setAccessible(true);
            }
            return new h<T>() { // from class: com.google.gson.internal.c.8
                @Override // com.google.gson.internal.h
                public T Ia() {
                    try {
                        return (T) declaredConstructor.newInstance(null);
                    } catch (IllegalAccessException e) {
                        throw new AssertionError(e);
                    } catch (InstantiationException e2) {
                        throw new RuntimeException("Failed to invoke " + declaredConstructor + " with no args", e2);
                    } catch (InvocationTargetException e3) {
                        throw new RuntimeException("Failed to invoke " + declaredConstructor + " with no args", e3.getTargetException());
                    }
                }
            };
        } catch (NoSuchMethodException unused) {
            return null;
        }
    }

    private <T> h<T> c(final Type type, Class<? super T> cls) {
        if (Collection.class.isAssignableFrom(cls)) {
            if (SortedSet.class.isAssignableFrom(cls)) {
                return new h<T>() { // from class: com.google.gson.internal.c.9
                    @Override // com.google.gson.internal.h
                    public T Ia() {
                        return (T) new TreeSet();
                    }
                };
            }
            if (EnumSet.class.isAssignableFrom(cls)) {
                return new h<T>() { // from class: com.google.gson.internal.c.10
                    @Override // com.google.gson.internal.h
                    public T Ia() {
                        if (type instanceof ParameterizedType) {
                            Type type2 = ((ParameterizedType) type).getActualTypeArguments()[0];
                            if (type2 instanceof Class) {
                                return (T) EnumSet.noneOf((Class) type2);
                            }
                            throw new l("Invalid EnumSet type: " + type.toString());
                        }
                        throw new l("Invalid EnumSet type: " + type.toString());
                    }
                };
            }
            if (Set.class.isAssignableFrom(cls)) {
                return new h<T>() { // from class: com.google.gson.internal.c.11
                    @Override // com.google.gson.internal.h
                    public T Ia() {
                        return (T) new LinkedHashSet();
                    }
                };
            }
            if (Queue.class.isAssignableFrom(cls)) {
                return new h<T>() { // from class: com.google.gson.internal.c.12
                    @Override // com.google.gson.internal.h
                    public T Ia() {
                        return (T) new ArrayDeque();
                    }
                };
            }
            return new h<T>() { // from class: com.google.gson.internal.c.13
                @Override // com.google.gson.internal.h
                public T Ia() {
                    return (T) new ArrayList();
                }
            };
        }
        if (!Map.class.isAssignableFrom(cls)) {
            return null;
        }
        if (ConcurrentNavigableMap.class.isAssignableFrom(cls)) {
            return new h<T>() { // from class: com.google.gson.internal.c.14
                @Override // com.google.gson.internal.h
                public T Ia() {
                    return (T) new ConcurrentSkipListMap();
                }
            };
        }
        if (ConcurrentMap.class.isAssignableFrom(cls)) {
            return new h<T>() { // from class: com.google.gson.internal.c.2
                @Override // com.google.gson.internal.h
                public T Ia() {
                    return (T) new ConcurrentHashMap();
                }
            };
        }
        if (SortedMap.class.isAssignableFrom(cls)) {
            return new h<T>() { // from class: com.google.gson.internal.c.3
                @Override // com.google.gson.internal.h
                public T Ia() {
                    return (T) new TreeMap();
                }
            };
        }
        if ((type instanceof ParameterizedType) && !String.class.isAssignableFrom(zx.k(((ParameterizedType) type).getActualTypeArguments()[0]).IA())) {
            return new h<T>() { // from class: com.google.gson.internal.c.4
                @Override // com.google.gson.internal.h
                public T Ia() {
                    return (T) new LinkedHashMap();
                }
            };
        }
        return new h<T>() { // from class: com.google.gson.internal.c.5
            @Override // com.google.gson.internal.h
            public T Ia() {
                return (T) new g();
            }
        };
    }

    private <T> h<T> d(final Type type, final Class<? super T> cls) {
        return new h<T>() { // from class: com.google.gson.internal.c.6
            private final k aVf = k.In();

            @Override // com.google.gson.internal.h
            public T Ia() {
                try {
                    return (T) this.aVf.P(cls);
                } catch (Exception e) {
                    throw new RuntimeException("Unable to invoke no-args constructor for " + type + ". Register an InstanceCreator with Gson for this type may fix this problem.", e);
                }
            }
        };
    }

    public String toString() {
        return this.aUN.toString();
    }
}
