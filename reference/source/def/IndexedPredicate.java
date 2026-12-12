/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ix
 * 原始类名 : IndexedPredicate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ix.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: IndexedPredicate.java */
@it
/* loaded from: classes3.dex */
public interface IndexedPredicate<T> {
    boolean e(int i, T t);

    /* compiled from: IndexedPredicate.java */
    public static class R {
        private a() {
        }

        public static <T> ix<T> l(final jr<? super T> jrVar) {
            hu.requireNonNull(jrVar);
            return new IndexedPredicate<T>() { // from class: def.ix.a.1
                @Override // def.ix
                public boolean e(int i, T t) {
                    return jr.this.test(t);
                }
            };
        }
    }
}
