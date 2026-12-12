package org.aspectj.lang.reflect;

import def.cex;
import java.lang.ref.WeakReference;
import java.util.Collections;
import java.util.Map;
import java.util.WeakHashMap;

/* compiled from: AjTypeSystem.java */
/* loaded from: classes2.dex */
public class d {
    private static Map<Class, WeakReference<c>> eba = Collections.synchronizedMap(new WeakHashMap());

    public static <T> c<T> aQ(Class<T> cls) {
        WeakReference<c> weakReference = eba.get(cls);
        if (weakReference != null) {
            c<T> cVar = weakReference.get();
            if (cVar != null) {
                return cVar;
            }
            cex cexVar = new cex(cls);
            eba.put(cls, new WeakReference<>(cexVar));
            return cexVar;
        }
        cex cexVar2 = new cex(cls);
        eba.put(cls, new WeakReference<>(cexVar2));
        return cexVar2;
    }
}
