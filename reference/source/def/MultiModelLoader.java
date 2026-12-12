/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.og
 * 原始类名 : MultiModelLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/og.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.util.Pools;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import def.ModelLoader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* compiled from: MultiModelLoader.java */
/* loaded from: classes.dex */
class MultiModelLoader<Model, Data> implements ModelLoader<Model, Data> {
    private final Pools.Pool<List<Throwable>> aDU;
    private final List<od<Model, Data>> ayI;

    og(@NonNull List<od<Model, Data>> list, @NonNull Pools.Pool<List<Throwable>> pool) {
        this.ayI = list;
        this.aDU = pool;
    }

    @Override // def.od
    public od.a<Data> b(@NonNull Model model, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        od.a<Data> b;
        int size = this.ayI.size();
        ArrayList arrayList = new ArrayList(size);
        com.bumptech.glide.load.d dVar = null;
        for (int i3 = 0; i3 < size; i3++) {
            od<Model, Data> odVar = this.ayI.get(i3);
            if (odVar.M(model) && (b = odVar.b(model, i, i2, gVar)) != null) {
                dVar = b.ayH;
                arrayList.add(b.aDP);
            }
        }
        if (arrayList.isEmpty() || dVar == null) {
            return null;
        }
        return new ModelLoader.a<>(dVar, new R(arrayList, this.aDU));
    }

    @Override // def.od
    public boolean M(@NonNull Model model) {
        Iterator<od<Model, Data>> it = this.ayI.iterator();
        while (it.hasNext()) {
            if (it.next().M(model)) {
                return true;
            }
        }
        return false;
    }

    public String toString() {
        return "MultiModelLoader{modelLoaders=" + Arrays.toString(this.ayI.toArray()) + '}';
    }

    /* compiled from: MultiModelLoader.java */
    static class R<Data> implements DataFetcher<Data>, lr.a<Data> {
        private final List<lr<Data>> aDV;
        private lr.a<? super Data> aDW;
        private final Pools.Pool<List<Throwable>> avm;
        private Priority ayV;
        private int currentIndex;

        @Nullable
        private List<Throwable> exceptions;

        a(@NonNull List<lr<Data>> list, @NonNull Pools.Pool<List<Throwable>> pool) {
            this.avm = pool;
            rx.c(list);
            this.aDV = list;
            this.currentIndex = 0;
        }

        @Override // def.lr
        public void a(@NonNull Priority priority, @NonNull lr.a<? super Data> aVar) {
            this.ayV = priority;
            this.aDW = aVar;
            this.exceptions = this.avm.acquire();
            this.aDV.get(this.currentIndex).a(priority, this);
        }

        @Override // def.lr
        public void cleanup() {
            if (this.exceptions != null) {
                this.avm.release(this.exceptions);
            }
            this.exceptions = null;
            Iterator<lr<Data>> it = this.aDV.iterator();
            while (it.hasNext()) {
                it.next().cleanup();
            }
        }

        @Override // def.lr
        public void cancel() {
            Iterator<lr<Data>> it = this.aDV.iterator();
            while (it.hasNext()) {
                it.next().cancel();
            }
        }

        @Override // def.lr
        @NonNull
        public Class<Data> wW() {
            return this.aDV.get(0).wW();
        }

        @Override // def.lr
        @NonNull
        public DataSource wX() {
            return this.aDV.get(0).wX();
        }

        @Override // def.lr.a
        public void G(@Nullable Data data) {
            if (data != null) {
                this.aDW.G(data);
            } else {
                yY();
            }
        }

        @Override // def.lr.a
        public void d(@NonNull Exception exc) {
            ((List) rx.checkNotNull(this.exceptions)).add(exc);
            yY();
        }

        private void yY() {
            if (this.currentIndex < this.aDV.size() - 1) {
                this.currentIndex++;
                a(this.ayV, this.aDW);
            } else {
                rx.checkNotNull(this.exceptions);
                this.aDW.d(new com.bumptech.glide.load.engine.o("Fetch failed", new ArrayList(this.exceptions)));
            }
        }
    }
}
