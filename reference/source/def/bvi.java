/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bvi
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bvi.smali
 * ========================================================================= */
package def;

import java.io.PrintStream;
import java.util.HashMap;

/* loaded from: classes3.dex */
public class bvi {
    static int a;
    static HashMap b = new HashMap();

    static class a {
        String a;
        double b;

        a() {
        }
    }

    public static void a(String str, short[] sArr, String str2) {
        System.out.printf("%s＼n", str);
        for (short s : sArr) {
            System.out.printf("%5d", Short.valueOf(s));
            System.out.printf("%s＼n", str2);
            System.out.printf(",", new Object[0]);
        }
        System.out.printf("\n", new Object[0]);
    }

    public static void error(String str, Object... objArr) {
        System.err.printf(String.valueOf(str) + "\n", objArr);
    }

    public static void g(String str, Object... objArr) {
        System.out.printf(str, objArr);
        System.out.printf("\n", new Object[0]);
    }

    public static void l(byte[] bArr, int i) {
        PrintStream printStream;
        String str;
        for (int i2 = 0; i2 < i; i2++) {
            if (i2 % 16 != 0 || i2 <= 0) {
                if (i2 % 8 == 0 && i2 > 0) {
                    printStream = System.out;
                    str = "  ";
                }
                System.out.printf("%02X ", Integer.valueOf(bArr[i2] & com.liulishuo.filedownloader.model.b.bAr));
            } else {
                printStream = System.out;
                str = "\n";
            }
            printStream.printf(str, new Object[0]);
            System.out.printf("%02X ", Integer.valueOf(bArr[i2] & com.liulishuo.filedownloader.model.b.bAr));
        }
        System.out.printf("\n", new Object[0]);
    }

    public static void mU(String str) {
        a aVar = (a) b.get(str);
        if (aVar == null) {
            aVar = new a();
            aVar.a = str;
            b.put(str, aVar);
        }
        aVar.b = bvl.aMt();
    }

    public static void mV(String str) {
        a aVar = (a) b.get(str);
        if (aVar != null) {
            double aMt = bvl.aMt();
            double d = aVar.b;
            Double.isNaN(aMt);
            System.out.printf("%s :: %.2fms\n", str, Double.valueOf(aMt - d));
        }
    }

    public static void n(String str, Object... objArr) {
        System.out.printf(str, objArr);
    }
}
