/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ol
 * 原始类名 : UnitModelLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ol.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import def.ModelLoader;

/* compiled from: UnitModelLoader.java */
/* loaded from: classes.dex */
public class UnitModelLoader<Model> implements ModelLoader<Model, Model> {
    private static final ol<?> aEg = new UnitModelLoader<>();

    @Override // def.od
    public boolean M(@NonNull Model model) {
        return true;
    }

    public static <T> ol<T> za() {
        return (ol<T>) aEg;
    }

    @Deprecated
    public ol() {
    }

    @Override // def.od
    public od.a<Model> b(@NonNull Model model, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return new ModelLoader.a<>(new ObjectKey(model), new ArchTaskExecutor(model));
    }

    /* compiled from: UnitModelLoader.java */
    private static class ArchTaskExecutor<Model> implements DataFetcher<Model> {
        private final Model resource;

        @Override // def.lr
        public void cancel() {
        }

        @Override // def.lr
        public void cleanup() {
        }

        b(Model model) {
            this.resource = model;
        }

        @Override // def.lr
        public void a(@NonNull Priority priority, @NonNull lr.a<? super Model> aVar) {
            aVar.G(this.resource);
        }

        @Override // def.lr
        @NonNull
        public Class<Model> wW() {
            return (Class<Model>) this.resource.getClass();
        }

        @Override // def.lr
        @NonNull
        public DataSource wX() {
            return DataSource.LOCAL;
        }
    }

    /* compiled from: UnitModelLoader.java */
    public static class R<Model> implements ModelLoaderFactory<Model, Model> {
        private static final a<?> aEh = new R<>();

        @Override // def.oe
        public void yM() {
        }

        public static <T> a<T> zb() {
            return (a<T>) aEh;
        }

        @Deprecated
        public a() {
        }

        @Override // def.oe
        @NonNull
        public od<Model, Model> a(oh ohVar) {
            return ol.za();
        }
    }
}
