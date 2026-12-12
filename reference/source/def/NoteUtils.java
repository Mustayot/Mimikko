/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bay
 * 原始类名 : NoteUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bay.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import java.util.Random;

/* compiled from: NoteUtils.java */
/* loaded from: classes3.dex */
public class NoteUtils {
    private static final char[] HEX_DIGITS = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};

    private bay() {
    }

    public static SharedPreferences getPrefs(Context context) {
        return context.getSharedPreferences(bas.cyM, 0);
    }

    public static String eQ(@NonNull Context context) {
        return getPrefs(context).getString(bas.cyN, bas.cyH);
    }

    public static void J(@NonNull Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        getPrefs(context).edit().putString(bas.cyN, str).apply();
    }

    public static boolean eR(@NonNull Context context) {
        return getPrefs(context).getBoolean(bas.cyO, false);
    }

    public static void k(@NonNull Context context, boolean z) {
        getPrefs(context).edit().putBoolean(bas.cyO, z).apply();
    }

    public static int eS(@NonNull Context context) {
        return getPrefs(context).getInt(bas.cyP, 0);
    }

    public static void z(@NonNull Context context, int i) {
        getPrefs(context).edit().putInt(bas.cyP, i).apply();
    }

    public static int eT(@NonNull Context context) {
        return context.getSharedPreferences(context.getPackageName(), 0).getInt(bas.cyl, 0);
    }

    public static void eU(@NonNull Context context) {
        context.getSharedPreferences(context.getPackageName(), 0).edit().putInt(bas.cyl, 10).apply();
    }

    public static String eV(@NonNull Context context) {
        return getPrefs(context).getString(bas.cyQ, null);
    }

    public static void K(@NonNull Context context, String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        getPrefs(context).edit().putString(bas.cyQ, hi(str)).apply();
    }

    public static void eW(@NonNull Context context) {
        getPrefs(context).edit().remove(bas.cyQ);
    }

    public static String eX(@NonNull Context context) {
        return getPrefs(context).getString(bas.cyR, null);
    }

    public static void L(@NonNull Context context, String str) {
        if (TextUtils.isEmpty(str) || TextUtils.equals(eX(context), str)) {
            return;
        }
        getPrefs(context).edit().putString(bas.cyR, str).apply();
    }

    public static void a(Activity activity, String str, long j, long j2) {
        Intent intent = new Intent(str);
        intent.setPackage(activity.getPackageName());
        intent.setFlags(268468224);
        Bundle bundle = new Bundle();
        bundle.putLong(bas.cyv, j);
        bundle.putLong(bas.cyw, j2);
        intent.putExtras(bundle);
        activity.startActivity(intent);
    }

    public static String hi(String str) {
        Random random = new Random();
        StringBuilder sb = new StringBuilder(16);
        sb.append(random.nextInt(99999999));
        sb.append(random.nextInt(99999999));
        int length = sb.length();
        if (length < 16) {
            for (int i = 0; i < 16 - length; i++) {
                sb.append("0");
            }
        }
        String sb2 = sb.toString();
        String im = bhb.im(str + sb2);
        char[] cArr = new char[48];
        for (int i2 = 0; i2 < 48; i2 += 3) {
            int i3 = i2 / 3;
            int i4 = i3 * 2;
            cArr[i2] = im.charAt(i4);
            cArr[i2 + 1] = sb2.charAt(i3);
            cArr[i2 + 2] = im.charAt(i4 + 1);
        }
        return String.valueOf(cArr);
    }

    public static boolean Y(String str, String str2) {
        char[] cArr = new char[32];
        char[] cArr2 = new char[16];
        for (int i = 0; i < 48; i += 3) {
            int i2 = i / 3;
            int i3 = i2 * 2;
            cArr[i3] = str2.charAt(i);
            cArr[i3 + 1] = str2.charAt(i + 2);
            cArr2[i2] = str2.charAt(i + 1);
        }
        return bhb.im(str + new String(cArr2)).equals(String.valueOf(cArr));
    }
}
