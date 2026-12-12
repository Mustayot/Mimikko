/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.is
 * 原始类名 : Function
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/is.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Function.java */
@it
/* loaded from: classes3.dex */
public interface Function<T, R> {
    R apply(T t);

    /* compiled from: Function.java */
    public static class R {
        private a() {
        }

        public static <V, T, R> is<V, R> b(is<? super T, ? extends R> isVar, is<? super V, ? extends T> isVar2) {
            return c(isVar2, isVar);
        }

        public static <T, R, V> is<T, V> c(final is<? super T, ? extends R> isVar, final is<? super R, ? extends V> isVar2) {
            return new Function<T, V>() { // from class: def.is.a.1
                /* JADX WARN: Multi-variable type inference failed */
                @Override // def.is
                public V apply(T t) {
                    return (V) is.this.apply(isVar.apply(t));
                }
            };
        }

        public static <T, R> is<T, R> c(jy<? super T, ? extends R, Throwable> jyVar) {
            return a(jyVar, null);
        }

        public static <T, R> is<T, R> a(final jy<? super T, ? extends R, Throwable> jyVar, final R r) {
            return new Function<T, R>() { // from class: def.is.a.2
                @Override // def.is
                public R apply(T t) {
                    try {
                        return (R) jy.this.apply(t);
                    } catch (Throwable unused) {
                        return (R) r;
                    }
                }
            };
        }
    }
}
