/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pd
 * 原始类名 : UnitDrawableDecoder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: UnitDrawableDecoder.java */
/* loaded from: classes.dex */
public class UnitDrawableDecoder implements com.bumptech.glide.load.h<Drawable, Drawable> {
    @Override // com.bumptech.glide.load.h
    public boolean a(@NonNull Drawable drawable, @NonNull com.bumptech.glide.load.g gVar) {
        return true;
    }

    @Override // com.bumptech.glide.load.h
    @Nullable
    public com.bumptech.glide.load.engine.t<Drawable> a(@NonNull Drawable drawable, int i, int i2, @NonNull com.bumptech.glide.load.g gVar) {
        return pb.h(drawable);
    }
}
