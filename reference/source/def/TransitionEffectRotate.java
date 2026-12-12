/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bac
 * 原始类名 : TransitionEffectRotate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bac.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.view.ViewGroup;

/* compiled from: TransitionEffectRotate.java */
/* loaded from: classes3.dex */
public class TransitionEffectRotate extends TransitionEffect {
    @Override // def.azt
    public float amG() {
        return 1.3f;
    }

    @Override // def.azt
    public int amH() {
        return 330;
    }

    @Override // def.azt
    public void a(float f, View view) {
        if (f == 0.0f || Math.abs(f) > 1.0f) {
            bu(view);
            return;
        }
        if (this.cuh == null) {
            bv(view);
        }
        float measuredWidth = view.getMeasuredWidth();
        float measuredHeight = view.getMeasuredHeight() / 2.0f;
        float scaleY = view.getScaleY();
        float translationY = view.getTranslationY();
        float pivotY = view.getPivotY();
        view.setAlpha(1.0f - Math.abs(f));
        view.setTranslationY(translationY + ((pivotY - measuredHeight) * (1.0f - scaleY)));
        view.setTranslationX(measuredWidth * f);
        view.setPivotX(measuredWidth / 2.0f);
        view.setPivotY(measuredHeight);
        view.setRotation(0.0f);
        view.setRotationX(0.0f);
        view.setRotationY((-f) * 90.0f);
        view.setCameraDistance(bae.cux);
    }

    @Override // def.azt
    public void a(View view, ViewGroup viewGroup) {
        super.bu(view);
    }
}
