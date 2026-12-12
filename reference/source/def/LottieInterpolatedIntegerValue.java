/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ds
 * 原始类名 : LottieInterpolatedIntegerValue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ds.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.animation.Interpolator;

/* compiled from: LottieInterpolatedIntegerValue.java */
/* loaded from: classes3.dex */
public class LottieInterpolatedIntegerValue extends LottieInterpolatedValue<Integer> {
    public ds(Integer num, Integer num2) {
        super(num, num2);
    }

    public ds(Integer num, Integer num2, Interpolator interpolator) {
        super(num, num2, interpolator);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // def.du
    public Integer a(Integer num, Integer num2, float f) {
        return Integer.valueOf(dm.lerp(num.intValue(), num2.intValue(), f));
    }
}
