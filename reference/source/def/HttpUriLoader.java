/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.oq
 * 原始类名 : HttpUriLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/oq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.net.Uri;
import android.support.annotation.NonNull;
import com.tencent.sonic.sdk.SonicSession;
import def.ModelLoader;
import java.io.InputStream;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Set;

/* compiled from: HttpUriLoader.java */
/* loaded from: classes.dex */
public class HttpUriLoader implements ModelLoader<Uri, InputStream> {
    private static final Set<String> aEi = Collections.unmodifiableSet(new HashSet(Arrays.asList(SonicSession.OFFLINE_MODE_HTTP, com.alipay.sdk.cons.b.a)));
    private final od<nw, InputStream> aEk;

    public oq(od<nw, InputStream> odVar) {
        this.aEk = odVar;
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<InputStream> b(@NonNull Uri uri, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return this.aEk.b(new GlideUrl(uri.toString()), i, i2, gVar);
    }

    @Override // def.od
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull Uri uri) {
        return aEi.contains(uri.getScheme());
    }

    /* compiled from: HttpUriLoader.java */
    public static class R implements ModelLoaderFactory<Uri, InputStream> {
        @Override // def.oe
        public void yM() {
        }

        @Override // def.oe
        @NonNull
        public od<Uri, InputStream> a(oh ohVar) {
            return new HttpUriLoader(ohVar.b(nw.class, InputStream.class));
        }
    }
}
