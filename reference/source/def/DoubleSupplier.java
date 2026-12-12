/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.io
 * 原始类名 : DoubleSupplier
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/io.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: DoubleSupplier.java */
@it
/* loaded from: classes3.dex */
public interface DoubleSupplier {
    double getAsDouble();

    /* compiled from: DoubleSupplier.java */
    public static class R {
        private a() {
        }

        public static io a(jx<Throwable> jxVar) {
            return a(jxVar, 0.0d);
        }

        public static io a(final jx<Throwable> jxVar, final double d) {
            return new DoubleSupplier() { // from class: def.io.a.1
                @Override // def.io
                public double getAsDouble() {
                    try {
                        return jx.this.getAsDouble();
                    } catch (Throwable unused) {
                        return d;
                    }
                }
            };
        }
    }
}
