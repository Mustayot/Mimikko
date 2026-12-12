/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xw
 * 原始类名 : StorageUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Environment;
import java.io.File;

/* compiled from: StorageUtils.java */
/* loaded from: classes.dex */
final class StorageUtils {
    private static final String aQR = "video-cache";
    private static final ckk aQc = ckl.pG("StorageUtils");

    xw() {
    }

    public static File bn(Context context) {
        return new File(d(context, true), aQR);
    }

    private static File d(Context context, boolean z) {
        String str;
        try {
            str = Environment.getExternalStorageState();
        } catch (NullPointerException unused) {
            str = "";
        }
        File bo = (z && "mounted".equals(str)) ? bo(context) : null;
        if (bo == null) {
            bo = context.getCacheDir();
        }
        if (bo != null) {
            return bo;
        }
        String str2 = com.umeng.analytics.pro.c.a + context.getPackageName() + "/cache/";
        aQc.warn("Can't define system cache directory! '" + str2 + "%s' will be used.");
        return new File(str2);
    }

    private static File bo(Context context) {
        File file = new File(new File(new File(new File(Environment.getExternalStorageDirectory(), "Android"), "data"), context.getPackageName()), "cache");
        if (file.exists() || file.mkdirs()) {
            return file;
        }
        aQc.warn("Unable to create external cache directory");
        return null;
    }
}
