/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ps
 * 原始类名 : DrawableBytesTranscoder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ps.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: DrawableBytesTranscoder.java */
/* loaded from: classes.dex */
public final class DrawableBytesTranscoder implements ResourceTranscoder<Drawable, byte[]> {
    private final pu<Bitmap, byte[]> aGE;
    private final pu<pi, byte[]> aGF;
    private final ml auo;

    /* JADX WARN: Multi-variable type inference failed */
    @NonNull
    private static com.bumptech.glide.load.engine.t<pi> l(@NonNull com.bumptech.glide.load.engine.t<Drawable> tVar) {
        return tVar;
    }

    public ps(@NonNull ml mlVar, @NonNull pu<Bitmap, byte[]> puVar, @NonNull pu<pi, byte[]> puVar2) {
        this.auo = mlVar;
        this.aGE = puVar;
        this.aGF = puVar2;
    }

    @Override // def.pu
    @Nullable
    public com.bumptech.glide.load.engine.t<byte[]> a(@NonNull com.bumptech.glide.load.engine.t<Drawable> tVar, @NonNull com.bumptech.glide.load.g gVar) {
        Drawable drawable = tVar.get();
        if (drawable instanceof BitmapDrawable) {
            return this.aGE.a(com.bumptech.glide.load.resource.bitmap.f.a(((BitmapDrawable) drawable).getBitmap(), this.auo), gVar);
        }
        if (drawable instanceof GifDrawable) {
            return this.aGF.a(l(tVar), gVar);
        }
        return null;
    }
}
