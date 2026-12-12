/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.iz
 * 原始类名 : IntConsumer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/iz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: IntConsumer.java */
@it
/* loaded from: classes3.dex */
public interface IntConsumer {
    void accept(int i);

    /* compiled from: IntConsumer.java */
    public static class R {
        private a() {
        }

        public static iz a(final iz izVar, final iz izVar2) {
            return new IntConsumer() { // from class: def.iz.a.1
                @Override // def.iz
                public void accept(int i) {
                    iz.this.accept(i);
                    izVar2.accept(i);
                }
            };
        }

        public static iz a(jz<Throwable> jzVar) {
            return a(jzVar, (iz) null);
        }

        public static iz a(final jz<Throwable> jzVar, final iz izVar) {
            return new IntConsumer() { // from class: def.iz.a.2
                @Override // def.iz
                public void accept(int i) {
                    try {
                        jz.this.accept(i);
                    } catch (Throwable unused) {
                        if (izVar != null) {
                            izVar.accept(i);
                        }
                    }
                }
            };
        }
    }
}
