/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.oz
 * 原始类名 : DrawableResource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/oz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;

/* compiled from: DrawableResource.java */
/* loaded from: classes.dex */
public abstract class DrawableResource<T extends Drawable> implements com.bumptech.glide.load.engine.p, com.bumptech.glide.load.engine.t<T> {
    protected final T abq;

    public oz(T t) {
        this.abq = (T) rx.checkNotNull(t);
    }

    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    /* renamed from: zu, reason: merged with bridge method [inline-methods] */
    public final T get() {
        Drawable.ConstantState constantState = this.abq.getConstantState();
        if (constantState == null) {
            return this.abq;
        }
        return (T) constantState.newDrawable();
    }

    @Override // com.bumptech.glide.load.engine.p
    public void initialize() {
        if (this.abq instanceof BitmapDrawable) {
            ((BitmapDrawable) this.abq).getBitmap().prepareToDraw();
        } else if (this.abq instanceof GifDrawable) {
            ((pi) this.abq).zx().prepareToDraw();
        }
    }
}
