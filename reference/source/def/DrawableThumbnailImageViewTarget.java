/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qo
 * 原始类名 : DrawableThumbnailImageViewTarget
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import android.widget.ImageView;

/* compiled from: DrawableThumbnailImageViewTarget.java */
/* loaded from: classes.dex */
public class DrawableThumbnailImageViewTarget extends ThumbnailImageViewTarget<Drawable> {
    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.qx
    /* renamed from: r, reason: merged with bridge method [inline-methods] */
    public Drawable R(Drawable drawable) {
        return drawable;
    }

    public qo(ImageView imageView) {
        super(imageView);
    }

    @Deprecated
    public qo(ImageView imageView, boolean z) {
        super(imageView, z);
    }
}
