/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awa
 * 原始类名 : YunOsMobileInfoUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import android.util.Log;

/* compiled from: YunOsMobileInfoUtils.java */
/* loaded from: classes3.dex */
public class YunOsMobileInfoUtils {
    private static final String TAG = "def.awa";
    private static boolean b = false;

    public static boolean abN() {
        if (TextUtils.isEmpty(abO())) {
            return false;
        }
        Log.e("HongLi", "isYunOs()");
        return true;
    }

    public static String abO() {
        String str = avw.get("ro.yunos.version", "");
        Log.e("HongLi", "getYunOsVersion() = " + str);
        return str;
    }
}
