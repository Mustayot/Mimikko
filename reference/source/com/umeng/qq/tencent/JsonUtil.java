package com.umeng.qq.tencent;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Bundle;
import android.util.DisplayMetrics;
import com.alipay.sdk.sys.a;
import com.alipay.sdk.util.i;
import com.tencent.sonic.sdk.SonicSession;
import com.umeng.socialize.utils.DeviceConfig;
import java.io.File;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class JsonUtil {
    public static Bundle a(String str) {
        Bundle bundle = new Bundle();
        if (str == null) {
            return bundle;
        }
        try {
            for (String str2 : str.split(a.b)) {
                String[] split = str2.split("=");
                if (split.length == 2) {
                    bundle.putString(URLDecoder.decode(split[0]), URLDecoder.decode(split[1]));
                }
            }
            return bundle;
        } catch (Exception unused) {
            return null;
        }
    }

    public static JSONObject d(String str) throws JSONException {
        if (str.equals(SonicSession.OFFLINE_MODE_FALSE)) {
            str = "{value : false}";
        }
        if (str.equals(SonicSession.OFFLINE_MODE_TRUE)) {
            str = "{value : true}";
        }
        if (str.contains("allback(")) {
            str = str.replaceFirst("[\\s\\S]*allback\\(([\\s\\S]*)\\);[^\\)]*\\z", "$1").trim();
        }
        if (str.contains("online[0]=")) {
            str = "{online:" + str.charAt(str.length() - 2) + i.d;
        }
        return new JSONObject(str);
    }

    public static boolean e(String str) {
        return str == null || str.length() == 0;
    }

    public static boolean a(Context context) {
        PackageManager packageManager = context.getPackageManager();
        if (e(context)) {
            try {
                packageManager.getPackageInfo("com.tencent.minihd.qq", 0);
                return true;
            } catch (PackageManager.NameNotFoundException unused) {
            }
        }
        try {
            try {
                return Wifig.a(packageManager.getPackageInfo("com.tencent.mobileqq", 0).versionName, "4.1") >= 0;
            } catch (PackageManager.NameNotFoundException unused2) {
                packageManager.getPackageInfo("com.tencent.tim", 0);
                return true;
            }
        } catch (PackageManager.NameNotFoundException unused3) {
            return false;
        }
    }

    public static final String b(Context context) {
        CharSequence applicationLabel;
        if (context == null || (applicationLabel = context.getPackageManager().getApplicationLabel(context.getApplicationInfo())) == null) {
            return null;
        }
        return applicationLabel.toString();
    }

    public static boolean h(String str) {
        return str != null && new File(str).exists();
    }

    public static byte[] i(String str) {
        try {
            return str.getBytes("UTF-8");
        } catch (UnsupportedEncodingException unused) {
            return null;
        }
    }

    public static boolean e(Context context) {
        double d;
        try {
            DisplayMetrics displayMetrics = context.getResources().getDisplayMetrics();
            d = Math.sqrt(Math.pow(displayMetrics.widthPixels / displayMetrics.xdpi, 2.0d) + Math.pow(displayMetrics.heightPixels / displayMetrics.ydpi, 2.0d));
        } catch (Throwable unused) {
            d = 0.0d;
        }
        return d > 6.5d;
    }

    public static boolean f(Context context, String str) {
        boolean z = !e(context) || DeviceConfig.getAppVersion("com.tencent.minihd.qq", context) == null;
        if (z && DeviceConfig.getAppVersion("com.tencent.tim", context) != null) {
            z = false;
        }
        return z ? Wifig.c(context, str) < 0 : z;
    }
}
