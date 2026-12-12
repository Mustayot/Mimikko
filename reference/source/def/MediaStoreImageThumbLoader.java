/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.or
 * 原始类名 : MediaStoreImageThumbLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/or.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.net.Uri;
import android.support.annotation.NonNull;
import def.ModelLoader;
import java.io.InputStream;

/* compiled from: MediaStoreImageThumbLoader.java */
/* loaded from: classes.dex */
public class MediaStoreImageThumbLoader implements ModelLoader<Uri, InputStream> {
    private final Context context;

    public or(Context context) {
        this.context = context.getApplicationContext();
    }

    @Override // def.od
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<InputStream> b(@NonNull Uri uri, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        if (md.ap(i, i2)) {
            return new ModelLoader.a<>(new ObjectKey(uri), me.a(this.context, uri));
        }
        return null;
    }

    @Override // def.od
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull Uri uri) {
        return md.k(uri);
    }

    /* compiled from: MediaStoreImageThumbLoader.java */
    public static class R implements ModelLoaderFactory<Uri, InputStream> {
        private final Context context;

        @Override // def.oe
        public void yM() {
        }

        public a(Context context) {
            this.context = context;
        }

        @Override // def.oe
        @NonNull
        public od<Uri, InputStream> a(oh ohVar) {
            return new MediaStoreImageThumbLoader(this.context);
        }
    }
}
