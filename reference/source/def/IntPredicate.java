/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.jb
 * 原始类名 : IntPredicate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/jb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: IntPredicate.java */
@it
/* loaded from: classes3.dex */
public interface IntPredicate {
    boolean test(int i);

    /* compiled from: IntPredicate.java */
    public static class R {
        private a() {
        }

        public static jb a(final jb jbVar, final jb jbVar2) {
            return new IntPredicate() { // from class: def.jb.a.1
                @Override // def.jb
                public boolean test(int i) {
                    return jb.this.test(i) && jbVar2.test(i);
                }
            };
        }

        public static jb b(final jb jbVar, final jb jbVar2) {
            return new IntPredicate() { // from class: def.jb.a.2
                @Override // def.jb
                public boolean test(int i) {
                    return jb.this.test(i) || jbVar2.test(i);
                }
            };
        }

        public static jb c(final jb jbVar, final jb jbVar2) {
            return new IntPredicate() { // from class: def.jb.a.3
                @Override // def.jb
                public boolean test(int i) {
                    return jbVar2.test(i) ^ jb.this.test(i);
                }
            };
        }

        public static jb k(final jb jbVar) {
            return new IntPredicate() { // from class: def.jb.a.4
                @Override // def.jb
                public boolean test(int i) {
                    return !jb.this.test(i);
                }
            };
        }

        public static jb a(kb<Throwable> kbVar) {
            return a(kbVar, false);
        }

        public static jb a(final kb<Throwable> kbVar, final boolean z) {
            return new IntPredicate() { // from class: def.jb.a.5
                @Override // def.jb
                public boolean test(int i) {
                    try {
                        return kb.this.test(i);
                    } catch (Throwable unused) {
                        return z;
                    }
                }
            };
        }
    }
}
