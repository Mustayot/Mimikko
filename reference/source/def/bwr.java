/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bwr
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：bitwiseOperations.kt）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bwr.smali
 * ========================================================================= */
package def;

/* compiled from: bitwiseOperations.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\n\n\u0002\b\u0004\u001a\u0015\u0010\u0000\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\f\u001a\u0015\u0010\u0000\u001a\u00020\u0003*\u00020\u00032\u0006\u0010\u0002\u001a\u00020\u0003H\u0087\f\u001a\r\u0010\u0004\u001a\u00020\u0001*\u00020\u0001H\u0087\b\u001a\r\u0010\u0004\u001a\u00020\u0003*\u00020\u0003H\u0087\b\u001a\u0015\u0010\u0005\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\f\u001a\u0015\u0010\u0005\u001a\u00020\u0003*\u00020\u00032\u0006\u0010\u0002\u001a\u00020\u0003H\u0087\f\u001a\u0015\u0010\u0006\u001a\u00020\u0001*\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0001H\u0087\f\u001a\u0015\u0010\u0006\u001a\u00020\u0003*\u00020\u00032\u0006\u0010\u0002\u001a\u00020\u0003H\u0087\f¨\u0006\u0007"}, aMD = {"and", "", "other", "", "inv", "or", "xor", "kotlin-stdlib"}, k = 2)
/* loaded from: classes3.dex */
public final class bwr {
    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final byte d(byte b, byte b2) {
        return (byte) (b & b2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final short d(short s, short s2) {
        return (short) (s & s2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final byte e(byte b, byte b2) {
        return (byte) (b | b2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final short e(short s, short s2) {
        return (short) (s | s2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final byte f(byte b, byte b2) {
        return (byte) (b ^ b2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final short f(short s, short s2) {
        return (short) (s ^ s2);
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final short q(short s) {
        return (short) (s ^ (-1));
    }

    @kotlin.ad(aMJ = com.aleaf.eleastictyview.a.VERSION_NAME)
    @kotlin.internal.f
    private static final byte r(byte b) {
        return (byte) (b ^ (-1));
    }
}
