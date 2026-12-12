/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.jr
 * 原始类名 : Predicate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/jr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Predicate.java */
@it
/* loaded from: classes3.dex */
public interface Predicate<T> {
    boolean test(T t);

    /* compiled from: Predicate.java */
    public static class R {
        private a() {
        }

        public static <T> jr<T> a(final jr<? super T> jrVar, final jr<? super T> jrVar2) {
            return new Predicate<T>() { // from class: def.jr.a.1
                @Override // def.jr
                public boolean test(T t) {
                    return jr.this.test(t) && jrVar2.test(t);
                }
            };
        }

        public static <T> jr<T> b(final jr<? super T> jrVar, final jr<? super T> jrVar2) {
            return new Predicate<T>() { // from class: def.jr.a.2
                @Override // def.jr
                public boolean test(T t) {
                    return jr.this.test(t) || jrVar2.test(t);
                }
            };
        }

        public static <T> jr<T> c(final jr<? super T> jrVar, final jr<? super T> jrVar2) {
            return new Predicate<T>() { // from class: def.jr.a.3
                @Override // def.jr
                public boolean test(T t) {
                    return jrVar2.test(t) ^ jr.this.test(t);
                }
            };
        }

        public static <T> jr<T> m(final jr<? super T> jrVar) {
            return new Predicate<T>() { // from class: def.jr.a.4
                @Override // def.jr
                public boolean test(T t) {
                    return !jr.this.test(t);
                }
            };
        }

        public static <T> jr<T> vn() {
            return new Predicate<T>() { // from class: def.jr.a.5
                @Override // def.jr
                public boolean test(T t) {
                    return t != null;
                }
            };
        }

        public static <T> jr<T> a(kh<? super T, Throwable> khVar) {
            return a((kh) khVar, false);
        }

        public static <T> jr<T> a(final kh<? super T, Throwable> khVar, final boolean z) {
            return new Predicate<T>() { // from class: def.jr.a.6
                @Override // def.jr
                public boolean test(T t) {
                    try {
                        return kh.this.test(t);
                    } catch (Throwable unused) {
                        return z;
                    }
                }
            };
        }
    }
}
