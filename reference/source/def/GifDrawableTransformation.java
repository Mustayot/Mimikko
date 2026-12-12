/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pl
 * 原始类名 : GifDrawableTransformation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import java.security.MessageDigest;

/* compiled from: GifDrawableTransformation.java */
/* loaded from: classes.dex */
public class GifDrawableTransformation implements com.bumptech.glide.load.j<pi> {
    private final com.bumptech.glide.load.j<Bitmap> aEr;

    public pl(com.bumptech.glide.load.j<Bitmap> jVar) {
        this.aEr = (com.bumptech.glide.load.j) rx.checkNotNull(jVar);
    }

    @Override // com.bumptech.glide.load.j
    @NonNull
    public com.bumptech.glide.load.engine.t<pi> a(@NonNull Context context, @NonNull com.bumptech.glide.load.engine.t<pi> tVar, int i, int i2) {
        pi piVar = tVar.get();
        com.bumptech.glide.load.engine.t<Bitmap> fVar = new com.bumptech.glide.load.resource.bitmap.f(piVar.zx(), com.bumptech.glide.d.aZ(context).vH());
        com.bumptech.glide.load.engine.t<Bitmap> a = this.aEr.a(context, fVar, i, i2);
        if (!fVar.equals(a)) {
            fVar.recycle();
        }
        piVar.a(this.aEr, a.get());
        return tVar;
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        if (obj instanceof GifDrawableTransformation) {
            return this.aEr.equals(((pl) obj).aEr);
        }
        return false;
    }

    @Override // com.bumptech.glide.load.d
    public int hashCode() {
        return this.aEr.hashCode();
    }

    @Override // com.bumptech.glide.load.d
    public void a(@NonNull MessageDigest messageDigest) {
        this.aEr.a(messageDigest);
    }
}
