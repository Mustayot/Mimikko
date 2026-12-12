/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aak
 * 原始类名 : WireFormatNano
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aak.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;

/* compiled from: WireFormatNano.java */
/* loaded from: classes3.dex */
public final class WireFormatNano {
    static final int aZT = 0;
    static final int aZU = 1;
    static final int aZV = 2;
    static final int aZW = 3;
    static final int aZX = 4;
    static final int aZY = 5;
    static final int aZZ = 3;
    static final int baa = 7;
    public static final int[] bab = new int[0];
    public static final long[] bac = new long[0];
    public static final float[] bad = new float[0];
    public static final double[] bae = new double[0];
    public static final boolean[] baf = new boolean[0];
    public static final String[] EMPTY_STRING_ARRAY = new String[0];
    public static final byte[][] bag = new byte[0][];
    public static final byte[] bah = new byte[0];

    static int aQ(int i, int i2) {
        return (i << 3) | i2;
    }

    static int fu(int i) {
        return i & 7;
    }

    public static int fv(int i) {
        return i >>> 3;
    }

    private aak() {
    }

    public static boolean b(zy zyVar, int i) throws IOException {
        return zyVar.eN(i);
    }

    public static final int c(zy zyVar, int i) throws IOException {
        int position = zyVar.getPosition();
        zyVar.eN(i);
        int i2 = 1;
        while (zyVar.IR() == i) {
            zyVar.eN(i);
            i2++;
        }
        zyVar.eT(position);
        return i2;
    }
}
