/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvl
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvl.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class bvl {
    public static final long a = -1;
    static long b = -1;

    public static boolean aMo() {
        return true;
    }

    public static long aMp() {
        return b == -1 ? aMt() : b;
    }

    public static long aMq() {
        long aMt = aMt();
        b = aMt;
        return aMt;
    }

    public static void aMr() {
        b = -1L;
    }

    public static long aMs() {
        return System.nanoTime() / 1000000;
    }

    public static long aMt() {
        return System.nanoTime() / 1000000;
    }

    public static void dh(long j) {
        try {
            Thread.sleep(j);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

    public static void di(long j) {
        b = j;
    }

    public static void exit(int i) {
        System.exit(i);
    }
}
