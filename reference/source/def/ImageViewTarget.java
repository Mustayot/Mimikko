/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qq
 * 原始类名 : ImageViewTarget
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.widget.ImageView;
import def.Transition;

/* compiled from: ImageViewTarget.java */
/* loaded from: classes.dex */
public abstract class ImageViewTarget<Z> extends ViewTarget<ImageView, Z> implements Transition.a {

    @Nullable
    private Animatable aIT;

    protected abstract void Q(@Nullable Z z);

    public qq(ImageView imageView) {
        super(imageView);
    }

    @Deprecated
    public qq(ImageView imageView, boolean z) {
        super(imageView, z);
    }

    @Override // def.re.a
    @Nullable
    public Drawable Bm() {
        return ((ImageView) this.view).getDrawable();
    }

    @Override // def.re.a
    public void setDrawable(Drawable drawable) {
        ((ImageView) this.view).setImageDrawable(drawable);
    }

    @Override // def.qy, def.qk, def.qw
    public void j(@Nullable Drawable drawable) {
        super.j(drawable);
        S(null);
        setDrawable(drawable);
    }

    @Override // def.qk, def.qw
    public void k(@Nullable Drawable drawable) {
        super.k(drawable);
        S(null);
        setDrawable(drawable);
    }

    @Override // def.qy, def.qk, def.qw
    public void i(@Nullable Drawable drawable) {
        super.i(drawable);
        if (this.aIT != null) {
            this.aIT.stop();
        }
        S(null);
        setDrawable(drawable);
    }

    @Override // def.qw
    public void a(@NonNull Z z, @Nullable re<? super Z> reVar) {
        if (reVar == null || !reVar.a(z, this)) {
            S(z);
        } else {
            T(z);
        }
    }

    @Override // def.qk, com.bumptech.glide.manager.i
    public void onStart() {
        if (this.aIT != null) {
            this.aIT.start();
        }
    }

    @Override // def.qk, com.bumptech.glide.manager.i
    public void onStop() {
        if (this.aIT != null) {
            this.aIT.stop();
        }
    }

    private void S(@Nullable Z z) {
        Q(z);
        T(z);
    }

    private void T(@Nullable Z z) {
        if (z instanceof Animatable) {
            this.aIT = (Animatable) z;
            this.aIT.start();
        } else {
            this.aIT = null;
        }
    }
}
