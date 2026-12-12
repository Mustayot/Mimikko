/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ced
 * 原始类名 : Utf8
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ced.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Utf8.java */
/* loaded from: classes3.dex */
public final class Utf8 {
    private ced() {
    }

    public static long oX(String str) {
        return B(str, 0, str.length());
    }

    public static long B(String str, int i, int i2) {
        if (str == null) {
            throw new IllegalArgumentException("string == null");
        }
        if (i < 0) {
            throw new IllegalArgumentException("beginIndex < 0: " + i);
        }
        if (i2 < i) {
            throw new IllegalArgumentException("endIndex < beginIndex: " + i2 + " < " + i);
        }
        if (i2 > str.length()) {
            throw new IllegalArgumentException("endIndex > string.length: " + i2 + " > " + str.length());
        }
        long j = 0;
        while (i < i2) {
            char charAt = str.charAt(i);
            if (charAt < 128) {
                j++;
                i++;
            } else if (charAt < 2048) {
                j += 2;
                i++;
            } else if (charAt < 55296 || charAt > 57343) {
                j += 3;
                i++;
            } else {
                int i3 = i + 1;
                char charAt2 = i3 < i2 ? str.charAt(i3) : (char) 0;
                if (charAt > 56319 || charAt2 < 56320 || charAt2 > 57343) {
                    j++;
                    i = i3;
                } else {
                    j += 4;
                    i += 2;
                }
            }
        }
        return j;
    }
}
