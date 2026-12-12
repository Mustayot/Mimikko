/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ban
 * 原始类名 : AccordionTransformer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ban.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.View;

/* compiled from: AccordionTransformer.java */
/* loaded from: classes3.dex */
public class AccordionTransformer extends BaseTransformer {
    int mHeight;

    public ban(int i) {
        this.mHeight = i;
    }

    @Override // def.bao
    protected void b(View view, float f) {
        float height;
        if (f < 0.0f) {
            height = 0.0f;
        } else {
            height = view.getHeight() > 0 ? view.getHeight() : this.mHeight;
        }
        view.setPivotY(height);
        view.setScaleY(f < 0.0f ? f + 1.0f : 1.0f - f);
    }
}
