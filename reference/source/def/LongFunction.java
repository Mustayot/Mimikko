/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ji
 * 原始类名 : LongFunction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ji.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: LongFunction.java */
@it
/* loaded from: classes3.dex */
public interface LongFunction<R> {
    R apply(long j);

    /* compiled from: LongFunction.java */
    public static class R {
        private a() {
        }

        public static <R> ji<R> a(ke<? extends R, Throwable> keVar) {
            return a(keVar, null);
        }

        public static <R> ji<R> a(final ke<? extends R, Throwable> keVar, final R r) {
            return new LongFunction<R>() { // from class: def.ji.a.1
                @Override // def.ji
                public R apply(long j) {
                    try {
                        return (R) ke.this.apply(j);
                    } catch (Throwable unused) {
                        return (R) r;
                    }
                }
            };
        }
    }
}
