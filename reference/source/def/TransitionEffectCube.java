/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azw
 * 原始类名 : TransitionEffectCube
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.view.ViewGroup;

/* compiled from: TransitionEffectCube.java */
/* loaded from: classes3.dex */
public class TransitionEffectCube extends TransitionEffect {
    @Override // def.azt
    public float amG() {
        return 0.0f;
    }

    @Override // def.azt
    public int amH() {
        return 400;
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
        view.setAlpha(1.0f);
        view.setTranslationY(translationY + ((pivotY - measuredHeight) * (1.0f - scaleY)));
        if (f < 0.0f) {
            measuredWidth = 0.0f;
        }
        view.setPivotX(measuredWidth);
        view.setPivotY(measuredHeight);
        view.setRotation(0.0f);
        view.setRotationX(0.0f);
        view.setRotationY(f * (-90.0f));
        view.setCameraDistance(bae.cux);
    }

    @Override // def.azt
    public void a(View view, ViewGroup viewGroup) {
        super.bu(view);
    }
}
