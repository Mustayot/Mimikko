/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qx
 * 原始类名 : ThumbnailImageViewTarget
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;
import android.view.ViewGroup;
import android.widget.ImageView;

/* compiled from: ThumbnailImageViewTarget.java */
/* loaded from: classes.dex */
public abstract class ThumbnailImageViewTarget<T> extends ImageViewTarget<T> {
    protected abstract Drawable R(T t);

    public qx(ImageView imageView) {
        super(imageView);
    }

    @Deprecated
    public qx(ImageView imageView, boolean z) {
        super(imageView, z);
    }

    @Override // def.qq
    protected void Q(@Nullable T t) {
        ViewGroup.LayoutParams layoutParams = ((ImageView) this.view).getLayoutParams();
        Drawable R = R(t);
        if (layoutParams != null && layoutParams.width > 0 && layoutParams.height > 0) {
            R = new FixedSizeDrawable(R, layoutParams.width, layoutParams.height);
        }
        ((ImageView) this.view).setImageDrawable(R);
    }
}
