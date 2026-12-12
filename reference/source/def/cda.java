/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cda
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：Process.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cda.smali
 * ========================================================================= */
package def;

/* compiled from: Process.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0001\n\u0000\n\u0002\u0010\b\n\u0000\u001a\u0011\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0087\b¨\u0006\u0004"}, aMD = {"exitProcess", "", "status", "", "kotlin-stdlib"}, k = 2)
@bwz(name = "ProcessKt")
/* loaded from: classes3.dex */
public final class cda {
    @kotlin.internal.f
    private static final Void rU(int i) {
        System.exit(i);
        throw new RuntimeException("System.exit returned normally, while it was supposed to halt JVM.");
    }
}
