/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amk
 * 原始类名 : ChannelReader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.File;

/* compiled from: ChannelReader.java */
/* loaded from: classes3.dex */
public class ChannelReader {
    public static String I(File file) {
        System.out.println("try to read channel info from apk : " + file.getAbsolutePath());
        return aml.a(file, amb.btZ);
    }

    public static String J(File file) {
        try {
            return amd.C(file);
        } catch (Exception unused) {
            System.out.println("APK : " + file.getAbsolutePath() + " not have channel info from Zip Comment");
            return null;
        }
    }

    public static boolean g(File file, String str) {
        if (str != null) {
            return str.equals(I(file));
        }
        return false;
    }

    public static boolean h(File file, String str) {
        if (str != null) {
            return str.equals(J(file));
        }
        return false;
    }

    public static boolean F(File file) {
        if (file != null && file.exists() && file.isFile()) {
            return amd.F(file);
        }
        return false;
    }

    public static boolean H(File file) {
        if (file != null && file.exists() && file.isFile()) {
            return ame.H(file);
        }
        return false;
    }
}
