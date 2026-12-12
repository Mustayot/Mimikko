/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ot
 * 原始类名 : UrlLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ot.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import def.ModelLoader;
import java.io.InputStream;
import java.net.URL;

/* compiled from: UrlLoader.java */
/* loaded from: classes.dex */
public class UrlLoader implements ModelLoader<URL, InputStream> {
    private final od<nw, InputStream> aEo;

    @Override // def.od
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull URL url) {
        return true;
    }

    public ot(od<nw, InputStream> odVar) {
        this.aEo = odVar;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<InputStream> b(@NonNull URL url, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return this.aEo.b(new GlideUrl(url), i, i2, gVar);
    }

    /* compiled from: UrlLoader.java */
    public static class R implements ModelLoaderFactory<URL, InputStream> {
        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        @NonNull
        public od<URL, InputStream> a(oh ohVar) {
            return new UrlLoader(ohVar.b(nw.class, InputStream.class));
        }
    }
}
