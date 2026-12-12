/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ic
 * 原始类名 : BiConsumer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ic.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: BiConsumer.java */
@it
/* loaded from: classes3.dex */
public interface BiConsumer<T, U> {
    void accept(T t, U u);

    /* compiled from: BiConsumer.java */
    public static class R {
        private a() {
        }

        public static <T, U> ic<T, U> a(final ic<? super T, ? super U> icVar, final ic<? super T, ? super U> icVar2) {
            return new BiConsumer<T, U>() { // from class: def.ic.a.1
                @Override // def.ic
                public void accept(T t, U u) {
                    ic.this.accept(t, u);
                    icVar2.accept(t, u);
                }
            };
        }
    }
}
