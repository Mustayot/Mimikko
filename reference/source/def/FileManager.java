/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.auh
 * 原始类名 : FileManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/auh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import android.text.TextUtils;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: FileManager.java */
/* loaded from: classes3.dex */
public class FileManager {
    public static final String bPQ = "assets://";

    public static InputStream open(String str) throws IOException {
        if (str.startsWith(bPQ)) {
            return auc.Yt().getAppContext().getAssets().open(str.replaceFirst(bPQ, ""));
        }
        return new FileInputStream(new File(str));
    }

    public static String e(String... strArr) {
        if (strArr == null || strArr.length == 0) {
            return null;
        }
        File file = new File(strArr[0]);
        for (int i = 1; i < strArr.length; i++) {
            if (strArr[i] != null) {
                file = new File(file, strArr[i]);
            }
        }
        return file.getAbsolutePath();
    }

    public static boolean eT(@Nullable String str) {
        if (TextUtils.isEmpty(str)) {
            return false;
        }
        if (str.startsWith(bPQ)) {
            return true;
        }
        File file = new File(str);
        return file.exists() && file.isFile();
    }
}
