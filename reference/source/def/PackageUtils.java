/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gj
 * 原始类名 : PackageUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.text.TextUtils;

/* compiled from: PackageUtils.java */
/* loaded from: classes3.dex */
public class PackageUtils {
    private static String nI;
    private static int nJ;

    public static boolean E(Context context) {
        PackageInfo G = G(context);
        if (G == null) {
            return true;
        }
        String str = G.versionName;
        int i = G.versionCode;
        SharedPreferences sharedPreferences = context.getSharedPreferences(gg.nD, 0);
        if (str.equals(sharedPreferences.getString(gg.nF, null)) && i == sharedPreferences.getInt(gg.nG, -1)) {
            return false;
        }
        nI = str;
        nJ = i;
        return true;
    }

    public static void F(Context context) {
        if (TextUtils.isEmpty(nI) || nJ == 0) {
            return;
        }
        context.getSharedPreferences(gg.nD, 0).edit().putString(gg.nF, nI).putInt(gg.nG, nJ).apply();
    }

    private static PackageInfo G(Context context) {
        try {
            return context.getPackageManager().getPackageInfo(context.getPackageName(), 16384);
        } catch (Exception unused) {
            ga.mW.p("ARouter::", "Get package info error.");
            return null;
        }
    }
}
