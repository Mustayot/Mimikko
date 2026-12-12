/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.id
 * 原始类名 : BiFunction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/id.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: BiFunction.java */
@it
/* loaded from: classes3.dex */
public interface BiFunction<T, U, R> {
    R apply(T t, U u);

    /* compiled from: BiFunction.java */
    public static class R {
        private a() {
        }

        public static <T, U, R, V> id<T, U, V> a(final id<? super T, ? super U, ? extends R> idVar, final is<? super R, ? extends V> isVar) {
            return new BiFunction<T, U, V>() { // from class: def.id.a.1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // def.id
                public V apply(T t, U u) {
                    return (V) is.this.apply(idVar.apply(t, u));
                }
            };
        }

        public static <T, U, R> id<U, T, R> c(final id<? super T, ? super U, ? extends R> idVar) {
            hu.requireNonNull(idVar);
            return new BiFunction<U, T, R>() { // from class: def.id.a.2
                @Override // def.id
                public R apply(U u, T t) {
                    return (R) id.this.apply(t, u);
                }
            };
        }
    }
}
