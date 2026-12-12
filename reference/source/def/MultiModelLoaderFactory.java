/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.oh
 * 原始类名 : MultiModelLoaderFactory
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/oh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.VisibleForTesting;
import android.support.v4.util.Pools;
import com.bumptech.glide.j;
import def.ModelLoader;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/* compiled from: MultiModelLoaderFactory.java */
/* loaded from: classes.dex */
public class MultiModelLoaderFactory {
    private static final c aDX = new DefaultTaskExecutor();
    private static final od<Object, Object> aDY = new R();
    private final List<b<?, ?>> aDZ;
    private final c aEa;
    private final Set<b<?, ?>> aEb;
    private final Pools.Pool<List<Throwable>> avm;

    public oh(@NonNull Pools.Pool<List<Throwable>> pool) {
        this(pool, aDX);
    }

    @VisibleForTesting
    oh(@NonNull Pools.Pool<List<Throwable>> pool, @NonNull c cVar) {
        this.aDZ = new ArrayList();
        this.aEb = new HashSet();
        this.avm = pool;
        this.aEa = cVar;
    }

    synchronized <Model, Data> void d(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<? extends Model, ? extends Data> oeVar) {
        a(cls, cls2, oeVar, true);
    }

    synchronized <Model, Data> void e(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<? extends Model, ? extends Data> oeVar) {
        a(cls, cls2, oeVar, false);
    }

    private <Model, Data> void a(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<? extends Model, ? extends Data> oeVar, boolean z) {
        this.aDZ.add(z ? this.aDZ.size() : 0, new ArchTaskExecutor<>(cls, cls2, oeVar));
    }

    @NonNull
    synchronized <Model, Data> List<oe<? extends Model, ? extends Data>> g(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<? extends Model, ? extends Data> oeVar) {
        List<oe<? extends Model, ? extends Data>> c2;
        c2 = c(cls, cls2);
        d(cls, cls2, oeVar);
        return c2;
    }

    @NonNull
    synchronized <Model, Data> List<oe<? extends Model, ? extends Data>> c(@NonNull Class<Model> cls, @NonNull Class<Data> cls2) {
        ArrayList arrayList;
        arrayList = new ArrayList();
        Iterator<b<?, ?>> it = this.aDZ.iterator();
        while (it.hasNext()) {
            b<?, ?> next = it.next();
            if (next.d(cls, cls2)) {
                it.remove();
                arrayList.add(a(next));
            }
        }
        return arrayList;
    }

    @NonNull
    synchronized <Model> List<od<Model, ?>> A(@NonNull Class<Model> cls) {
        ArrayList arrayList;
        try {
            arrayList = new ArrayList();
            for (b<?, ?> bVar : this.aDZ) {
                if (!this.aEb.contains(bVar) && bVar.B(cls)) {
                    this.aEb.add(bVar);
                    arrayList.add(b(bVar));
                    this.aEb.remove(bVar);
                }
            }
        } finally {
        }
        return arrayList;
    }

    @NonNull
    synchronized List<Class<?>> x(@NonNull Class<?> cls) {
        ArrayList arrayList;
        arrayList = new ArrayList();
        for (b<?, ?> bVar : this.aDZ) {
            if (!arrayList.contains(bVar.dataClass) && bVar.B(cls)) {
                arrayList.add(bVar.dataClass);
            }
        }
        return arrayList;
    }

    @NonNull
    public synchronized <Model, Data> od<Model, Data> b(@NonNull Class<Model> cls, @NonNull Class<Data> cls2) {
        try {
            ArrayList arrayList = new ArrayList();
            boolean z = false;
            for (b<?, ?> bVar : this.aDZ) {
                if (this.aEb.contains(bVar)) {
                    z = true;
                } else if (bVar.d(cls, cls2)) {
                    this.aEb.add(bVar);
                    arrayList.add(b(bVar));
                    this.aEb.remove(bVar);
                }
            }
            if (arrayList.size() > 1) {
                return this.aEa.a(arrayList, this.avm);
            }
            if (arrayList.size() == 1) {
                return (od) arrayList.get(0);
            }
            if (z) {
                return yZ();
            }
            throw new R.c(cls, cls2);
        } catch (Throwable th) {
            this.aEb.clear();
            throw th;
        }
    }

    @NonNull
    private <Model, Data> oe<Model, Data> a(@NonNull b<?, ?> bVar) {
        return (oe<Model, Data>) bVar.aEd;
    }

    @NonNull
    private <Model, Data> od<Model, Data> b(@NonNull b<?, ?> bVar) {
        return (od) rx.checkNotNull(bVar.aEd.a(this));
    }

    @NonNull
    private static <Model, Data> od<Model, Data> yZ() {
        return (od<Model, Data>) aDY;
    }

    /* compiled from: MultiModelLoaderFactory.java */
    private static class ArchTaskExecutor<Model, Data> {
        private final Class<Model> aEc;
        final oe<? extends Model, ? extends Data> aEd;
        final Class<Data> dataClass;

        public b(@NonNull Class<Model> cls, @NonNull Class<Data> cls2, @NonNull oe<? extends Model, ? extends Data> oeVar) {
            this.aEc = cls;
            this.dataClass = cls2;
            this.aEd = oeVar;
        }

        public boolean d(@NonNull Class<?> cls, @NonNull Class<?> cls2) {
            return B(cls) && this.dataClass.isAssignableFrom(cls2);
        }

        public boolean B(@NonNull Class<?> cls) {
            return this.aEc.isAssignableFrom(cls);
        }
    }

    /* compiled from: MultiModelLoaderFactory.java */
    static class DefaultTaskExecutor {
        c() {
        }

        @NonNull
        public <Model, Data> og<Model, Data> a(@NonNull List<od<Model, Data>> list, @NonNull Pools.Pool<List<Throwable>> pool) {
            return new MultiModelLoader<>(list, pool);
        }
    }

    /* compiled from: MultiModelLoaderFactory.java */
    private static class R implements ModelLoader<Object, Object> {
        @Override // def.od
        public boolean M(@NonNull Object obj) {
            return false;
        }

        @Override // def.od
        @Nullable
        public od.a<Object> b(@NonNull Object obj, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
            return null;
        }

        a() {
        }
    }
}
