/* ============================================================================
 * 反混淆参考版  (deobfuscated reference — 只读，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.InterfaceC0164if
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(空)）
 * 位置     : dex ?   ->   decoded/?/def/InterfaceC0164if.smali
 * ========================================================================= */
package def;

/* compiled from: BooleanConsumer.java */
@it
/* renamed from: def.if, reason: invalid class name and case insensitive filesystem */
/* loaded from: classes3.dex */
public interface InterfaceC0164if {
    void aZ(boolean z);

    /* compiled from: BooleanConsumer.java */
    /* renamed from: def.if$a */
    public static class a {
        private a() {
        }

        public static InterfaceC0164if a(final InterfaceC0164if interfaceC0164if, final InterfaceC0164if interfaceC0164if2) {
            return new InterfaceC0164if() { // from class: def.if.a.1
                @Override // def.InterfaceC0164if
                public void aZ(boolean z) {
                    InterfaceC0164if.this.aZ(z);
                    interfaceC0164if2.aZ(z);
                }
            };
        }
    }
}
