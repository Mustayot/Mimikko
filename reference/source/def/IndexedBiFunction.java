/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.iu
 * 原始类名 : IndexedBiFunction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/iu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: IndexedBiFunction.java */
@it
/* loaded from: classes3.dex */
public interface IndexedBiFunction<T, U, R> {
    R a(int i, T t, U u);

    /* compiled from: IndexedBiFunction.java */
    public static class R {
        private a() {
        }

        public static <T, U, R> iu<T, U, R> d(final id<? super T, ? super U, ? extends R> idVar) {
            hu.requireNonNull(idVar);
            return new IndexedBiFunction<T, U, R>() { // from class: def.iu.a.1
                @Override // def.iu
                public R a(int i, T t, U u) {
                    return (R) id.this.apply(t, u);
                }
            };
        }
    }
}
