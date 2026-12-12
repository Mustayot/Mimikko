/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.js
 * 原始类名 : Supplier
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/js.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Supplier.java */
@it
/* loaded from: classes3.dex */
public interface Supplier<T> {
    T get();

    /* compiled from: Supplier.java */
    public static class R {
        private a() {
        }

        public static <T> js<T> b(ki<? extends T, Throwable> kiVar) {
            return a(kiVar, null);
        }

        public static <T> js<T> a(final ki<? extends T, Throwable> kiVar, final T t) {
            return new Supplier<T>() { // from class: def.js.a.1
                @Override // def.js
                public T get() {
                    try {
                        return (T) ki.this.get();
                    } catch (Throwable unused) {
                        return (T) t;
                    }
                }
            };
        }
    }
}
