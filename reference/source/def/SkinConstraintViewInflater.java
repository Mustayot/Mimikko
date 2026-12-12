/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cls
 * 原始类名 : SkinConstraintViewInflater
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cls.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import skin.support.constraint.SkinCompatConstraintLayout;

/* compiled from: SkinConstraintViewInflater.java */
/* loaded from: classes3.dex */
public class SkinConstraintViewInflater implements skin.support.app.e {
    @Override // skin.support.app.e
    public View createView(Context context, String str, AttributeSet attributeSet) {
        if (((str.hashCode() == 1050766810 && str.equals("android.support.constraint.ConstraintLayout")) ? (char) 0 : (char) 65535) != 0) {
            return null;
        }
        return new SkinCompatConstraintLayout(context, attributeSet);
    }
}
