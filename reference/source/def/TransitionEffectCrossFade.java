/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azv
 * 原始类名 : TransitionEffectCrossFade
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;
import android.view.ViewGroup;

/* compiled from: TransitionEffectCrossFade.java */
/* loaded from: classes3.dex */
public class TransitionEffectCrossFade extends TransitionEffect {
    @Override // def.azt
    public float amG() {
        return 0.0f;
    }

    @Override // def.azt
    public int amH() {
        return 400;
    }

    @Override // def.azt
    public boolean amI() {
        return true;
    }

    @Override // def.azt
    public void a(float f, View view) {
        if (Math.abs(f) > 1.0f) {
            bu(view);
            return;
        }
        if (this.cuh == null) {
            bv(view);
        }
        view.setAlpha(((1.0f - Math.abs(f)) * 0.7f) + 0.3f);
    }

    @Override // def.azt
    public void a(View view, ViewGroup viewGroup) {
        super.bu(view);
    }
}
