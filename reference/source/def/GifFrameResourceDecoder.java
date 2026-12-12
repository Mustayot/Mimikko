/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pn
 * 原始类名 : GifFrameResourceDecoder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;

/* compiled from: GifFrameResourceDecoder.java */
/* loaded from: classes.dex */
public final class GifFrameResourceDecoder implements com.bumptech.glide.load.h<li, Bitmap> {
    private final ml auo;

    @Override // com.bumptech.glide.load.h
    public boolean a(@NonNull li liVar, @NonNull com.bumptech.glide.load.g gVar) {
        return true;
    }

    public pn(ml mlVar) {
        this.auo = mlVar;
    }

    @Override // com.bumptech.glide.load.h
    public com.bumptech.glide.load.engine.t<Bitmap> a(@NonNull li liVar, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return com.bumptech.glide.load.resource.bitmap.f.a(liVar.wE(), this.auo);
    }
}
