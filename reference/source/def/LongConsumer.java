/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.jh
 * 原始类名 : LongConsumer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/jh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: LongConsumer.java */
@it
/* loaded from: classes3.dex */
public interface LongConsumer {
    void accept(long j);

    /* compiled from: LongConsumer.java */
    public static class R {
        private a() {
        }

        public static jh a(final jh jhVar, final jh jhVar2) {
            return new LongConsumer() { // from class: def.jh.a.1
                @Override // def.jh
                public void accept(long j) {
                    jh.this.accept(j);
                    jhVar2.accept(j);
                }
            };
        }

        public static jh a(kd<Throwable> kdVar) {
            return a(kdVar, (jh) null);
        }

        public static jh a(final kd<Throwable> kdVar, final jh jhVar) {
            return new LongConsumer() { // from class: def.jh.a.2
                @Override // def.jh
                public void accept(long j) {
                    try {
                        kd.this.accept(j);
                    } catch (Throwable unused) {
                        if (jhVar != null) {
                            jhVar.accept(j);
                        }
                    }
                }
            };
        }
    }
}
