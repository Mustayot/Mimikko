/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.of
 * 原始类名 : ModelLoaderRegistry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/of.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.util.Pools;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: ModelLoaderRegistry.java */
/* loaded from: classes.dex */
public class ModelLoaderRegistry {
    private final oh aDQ;
    private final a aDR;

    public of(@NonNull Pools.Pool<List<Throwable>> pool) {
        this(new MultiModelLoaderFactory(pool));
    }

    private of(@NonNull oh ohVar) {
        this.aDR = new R();
        this.aDQ = ohVar;
    }

    public synchronized <Model, Data> void d(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<? extends Model, ? extends Data> oeVar) {
        this.aDQ.d(cls, cls2, oeVar);
        this.aDR.clear();
    }

    public synchronized <Model, Data> void e(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<? extends Model, ? extends Data> oeVar) {
        this.aDQ.e(cls, cls2, oeVar);
        this.aDR.clear();
    }

    public synchronized <Model, Data> void a(@NonNull Class<Model> cls, @NonNull Class<Data> cls2) {
        A(this.aDQ.c(cls, cls2));
        this.aDR.clear();
    }

    public synchronized <Model, Data> void f(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<? extends Model, ? extends Data> oeVar) {
        A(this.aDQ.g(cls, cls2, oeVar));
        this.aDR.clear();
    }

    private <Model, Data> void A(@NonNull List<oe<? extends Model, ? extends Data>> list) {
        Iterator<oe<? extends Model, ? extends Data>> it = list.iterator();
        while (it.hasNext()) {
            it.next().yM();
        }
    }

    @NonNull
    public synchronized <A> List<od<A, ?>> B(@NonNull A a2) {
        ArrayList arrayList;
        List<od<A, ?>> y = y(O(a2));
        int size = y.size();
        arrayList = new ArrayList(size);
        for (int i = 0; i < size; i++) {
            od<A, ?> odVar = y.get(i);
            if (odVar.M(a2)) {
                arrayList.add(odVar);
            }
        }
        return arrayList;
    }

    public synchronized <Model, Data> od<Model, Data> b(@NonNull Class<Model> cls, @NonNull Class<Data> cls2) {
        return this.aDQ.b(cls, cls2);
    }

    @NonNull
    public synchronized List<Class<?>> x(@NonNull Class<?> cls) {
        return this.aDQ.x(cls);
    }

    @NonNull
    private <A> List<od<A, ?>> y(@NonNull Class<A> cls) {
        List<od<A, ?>> z = this.aDR.z(cls);
        if (z != null) {
            return z;
        }
        List<od<A, ?>> unmodifiableList = Collections.unmodifiableList(this.aDQ.A(cls));
        this.aDR.a(cls, unmodifiableList);
        return unmodifiableList;
    }

    @NonNull
    private static <A> Class<A> O(@NonNull A a2) {
        return (Class<A>) a2.getClass();
    }

    /* compiled from: ModelLoaderRegistry.java */
    private static class R {
        private final Map<Class<?>, C0148a<?>> aDS = new HashMap();

        a() {
        }

        public void clear() {
            this.aDS.clear();
        }

        public <Model> void a(Class<Model> cls, List<od<Model, ?>> list) {
            if (this.aDS.put(cls, new C0148a<>(list)) == null) {
                return;
            }
            throw new IllegalStateException("Already cached loaders for model: " + cls);
        }

        @Nullable
        public <Model> List<od<Model, ?>> z(Class<Model> cls) {
            C0148a<?> c0148a = this.aDS.get(cls);
            if (c0148a == null) {
                return null;
            }
            return (List<od<Model, ?>>) c0148a.aDT;
        }

        /* compiled from: ModelLoaderRegistry.java */
        /* renamed from: def.of$a$a, reason: collision with other inner class name */
        private static class C0148a<Model> {
            final List<od<Model, ?>> aDT;

            public C0148a(List<od<Model, ?>> list) {
                this.aDT = list;
            }
        }
    }
}
