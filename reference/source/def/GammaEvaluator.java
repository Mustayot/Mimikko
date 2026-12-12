/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.dj
 * 原始类名 : GammaEvaluator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/dj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: GammaEvaluator.java */
/* loaded from: classes3.dex */
public class GammaEvaluator {
    private static float e(float f) {
        return f <= 0.0031308f ? f * 12.92f : (float) ((Math.pow(f, 0.4166666567325592d) * 1.0549999475479126d) - 0.054999999701976776d);
    }

    private static float f(float f) {
        return f <= 0.04045f ? f / 12.92f : (float) Math.pow((f + 0.055f) / 1.055f, 2.4000000953674316d);
    }

    public static int a(float f, int i, int i2) {
        float f2 = ((i >> 24) & 255) / 255.0f;
        float f3 = f(((i >> 16) & 255) / 255.0f);
        float f4 = f(((i >> 8) & 255) / 255.0f);
        float f5 = f((i & 255) / 255.0f);
        float f6 = f(((i2 >> 16) & 255) / 255.0f);
        float f7 = f2 + (((((i2 >> 24) & 255) / 255.0f) - f2) * f);
        float f8 = f4 + ((f(((i2 >> 8) & 255) / 255.0f) - f4) * f);
        float f9 = f5 + (f * (f((i2 & 255) / 255.0f) - f5));
        return (Math.round(e(f3 + ((f6 - f3) * f)) * 255.0f) << 16) | (Math.round(f7 * 255.0f) << 24) | (Math.round(e(f8) * 255.0f) << 8) | Math.round(e(f9) * 255.0f);
    }
}
