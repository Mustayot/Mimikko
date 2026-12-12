package android.arch.lifecycle;

import android.arch.lifecycle.Lifecycle;
import android.support.annotation.Nullable;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: ClassesInfoCache.java */
/* loaded from: classes.dex */
class a {
    static a aY = new a();
    private static final int aZ = 0;
    private static final int ba = 1;
    private static final int bb = 2;
    private final Map<Class, C0000a> bc = new HashMap();
    private final Map<Class, Boolean> bd = new HashMap();

    a() {
    }

    boolean b(Class cls) {
        if (this.bd.containsKey(cls)) {
            return this.bd.get(cls).booleanValue();
        }
        Method[] c = c(cls);
        for (Method method : c) {
            if (((m) method.getAnnotation(m.class)) != null) {
                a(cls, c);
                return true;
            }
        }
        this.bd.put(cls, false);
        return false;
    }

    private Method[] c(Class cls) {
        try {
            return cls.getDeclaredMethods();
        } catch (NoClassDefFoundError e) {
            throw new IllegalArgumentException("The observer class has some methods that use newer APIs which are not available in the current OS version. Lifecycles cannot access even other methods so you should make sure that your observer classes only access framework classes that are available in your min API level OR use lifecycle:compiler annotation processor.", e);
        }
    }

    C0000a d(Class cls) {
        C0000a c0000a = this.bc.get(cls);
        return c0000a != null ? c0000a : a(cls, null);
    }

    private void a(Map<b, Lifecycle.Event> map, b bVar, Lifecycle.Event event, Class cls) {
        Lifecycle.Event event2 = map.get(bVar);
        if (event2 == null || event == event2) {
            if (event2 == null) {
                map.put(bVar, event);
                return;
            }
            return;
        }
        throw new IllegalArgumentException("Method " + bVar.mMethod.getName() + " in " + cls.getName() + " already declared with different @OnLifecycleEvent value: previous value " + event2 + ", new value " + event);
    }

    private C0000a a(Class cls, @Nullable Method[] methodArr) {
        int i;
        C0000a d;
        Class superclass = cls.getSuperclass();
        HashMap hashMap = new HashMap();
        if (superclass != null && (d = d(superclass)) != null) {
            hashMap.putAll(d.bf);
        }
        for (Class<?> cls2 : cls.getInterfaces()) {
            for (Map.Entry<b, Lifecycle.Event> entry : d(cls2).bf.entrySet()) {
                a(hashMap, entry.getKey(), entry.getValue(), cls);
            }
        }
        if (methodArr == null) {
            methodArr = c(cls);
        }
        boolean z = false;
        for (Method method : methodArr) {
            m mVar = (m) method.getAnnotation(m.class);
            if (mVar != null) {
                Class<?>[] parameterTypes = method.getParameterTypes();
                if (parameterTypes.length <= 0) {
                    i = 0;
                } else {
                    if (!parameterTypes[0].isAssignableFrom(e.class)) {
                        throw new IllegalArgumentException("invalid parameter type. Must be one and instanceof LifecycleOwner");
                    }
                    i = 1;
                }
                Lifecycle.Event ak = mVar.ak();
                if (parameterTypes.length > 1) {
                    if (!parameterTypes[1].isAssignableFrom(Lifecycle.Event.class)) {
                        throw new IllegalArgumentException("invalid parameter type. second arg must be an event");
                    }
                    if (ak != Lifecycle.Event.ON_ANY) {
                        throw new IllegalArgumentException("Second arg is supported only for ON_ANY value");
                    }
                    i = 2;
                }
                if (parameterTypes.length > 2) {
                    throw new IllegalArgumentException("cannot have more than 2 params");
                }
                a(hashMap, new b(i, method), ak, cls);
                z = true;
            }
        }
        C0000a c0000a = new C0000a(hashMap);
        this.bc.put(cls, c0000a);
        this.bd.put(cls, Boolean.valueOf(z));
        return c0000a;
    }

    /* compiled from: ClassesInfoCache.java */
    /* renamed from: android.arch.lifecycle.a$a, reason: collision with other inner class name */
    static class C0000a {
        final Map<Lifecycle.Event, List<b>> be = new HashMap();
        final Map<b, Lifecycle.Event> bf;

        C0000a(Map<b, Lifecycle.Event> map) {
            this.bf = map;
            for (Map.Entry<b, Lifecycle.Event> entry : map.entrySet()) {
                Lifecycle.Event value = entry.getValue();
                List<b> list = this.be.get(value);
                if (list == null) {
                    list = new ArrayList<>();
                    this.be.put(value, list);
                }
                list.add(entry.getKey());
            }
        }

        void a(e eVar, Lifecycle.Event event, Object obj) {
            a(this.be.get(event), eVar, event, obj);
            a(this.be.get(Lifecycle.Event.ON_ANY), eVar, event, obj);
        }

        private static void a(List<b> list, e eVar, Lifecycle.Event event, Object obj) {
            if (list != null) {
                for (int size = list.size() - 1; size >= 0; size--) {
                    list.get(size).b(eVar, event, obj);
                }
            }
        }
    }

    /* compiled from: ClassesInfoCache.java */
    static class b {
        final int bh;
        final Method mMethod;

        b(int i, Method method) {
            this.bh = i;
            this.mMethod = method;
            this.mMethod.setAccessible(true);
        }

        void b(e eVar, Lifecycle.Event event, Object obj) {
            try {
                switch (this.bh) {
                    case 0:
                        this.mMethod.invoke(obj, new Object[0]);
                        return;
                    case 1:
                        this.mMethod.invoke(obj, eVar);
                        return;
                    case 2:
                        this.mMethod.invoke(obj, eVar, event);
                        return;
                    default:
                        return;
                }
            } catch (IllegalAccessException e) {
                throw new RuntimeException(e);
            } catch (InvocationTargetException e2) {
                throw new RuntimeException("Failed to call observer method", e2.getCause());
            }
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || getClass() != obj.getClass()) {
                return false;
            }
            b bVar = (b) obj;
            return this.bh == bVar.bh && this.mMethod.getName().equals(bVar.mMethod.getName());
        }

        public int hashCode() {
            return (this.bh * 31) + this.mMethod.getName().hashCode();
        }
    }
}
