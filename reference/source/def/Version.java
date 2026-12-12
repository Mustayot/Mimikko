/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aav
 * 原始类名 : Version
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aav.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.os.EnvironmentCompat;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.LineNumberReader;
import java.util.logging.Logger;

/* compiled from: Version.java */
/* loaded from: classes3.dex */
public class Version {
    public static final String VERSION;
    private static final Logger aKc = Logger.getLogger(aav.class.getName());

    static {
        String str;
        try {
            str = new LineNumberReader(new InputStreamReader(aav.class.getResourceAsStream("/version.txt"))).readLine();
        } catch (IOException e) {
            aKc.warning(e.getMessage());
            str = EnvironmentCompat.MEDIA_UNKNOWN;
        }
        VERSION = str;
    }
}
