/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ij
 * 原始类名 : Consumer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ij.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Consumer.java */
@it
/* loaded from: classes3.dex */
public interface Consumer<T> {
    void accept(T t);

    /* compiled from: Consumer.java */
    public static class R {
        private a() {
        }

        public static <T> ij<T> a(final ij<? super T> ijVar, final ij<? super T> ijVar2) {
            return new Consumer<T>() { // from class: def.ij.a.1
                @Override // def.ij
                public void accept(T t) {
                    ij.this.accept(t);
                    ijVar2.accept(t);
                }
            };
        }

        public static <T> ij<T> a(jt<? super T, Throwable> jtVar) {
            return a(jtVar, (ij) null);
        }

        public static <T> ij<T> a(final jt<? super T, Throwable> jtVar, final ij<? super T> ijVar) {
            return new Consumer<T>() { // from class: def.ij.a.2
                @Override // def.ij
                public void accept(T t) {
                    hu.requireNonNull(jt.this);
                    try {
                        jt.this.accept(t);
                    } catch (Throwable unused) {
                        if (ijVar != null) {
                            ijVar.accept(t);
                        }
                    }
                }
            };
        }
    }
}
