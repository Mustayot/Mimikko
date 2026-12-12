/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.op
 * 原始类名 : HttpGlideUrlLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/op.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.ModelLoader;
import java.io.InputStream;

/* compiled from: HttpGlideUrlLoader.java */
/* loaded from: classes.dex */
public class HttpGlideUrlLoader implements ModelLoader<nw, InputStream> {
    public static final com.bumptech.glide.load.f<Integer> aEn = com.bumptech.glide.load.f.e("com.bumptech.glide.load.model.stream.HttpGlideUrlLoader.Timeout", 2500);

    @Nullable
    private final oc<nw, nw> aEm;

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull nw nwVar) {
        return true;
    }

    public op() {
        this(null);
    }

    public op(@Nullable oc<nw, nw> ocVar) {
        this.aEm = ocVar;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<InputStream> b(@NonNull nw nwVar, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        if (this.aEm != null) {
            nw c = this.aEm.c(nwVar, 0, 0);
            if (c == null) {
                this.aEm.a(nwVar, 0, 0, nwVar);
            } else {
                nwVar = c;
            }
        }
        return new ModelLoader.a<>(nwVar, new HttpUrlFetcher(nwVar, ((Integer) gVar.a(aEn)).intValue()));
    }

    /* compiled from: HttpGlideUrlLoader.java */
    public static class R implements ModelLoaderFactory<nw, InputStream> {
        private final oc<nw, nw> aEm = new ModelCache<>(500);

        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        @NonNull
        public od<nw, InputStream> a(oh ohVar) {
            return new HttpGlideUrlLoader(this.aEm);
        }
    }
}
