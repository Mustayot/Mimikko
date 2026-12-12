/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.in
 * 原始类名 : DoublePredicate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/in.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: DoublePredicate.java */
@it
/* loaded from: classes3.dex */
public interface DoublePredicate {
    boolean test(double d);

    /* compiled from: DoublePredicate.java */
    public static class R {
        private a() {
        }

        public static in a(final in inVar, final in inVar2) {
            return new DoublePredicate() { // from class: def.in.a.1
                @Override // def.in
                public boolean test(double d) {
                    return in.this.test(d) && inVar2.test(d);
                }
            };
        }

        public static in b(final in inVar, final in inVar2) {
            return new DoublePredicate() { // from class: def.in.a.2
                @Override // def.in
                public boolean test(double d) {
                    return in.this.test(d) || inVar2.test(d);
                }
            };
        }

        public static in c(final in inVar, final in inVar2) {
            return new DoublePredicate() { // from class: def.in.a.3
                @Override // def.in
                public boolean test(double d) {
                    return inVar2.test(d) ^ in.this.test(d);
                }
            };
        }

        public static in k(final in inVar) {
            return new DoublePredicate() { // from class: def.in.a.4
                @Override // def.in
                public boolean test(double d) {
                    return !in.this.test(d);
                }
            };
        }

        public static in a(jw<Throwable> jwVar) {
            return a(jwVar, false);
        }

        public static in a(final jw<Throwable> jwVar, final boolean z) {
            return new DoublePredicate() { // from class: def.in.a.5
                @Override // def.in
                public boolean test(double d) {
                    try {
                        return jw.this.test(d);
                    } catch (Throwable unused) {
                        return z;
                    }
                }
            };
        }
    }
}
