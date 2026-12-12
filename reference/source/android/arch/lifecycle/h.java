package android.arch.lifecycle;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.RestrictTo;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* compiled from: Lifecycling.java */
@RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
/* loaded from: classes.dex */
public class h {
    private static final int bB = 1;
    private static final int bC = 2;
    private static Map<Class, Integer> bD = new HashMap();
    private static Map<Class, List<Constructor<? extends c>>> bE = new HashMap();

    @NonNull
    static GenericLifecycleObserver i(Object obj) {
        if (obj instanceof FullLifecycleObserver) {
            return new FullLifecycleObserverAdapter((FullLifecycleObserver) obj);
        }
        if (obj instanceof GenericLifecycleObserver) {
            return (GenericLifecycleObserver) obj;
        }
        Class<?> cls = obj.getClass();
        if (f(cls) == 2) {
            List<Constructor<? extends c>> list = bE.get(cls);
            if (list.size() == 1) {
                return new SingleGeneratedAdapterObserver(a(list.get(0), obj));
            }
            c[] cVarArr = new c[list.size()];
            for (int i = 0; i < list.size(); i++) {
                cVarArr[i] = a(list.get(i), obj);
            }
            return new CompositeGeneratedAdaptersObserver(cVarArr);
        }
        return new ReflectiveGenericLifecycleObserver(obj);
    }

    private static c a(Constructor<? extends c> constructor, Object obj) {
        try {
            return constructor.newInstance(obj);
        } catch (IllegalAccessException e) {
            throw new RuntimeException(e);
        } catch (InstantiationException e2) {
            throw new RuntimeException(e2);
        } catch (InvocationTargetException e3) {
            throw new RuntimeException(e3);
        }
    }

    @Nullable
    private static Constructor<? extends c> e(Class<?> cls) {
        try {
            Package r0 = cls.getPackage();
            String canonicalName = cls.getCanonicalName();
            String name = r0 != null ? r0.getName() : "";
            if (!name.isEmpty()) {
                canonicalName = canonicalName.substring(name.length() + 1);
            }
            String j = j(canonicalName);
            if (!name.isEmpty()) {
                j = name + "." + j;
            }
            Constructor declaredConstructor = Class.forName(j).getDeclaredConstructor(cls);
            if (!declaredConstructor.isAccessible()) {
                declaredConstructor.setAccessible(true);
            }
            return declaredConstructor;
        } catch (ClassNotFoundException unused) {
            return null;
        } catch (NoSuchMethodException e) {
            throw new RuntimeException(e);
        }
    }

    private static int f(Class<?> cls) {
        if (bD.containsKey(cls)) {
            return bD.get(cls).intValue();
        }
        int g = g(cls);
        bD.put(cls, Integer.valueOf(g));
        return g;
    }

    private static int g(Class<?> cls) {
        if (cls.getCanonicalName() == null) {
            return 1;
        }
        Constructor<? extends c> e = e(cls);
        if (e != null) {
            bE.put(cls, Collections.singletonList(e));
            return 2;
        }
        if (a.aY.b(cls)) {
            return 1;
        }
        Class<? super Object> superclass = cls.getSuperclass();
        ArrayList arrayList = null;
        if (h(superclass)) {
            if (f(superclass) == 1) {
                return 1;
            }
            arrayList = new ArrayList(bE.get(superclass));
        }
        for (Class<?> cls2 : cls.getInterfaces()) {
            if (h(cls2)) {
                if (f(cls2) == 1) {
                    return 1;
                }
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.addAll(bE.get(cls2));
            }
        }
        if (arrayList == null) {
            return 1;
        }
        bE.put(cls, arrayList);
        return 2;
    }

    private static boolean h(Class<?> cls) {
        return cls != null && d.class.isAssignableFrom(cls);
    }

    public static String j(String str) {
        return str.replace(".", "_") + "_LifecycleAdapter";
    }
}
