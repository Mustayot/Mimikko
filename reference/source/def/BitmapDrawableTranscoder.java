/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pr
 * 原始类名 : BitmapDrawableTranscoder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;

/* compiled from: BitmapDrawableTranscoder.java */
/* loaded from: classes.dex */
public class BitmapDrawableTranscoder implements ResourceTranscoder<Bitmap, BitmapDrawable> {
    private final Resources aEf;

    public pr(@NonNull Context context) {
        this(context.getResources());
    }

    @Deprecated
    public pr(@NonNull Resources resources, ml mlVar) {
        this(resources);
    }

    public pr(@NonNull Resources resources) {
        this.aEf = (Resources) rx.checkNotNull(resources);
    }

    @Override // def.pu
    @Nullable
    public com.bumptech.glide.load.engine.t<BitmapDrawable> a(@NonNull com.bumptech.glide.load.engine.t<Bitmap> tVar, @NonNull com.bumptech.glide.load.g gVar) {
        return com.bumptech.glide.load.resource.bitmap.s.a(this.aEf, tVar);
    }
}
