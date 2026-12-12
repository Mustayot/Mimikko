/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhn
 * 原始类名 : SystemProperties
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import java.lang.reflect.Method;

/* compiled from: SystemProperties.java */
/* loaded from: classes3.dex */
public class SystemProperties {
    private static Class<?> cTD;
    private static Method cTE;

    @SuppressLint({"PrivateApi"})
    private static Class<?> aue() throws ClassNotFoundException {
        return cTD != null ? cTD : Class.forName("android.os.SystemProperties");
    }

    @SuppressLint({"PrivateApi"})
    public static String get(String str, String str2) {
        try {
            Class<?> aue = aue();
            if (cTE == null) {
                cTE = aue.getMethod("get", String.class, String.class);
            }
            return (String) cTE.invoke(aue, str, str2);
        } catch (Exception e) {
            e.printStackTrace();
            return str2;
        }
    }
}
