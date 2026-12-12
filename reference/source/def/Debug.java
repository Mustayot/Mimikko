/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.age
 * 原始类名 : Debug
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/age.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ShortBuffer;

/* compiled from: Debug.java */
/* loaded from: classes3.dex */
public class Debug {
    public static final boolean bmv = false;

    public static void print(int i) {
    }

    public static void print(String str) {
    }

    public static void println(String str) {
    }

    public static void trace(String str, Object... objArr) {
    }

    public static final void n(int[] iArr) {
        int i = 0;
        int i2 = 0;
        while (i < 8) {
            int i3 = i2;
            for (int i4 = 0; i4 < 8; i4++) {
                System.out.printf("%3d, ", Integer.valueOf(iArr[i3]));
                i3++;
            }
            System.out.println();
            i++;
            i2 = i3;
        }
    }

    public static final void a(short[] sArr) {
        int i = 0;
        int i2 = 0;
        while (i < 8) {
            int i3 = i2;
            for (int i4 = 0; i4 < 8; i4++) {
                System.out.printf("%3d, ", Short.valueOf(sArr[i3]));
                i3++;
            }
            System.out.println();
            i++;
            i2 = i3;
        }
    }

    public static final void a(ShortBuffer shortBuffer) {
        for (int i = 0; i < 8; i++) {
            for (int i2 = 0; i2 < 8; i2++) {
                System.out.printf("%3d, ", Short.valueOf(shortBuffer.get()));
            }
            System.out.println();
        }
    }

    public static void b(short[] sArr) {
        int i = 0;
        int i2 = 0;
        while (i < 8) {
            int i3 = i2;
            for (int i4 = 0; i4 < 8; i4++) {
                System.out.printf("%3d, ", Short.valueOf(sArr[i3]));
                i3++;
            }
            System.out.println();
            i++;
            i2 = i3;
        }
    }
}
