/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azt
 * 原始类名 : TransitionEffect
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.view.ViewGroup;

/* compiled from: TransitionEffect.java */
/* loaded from: classes3.dex */
public abstract class TransitionEffect {
    public azt cuh = null;

    public abstract void a(float f, View view);

    public abstract void a(View view, ViewGroup viewGroup);

    public abstract float amG();

    public abstract int amH();

    public boolean amI() {
        return false;
    }

    protected void bu(View view) {
        if (this.cuh == null || this.cuh == this) {
            bv(view);
        } else {
            this.cuh.bu(view);
        }
    }

    protected void bv(View view) {
        view.setPivotX(0.0f);
        view.setPivotY(0.0f);
        view.setTranslationX(0.0f);
        view.setTranslationY(0.0f);
        view.setScaleX(1.0f);
        view.setScaleY(1.0f);
        view.setRotation(0.0f);
        view.setRotationX(0.0f);
        view.setRotationY(0.0f);
        view.setAlpha(1.0f);
    }
}
