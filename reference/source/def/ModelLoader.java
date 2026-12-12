/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.od
 * 原始类名 : ModelLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/od.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.Collections;
import java.util.List;

/* compiled from: ModelLoader.java */
/* loaded from: classes.dex */
public interface ModelLoader<Model, Data> {
    boolean M(@NonNull Model model);

    @Nullable
    a<Data> b(@NonNull Model model, int i, int i2, @NonNull com.bumptech.glide.load.g gVar);

    /* compiled from: ModelLoader.java */
    public static class R<Data> {
        public final List<com.bumptech.glide.load.d> aDO;
        public final lr<Data> aDP;
        public final com.bumptech.glide.load.d ayH;

        public a(@NonNull com.bumptech.glide.load.d dVar, @NonNull lr<Data> lrVar) {
            this(dVar, Collections.emptyList(), lrVar);
        }

        public a(@NonNull com.bumptech.glide.load.d dVar, @NonNull List<com.bumptech.glide.load.d> list, @NonNull lr<Data> lrVar) {
            this.ayH = (com.bumptech.glide.load.d) rx.checkNotNull(dVar);
            this.aDO = (List) rx.checkNotNull(list);
            this.aDP = (lr) rx.checkNotNull(lrVar);
        }
    }
}
