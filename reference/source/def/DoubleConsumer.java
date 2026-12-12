/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.il
 * 原始类名 : DoubleConsumer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/il.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: DoubleConsumer.java */
@it
/* loaded from: classes3.dex */
public interface DoubleConsumer {
    void accept(double d);

    /* compiled from: DoubleConsumer.java */
    public static class R {
        private a() {
        }

        public static il a(final il ilVar, final il ilVar2) {
            return new DoubleConsumer() { // from class: def.il.a.1
                @Override // def.il
                public void accept(double d) {
                    il.this.accept(d);
                    ilVar2.accept(d);
                }
            };
        }

        public static il a(ju<Throwable> juVar) {
            return a(juVar, (il) null);
        }

        public static il a(final ju<Throwable> juVar, final il ilVar) {
            return new DoubleConsumer() { // from class: def.il.a.2
                @Override // def.il
                public void accept(double d) {
                    try {
                        ju.this.accept(d);
                    } catch (Throwable unused) {
                        if (ilVar != null) {
                            ilVar.accept(d);
                        }
                    }
                }
            };
        }
    }
}
