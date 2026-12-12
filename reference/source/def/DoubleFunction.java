/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.im
 * 原始类名 : DoubleFunction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/im.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: DoubleFunction.java */
@it
/* loaded from: classes3.dex */
public interface DoubleFunction<R> {
    R apply(double d);

    /* compiled from: DoubleFunction.java */
    public static class R {
        private a() {
        }

        public static <R> im<R> a(jv<? extends R, Throwable> jvVar) {
            return a(jvVar, null);
        }

        public static <R> im<R> a(final jv<? extends R, Throwable> jvVar, final R r) {
            return new DoubleFunction<R>() { // from class: def.im.a.1
                @Override // def.im
                public R apply(double d) {
                    try {
                        return (R) jv.this.apply(d);
                    } catch (Throwable unused) {
                        return (R) r;
                    }
                }
            };
        }
    }
}
