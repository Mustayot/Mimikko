/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvp
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvp.smali
 * ========================================================================= */
package def;

/* loaded from: classes3.dex */
public class bvp {
    public static boolean c(byte[] bArr, int i, String str) {
        int length = str.length() + i;
        if (length >= bArr.length) {
            return false;
        }
        for (int i2 = i; i2 < length; i2++) {
            if (bArr[i2] != str.charAt(i2 - i)) {
                return false;
            }
        }
        return true;
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:36:0x0083. Please report as an issue. */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0074  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x00b3  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static double e(byte[] bArr, int i, int i2, int[] iArr) {
        int i3;
        boolean z;
        boolean z2;
        double d;
        double d2 = 0.0d;
        if (((char) (bArr[i2] & com.liulishuo.filedownloader.model.b.bAr)) == '-') {
            i3 = i2 + 1;
            z = true;
        } else {
            i3 = i2;
            z = false;
        }
        while (i3 < i) {
            switch ((char) (bArr[i3] & com.liulishuo.filedownloader.model.b.bAr)) {
                case '.':
                    i3++;
                    z2 = true;
                    break;
                case '0':
                    d2 *= 10.0d;
                    continue;
                    i3++;
                case '1':
                    d2 = (d2 * 10.0d) + 1.0d;
                    continue;
                    i3++;
                case '2':
                    d2 = (d2 * 10.0d) + 2.0d;
                    continue;
                    i3++;
                case '3':
                    d2 = (d2 * 10.0d) + 3.0d;
                    continue;
                    i3++;
                case '4':
                    d2 = (d2 * 10.0d) + 4.0d;
                    continue;
                    i3++;
                case '5':
                    d2 = (d2 * 10.0d) + 5.0d;
                    continue;
                    i3++;
                case '6':
                    d2 = (d2 * 10.0d) + 6.0d;
                    continue;
                    i3++;
                case '7':
                    d2 = (d2 * 10.0d) + 7.0d;
                    continue;
                    i3++;
                case '8':
                    d2 = (d2 * 10.0d) + 8.0d;
                    continue;
                    i3++;
                case '9':
                    d2 = (d2 * 10.0d) + 9.0d;
                    continue;
                    i3++;
            }
            z2 = false;
            if (z2) {
                double d3 = 0.1d;
                while (i3 < i) {
                    switch ((char) (bArr[i3] & com.liulishuo.filedownloader.model.b.bAr)) {
                        case '0':
                            d3 *= 0.1d;
                            i3++;
                        case '1':
                            d = d3 * 1.0d;
                            d2 += d;
                            d3 *= 0.1d;
                            i3++;
                        case '2':
                            d = d3 * 2.0d;
                            d2 += d;
                            d3 *= 0.1d;
                            i3++;
                        case '3':
                            d = d3 * 3.0d;
                            d2 += d;
                            d3 *= 0.1d;
                            i3++;
                        case '4':
                            d = d3 * 4.0d;
                            d2 += d;
                            d3 *= 0.1d;
                            i3++;
                        case '5':
                            d = d3 * 5.0d;
                            d2 += d;
                            d3 *= 0.1d;
                            i3++;
                        case '6':
                            d = d3 * 6.0d;
                            d2 += d;
                            d3 *= 0.1d;
                            i3++;
                        case '7':
                            d = d3 * 7.0d;
                            d2 += d;
                            d3 *= 0.1d;
                            i3++;
                        case '8':
                            d = d3 * 8.0d;
                            d2 += d;
                            d3 *= 0.1d;
                            i3++;
                        case '9':
                            d = d3 * 9.0d;
                            d2 += d;
                            d3 *= 0.1d;
                            i3++;
                    }
                }
            }
            if (z) {
                d2 = -d2;
            }
            iArr[0] = i3;
            return d2;
        }
        z2 = false;
        if (z2) {
        }
        if (z) {
        }
        iArr[0] = i3;
        return d2;
    }
}
