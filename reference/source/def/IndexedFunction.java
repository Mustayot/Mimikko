/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.iw
 * 原始类名 : IndexedFunction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/iw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: IndexedFunction.java */
@it
/* loaded from: classes3.dex */
public interface IndexedFunction<T, R> {
    R c(int i, T t);

    /* compiled from: IndexedFunction.java */
    public static class R {
        private a() {
        }

        public static <T, R> iw<T, R> s(final is<? super T, ? extends R> isVar) {
            hu.requireNonNull(isVar);
            return new IndexedFunction<T, R>() { // from class: def.iw.a.1
                @Override // def.iw
                public R c(int i, T t) {
                    return (R) is.this.apply(t);
                }
            };
        }
    }
}
