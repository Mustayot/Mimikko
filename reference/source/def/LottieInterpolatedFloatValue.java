/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dr
 * 原始类名 : LottieInterpolatedFloatValue
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.view.animation.Interpolator;

/* compiled from: LottieInterpolatedFloatValue.java */
/* loaded from: classes3.dex */
public class LottieInterpolatedFloatValue extends LottieInterpolatedValue<Float> {
    public dr(Float f, Float f2) {
        super(f, f2);
    }

    public dr(Float f, Float f2, Interpolator interpolator) {
        super(f, f2, interpolator);
    }

    /* JADX INFO: Access modifiers changed from: package-private */
    @Override // def.du
    public Float a(Float f, Float f2, float f3) {
        return Float.valueOf(dm.lerp(f.floatValue(), f2.floatValue(), f3));
    }
}
