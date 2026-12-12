/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.jj
 * 原始类名 : LongPredicate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/jj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: LongPredicate.java */
@it
/* loaded from: classes3.dex */
public interface LongPredicate {
    boolean test(long j);

    /* compiled from: LongPredicate.java */
    public static class R {
        private a() {
        }

        public static jj a(final jj jjVar, final jj jjVar2) {
            return new LongPredicate() { // from class: def.jj.a.1
                @Override // def.jj
                public boolean test(long j) {
                    return jj.this.test(j) && jjVar2.test(j);
                }
            };
        }

        public static jj b(final jj jjVar, final jj jjVar2) {
            return new LongPredicate() { // from class: def.jj.a.2
                @Override // def.jj
                public boolean test(long j) {
                    return jj.this.test(j) || jjVar2.test(j);
                }
            };
        }

        public static jj c(final jj jjVar, final jj jjVar2) {
            return new LongPredicate() { // from class: def.jj.a.3
                @Override // def.jj
                public boolean test(long j) {
                    return jjVar2.test(j) ^ jj.this.test(j);
                }
            };
        }

        public static jj k(final jj jjVar) {
            return new LongPredicate() { // from class: def.jj.a.4
                @Override // def.jj
                public boolean test(long j) {
                    return !jj.this.test(j);
                }
            };
        }

        public static jj a(kf<Throwable> kfVar) {
            return a(kfVar, false);
        }

        public static jj a(final kf<Throwable> kfVar, final boolean z) {
            return new LongPredicate() { // from class: def.jj.a.5
                @Override // def.jj
                public boolean test(long j) {
                    try {
                        return kf.this.test(j);
                    } catch (Throwable unused) {
                        return z;
                    }
                }
            };
        }
    }
}
