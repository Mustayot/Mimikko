/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ir
 * 原始类名 : DoubleUnaryOperator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ir.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: DoubleUnaryOperator.java */
@it
/* loaded from: classes3.dex */
public interface DoubleUnaryOperator {
    double applyAsDouble(double d);

    /* compiled from: DoubleUnaryOperator.java */
    public static class R {
        private a() {
        }

        public static ir vk() {
            return new DoubleUnaryOperator() { // from class: def.ir.a.1
                @Override // def.ir
                public double applyAsDouble(double d) {
                    return d;
                }
            };
        }
    }
}
