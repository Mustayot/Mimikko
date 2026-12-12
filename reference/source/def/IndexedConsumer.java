/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.iv
 * 原始类名 : IndexedConsumer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/iv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: IndexedConsumer.java */
@it
/* loaded from: classes3.dex */
public interface IndexedConsumer<T> {
    void d(int i, T t);

    /* compiled from: IndexedConsumer.java */
    public static class R {
        private a() {
        }

        public static <T> iv<T> g(final ij<? super T> ijVar) {
            hu.requireNonNull(ijVar);
            return new IndexedConsumer<T>() { // from class: def.iv.a.1
                @Override // def.iv
                public void d(int i, T t) {
                    ij.this.accept(t);
                }
            };
        }

        public static <T> iv<T> a(final iz izVar, final ij<? super T> ijVar) {
            return new IndexedConsumer<T>() { // from class: def.iv.a.2
                @Override // def.iv
                public void d(int i, T t) {
                    if (iz.this != null) {
                        iz.this.accept(i);
                    }
                    if (ijVar != null) {
                        ijVar.accept(t);
                    }
                }
            };
        }
    }
}
