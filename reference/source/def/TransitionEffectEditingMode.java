/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azx
 * 原始类名 : TransitionEffectEditingMode
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.view.ViewGroup;
import com.tencent.bugly.beta.tinker.TinkerReport;

/* compiled from: TransitionEffectEditingMode.java */
/* loaded from: classes3.dex */
public class TransitionEffectEditingMode extends TransitionEffect {
    private static final float cui = -0.025f;

    @Override // def.azt
    public float amG() {
        return 0.0f;
    }

    @Override // def.azt
    public int amH() {
        return TinkerReport.KEY_APPLIED_VERSION_CHECK;
    }

    @Override // def.azt
    public void a(float f, View view) {
        if (Math.abs(f) > 1.0799999f) {
            bu(view);
            return;
        }
        if (this.cuh == null) {
            bv(view);
        }
        float measuredWidth = view.getMeasuredWidth();
        float measuredHeight = view.getMeasuredHeight();
        float f2 = 0.03999999f * measuredWidth;
        float f3 = f2 * 2.0f * f;
        float f4 = cui * measuredHeight;
        view.setAlpha(1.0f);
        view.setTranslationX(f > 0.0f ? f3 - f2 : f3 + f2);
        view.setTranslationY(f4);
        view.setScaleX(0.92f);
        view.setScaleY(0.92f);
        if (f <= 0.0f) {
            measuredWidth = 0.0f;
        }
        view.setPivotX(measuredWidth);
        view.setPivotY(measuredHeight / 2.0f);
        view.setRotation(0.0f);
        view.setRotationX(0.0f);
        view.setRotationY(0.0f);
        view.setCameraDistance(bae.cuw);
    }

    @Override // def.azt
    protected void bv(View view) {
        float measuredWidth = view.getMeasuredWidth();
        float measuredHeight = view.getMeasuredHeight();
        view.setTranslationY(cui * measuredHeight);
        view.setTranslationX(0.0f);
        view.setPivotX(measuredWidth / 2.0f);
        view.setPivotY(measuredHeight / 2.0f);
        view.setScaleX(0.92f);
        view.setScaleY(0.92f);
        view.setRotationX(0.0f);
        view.setRotationY(0.0f);
        view.setCameraDistance(bae.cuw);
    }

    @Override // def.azt
    public void a(View view, ViewGroup viewGroup) {
        bu(view);
    }
}
