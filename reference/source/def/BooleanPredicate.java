/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ih
 * 原始类名 : BooleanPredicate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ih.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: BooleanPredicate.java */
@it
/* loaded from: classes3.dex */
public interface BooleanPredicate {
    boolean bb(boolean z);

    /* compiled from: BooleanPredicate.java */
    public static class R {
        private a() {
        }

        public static ih vj() {
            return new BooleanPredicate() { // from class: def.ih.a.1
                @Override // def.ih
                public boolean bb(boolean z) {
                    return z;
                }
            };
        }

        public static ih a(final ih ihVar, final ih ihVar2) {
            return new BooleanPredicate() { // from class: def.ih.a.2
                @Override // def.ih
                public boolean bb(boolean z) {
                    return ih.this.bb(z) && ihVar2.bb(z);
                }
            };
        }

        public static ih b(final ih ihVar, final ih ihVar2) {
            return new BooleanPredicate() { // from class: def.ih.a.3
                @Override // def.ih
                public boolean bb(boolean z) {
                    return ih.this.bb(z) || ihVar2.bb(z);
                }
            };
        }

        public static ih c(final ih ihVar, final ih ihVar2) {
            return new BooleanPredicate() { // from class: def.ih.a.4
                @Override // def.ih
                public boolean bb(boolean z) {
                    return ihVar2.bb(z) ^ ih.this.bb(z);
                }
            };
        }

        public static ih d(final ih ihVar) {
            return new BooleanPredicate() { // from class: def.ih.a.5
                @Override // def.ih
                public boolean bb(boolean z) {
                    return !ih.this.bb(z);
                }
            };
        }
    }
}
