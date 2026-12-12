/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.os
 * 原始类名 : MediaStoreVideoThumbLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/os.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.net.Uri;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.ModelLoader;
import java.io.InputStream;

/* compiled from: MediaStoreVideoThumbLoader.java */
/* loaded from: classes.dex */
public class MediaStoreVideoThumbLoader implements ModelLoader<Uri, InputStream> {
    private final Context context;

    public os(Context context) {
        this.context = context.getApplicationContext();
    }

    @Override // def.od
    @Nullable
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public od.a<InputStream> b(@NonNull Uri uri, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        if (md.ap(i, i2) && c(gVar)) {
            return new ModelLoader.a<>(new ObjectKey(uri), me.b(this.context, uri));
        }
        return null;
    }

    private boolean c(com.bumptech.glide.load.g gVar) {
        Long l = (Long) gVar.a(com.bumptech.glide.load.resource.bitmap.aa.aFL);
        return l != null && l.longValue() == -1;
    }

    @Override // def.od
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public boolean M(@NonNull Uri uri) {
        return md.j(uri);
    }

    /* compiled from: MediaStoreVideoThumbLoader.java */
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
            return new MediaStoreVideoThumbLoader(this.context);
        }
    }
}
