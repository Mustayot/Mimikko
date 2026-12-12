/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avp
 * 原始类名 : PhoneOsMatchUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.Intent;
import android.content.pm.ApplicationInfo;
import android.content.pm.ResolveInfo;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.v4.os.EnvironmentCompat;
import android.text.TextUtils;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* compiled from: PhoneOsMatchUtil.java */
/* loaded from: classes3.dex */
public class PhoneOsMatchUtil {
    private static final String TAG = "PhoneOsMatchUtil";

    public static boolean d(ApplicationInfo applicationInfo) {
        return (applicationInfo.flags & 1) != 0 && (applicationInfo.flags & CommonNetImpl.FLAG_SHARE_JUMP) == 0;
    }

    public static boolean cJ(Context context) {
        ResolveInfo cK;
        try {
            if (!avr.Jy || cX(context) || (cK = cK(context)) == null) {
                return false;
            }
            return context.getPackageName().equals(cK.activityInfo.packageName);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static ResolveInfo cK(Context context) {
        try {
            Intent intent = new Intent("android.intent.action.MAIN");
            intent.addCategory("android.intent.category.HOME");
            intent.setComponent(null);
            intent.setFlags((-8388609) & intent.getFlags());
            Class<?> cls = Class.forName("android.app.AppGlobals");
            return (ResolveInfo) Class.forName("android.content.pm.IPackageManager").getMethod("getLastChosenActivity", Intent.class, String.class, Integer.TYPE).invoke(cls.getMethod("getPackageManager", new Class[0]).invoke(cls, (Object[]) null), intent, intent.resolveTypeIfNeeded(context.getContentResolver()), 65536);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public static boolean aaN() {
        return "360".equals(Build.MANUFACTURER.toLowerCase()) && "360".equals(Build.BRAND);
    }

    public static boolean aaO() {
        return "vivo".equals(Build.BRAND.toLowerCase()) && Build.VERSION.SDK_INT >= 25;
    }

    public static boolean aaP() {
        return "xiaolajiao".equals(Build.MANUFACTURER) && Build.VERSION.SDK_INT >= 25;
    }

    public static final boolean cL(Context context) {
        bgl.i(TAG, "isNotNeedClearDefDskExceptMiuiAndHw() = true");
        return true;
    }

    public static boolean aaQ() {
        return "EmotionUI_2.0".equals(avw.get("ro.build.version.emui", ""));
    }

    public static boolean aaR() {
        boolean equals = "EmotionUI_2.3".equals(avw.get("ro.build.version.emui", ""));
        bgl.i(TAG, "isEmotion23:" + equals);
        return equals;
    }

    public static boolean aaS() {
        bgl.i(TAG, "isEmuiFourSystem:");
        try {
            if (aaT() < 4.1f) {
                return false;
            }
            bgl.i(TAG, "isEmuiFourSystem() = true");
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static final float aaT() {
        try {
            return fp(fo(avw.get("ro.build.version.emui", "")));
        } catch (Exception e) {
            e.printStackTrace();
            return 0.0f;
        }
    }

    public static String fo(String str) {
        Matcher matcher = Pattern.compile("[1-9]+[\\.\\d]*").matcher(str);
        if (matcher.find()) {
            return matcher.group();
        }
        return null;
    }

    public static float fp(String str) {
        if (TextUtils.isEmpty(str)) {
            return 0.0f;
        }
        String str2 = "";
        if (str.contains(".")) {
            StringBuffer stringBuffer = new StringBuffer();
            int i = 0;
            for (int i2 = 0; i2 < str.length(); i2++) {
                char charAt = str.charAt(i2);
                if (charAt == '.' && i == 0) {
                    i++;
                    stringBuffer.append(charAt);
                } else if (charAt != '.') {
                    stringBuffer.append(charAt);
                }
            }
            str2 = stringBuffer.toString();
        }
        try {
            return Float.parseFloat(str2);
        } catch (Exception e) {
            e.printStackTrace();
            return 0.0f;
        }
    }

    public static final float cM(Context context) {
        try {
            return aaT();
        } catch (Exception e) {
            e.printStackTrace();
            return 0.0f;
        }
    }

    @NonNull
    public static String cN(@NonNull Context context) {
        return avw.get("ro.build.version.opporom", "");
    }

    public static String cO(@NonNull Context context) {
        return avw.get("ro.vivo.os.build.display.id", "");
    }

    public static boolean cP(Context context) {
        boolean equals = "V3.0".equals(avw.get("ro.build.version.opporom", ""));
        bgl.i(TAG, "isColorOS30:" + equals);
        return equals;
    }

    public static boolean cQ(Context context) {
        boolean equals = "V3.0.0".equals(avw.get("ro.build.version.opporom", ""));
        bgl.i(TAG, "isColorOS300:" + equals);
        return equals;
    }

    public static boolean aaU() {
        boolean equals = "V3.1".equals(avw.get("ro.build.version.opporom", ""));
        bgl.i(TAG, "isColorOS31:" + equals);
        return equals;
    }

    public static boolean eD() {
        String str = avw.get("ro.miui.ui.version.name", EnvironmentCompat.MEDIA_UNKNOWN);
        return (str == null || str == "" || str.equals(EnvironmentCompat.MEDIA_UNKNOWN)) ? false : true;
    }

    public static boolean aaV() {
        return "nubia".equals(Build.MANUFACTURER.toLowerCase());
    }

    public static boolean aaW() {
        return aaV() && Build.VERSION.SDK_INT >= 21;
    }

    public static boolean aaX() {
        float f;
        try {
            String str = avw.get("ro.build.version.opporom", "");
            if (!TextUtils.isEmpty(str) && !EnvironmentCompat.MEDIA_UNKNOWN.equals(str)) {
                if (str.contains("Beta")) {
                    str = str.split("_")[r1.length - 2];
                }
                try {
                    f = Float.parseFloat(str);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                    f = 0.0f;
                }
                if (f < 160917.0f || !abk()) {
                    return Build.MODEL.contains("R9s") && abk();
                }
                return true;
            }
            return false;
        } catch (Exception e2) {
            e2.printStackTrace();
            return false;
        }
    }

    public static boolean aaY() {
        return "samsung".equalsIgnoreCase(Build.MANUFACTURER) && "JZO54K.I9100GZNLS5".equalsIgnoreCase(Build.DISPLAY);
    }

    public static boolean aaZ() {
        return "samsung".equals(Build.MANUFACTURER) && Build.VERSION.SDK_INT >= 22;
    }

    public static boolean aba() {
        if (!"samsung".equals(Build.MANUFACTURER)) {
            return false;
        }
        bgl.i(TAG, "isSamsungManu()");
        return true;
    }

    public static boolean abb() {
        return "smartisan".equals(Build.MANUFACTURER.toLowerCase());
    }

    public static boolean cR(Context context) {
        return ("coolpad".equals(Build.MANUFACTURER.toLowerCase()) || "yulong".equals(Build.MANUFACTURER.toLowerCase())) && Build.VERSION.SDK_INT > 17;
    }

    public static boolean abc() {
        boolean equals = "huawei".equals(Build.MANUFACTURER.toLowerCase());
        bgl.i(TAG, "isSpecialHuawei() = " + equals);
        return equals;
    }

    public static boolean abd() {
        String str = avw.get("ro.product.system.version", "");
        return avr.Jv && str != null && str.contains("dido");
    }

    public static boolean abe() {
        return "lge".equals(Build.BRAND.toLowerCase());
    }

    public static boolean abf() {
        return (Build.MANUFACTURER.toLowerCase().equals("letv") || "LeMobile".equals(Build.MANUFACTURER)) && avr.Jv;
    }

    public static boolean abg() {
        String lowerCase = Build.MANUFACTURER.toLowerCase();
        return "samsung".equals(lowerCase) || abe() || "nubia".equals(lowerCase) || abf() || abk() || abv();
    }

    public static boolean abh() {
        String str = avw.get("ro.miui.ui.version.name", EnvironmentCompat.MEDIA_UNKNOWN);
        return (str == null || str == "" || str.equals(EnvironmentCompat.MEDIA_UNKNOWN)) ? false : true;
    }

    public static boolean abi() {
        return "motorola".equals(Build.MANUFACTURER.toLowerCase()) && "google".equals(Build.BRAND);
    }

    public static boolean abj() {
        return Build.MANUFACTURER.toLowerCase().equals("oneplus") && avr.Jv;
    }

    public static boolean abk() {
        try {
            String str = avw.get("ro.build.version.opporom", "");
            if (!TextUtils.isEmpty(str) && !EnvironmentCompat.MEDIA_UNKNOWN.equals(str)) {
                String[] split = str.split("V");
                try {
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
                return Float.parseFloat(split[split.length - 1].substring(0, 3)) >= 3.0f;
            }
            return false;
        } catch (Exception e2) {
            e2.printStackTrace();
            return false;
        }
    }

    public static boolean cS(Context context) {
        return abk();
    }

    public static boolean cT(Context context) {
        String str;
        bgl.i(TAG, "in isSpecialOppoOS");
        try {
            str = avw.get("ro.build.version.opporom", "");
        } catch (Exception e) {
            bgl.i(TAG, "isSpecialOppoOS() = false; meet exception");
            e.printStackTrace();
        }
        if (!TextUtils.isEmpty(str) && !EnvironmentCompat.MEDIA_UNKNOWN.equals(str)) {
            bgl.i(TAG, "osname = " + str);
            String[] split = str.split("V");
            try {
                float parseFloat = Float.parseFloat(split[split.length - 1].substring(0, 3));
                bgl.i(TAG, "code(substring(0, 3)) = " + parseFloat);
                if (parseFloat >= 1.4f) {
                    bgl.i(TAG, "code >= 1.4f");
                    bgl.i(TAG, "isSpecialOppoOS() = true");
                    return true;
                }
            } catch (NumberFormatException e2) {
                e2.printStackTrace();
            }
            bgl.i(TAG, "isSpecialOppoOS() = false");
            return false;
        }
        bgl.i(TAG, "isSpecialOppoOS() = false");
        return false;
    }

    public static boolean abl() {
        try {
            return "qiku".equals(Build.MANUFACTURER.toLowerCase());
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean abm() {
        int i = Build.VERSION.SDK_INT;
        return "samsung".equals(Build.MANUFACTURER) && i > 15 && i < 19;
    }

    public static boolean cU(Context context) {
        return context.getSharedPreferences("com.mimikkoui.action.resolver.preferences", 0).getBoolean("isspecialsystem", false);
    }

    public static boolean abn() {
        int i = Build.VERSION.SDK_INT;
        return i > 15 && i <= 19;
    }

    public static boolean abo() {
        if (!"vivo".equals(Build.BRAND.toLowerCase())) {
            return false;
        }
        bgl.i(TAG, "isSpecialVivo()");
        return true;
    }

    public static boolean abp() {
        try {
            String str = avw.get("ro.vivo.product.platform", "");
            if (str != null) {
                return str.contains("MTK");
            }
            return false;
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean cV(Context context) {
        String str;
        bgl.i(TAG, "isSpecialVivoOS()");
        try {
            str = avw.get("ro.vivo.rom", "");
        } catch (Exception e) {
            e.printStackTrace();
            bgl.i(TAG, "isSpecialVivoOS() = false; meet exception");
        }
        if (!TextUtils.isEmpty(str) && !EnvironmentCompat.MEDIA_UNKNOWN.equals(str)) {
            bgl.i(TAG, "osname:" + str);
            String[] split = str.split("_");
            int parseInt = Integer.parseInt(split[split.length - 1].substring(0, 1));
            bgl.i(TAG, "code:" + parseInt);
            if (parseInt > 1) {
                bgl.i(TAG, "code > 1");
                bgl.i(TAG, "isSpecialVivoOS() = true");
                return true;
            }
            bgl.i(TAG, "isSpecialVivoOS() = false");
            return false;
        }
        bgl.i(TAG, "isSpecialVivoOS() = false");
        return false;
    }

    public static boolean abq() {
        String[] strArr;
        bgl.i(TAG, "in isSpecialYunosFlyme");
        if ("Meizu".equals(Build.MANUFACTURER)) {
            bgl.i(TAG, "manufacturer = meizu");
            strArr = Build.DISPLAY.split(" ");
        } else {
            strArr = null;
        }
        if (strArr == null) {
            return false;
        }
        try {
            String trim = strArr[1].trim();
            int parseInt = Integer.parseInt(trim.substring(0, 1));
            bgl.i(TAG, "code1 = " + parseInt);
            int parseInt2 = Integer.parseInt(trim.substring(2, 3));
            bgl.i(TAG, "code2 = " + parseInt2);
            if (parseInt >= 5 && parseInt2 >= 3) {
                bgl.i(TAG, "code1 >= 5 && code2 >= 3");
                bgl.i(TAG, "isYunOsFlyme = true");
                return true;
            }
            return false;
        } catch (Exception e) {
            e.printStackTrace();
            bgl.i(TAG, "isYunOsFlyme = false");
            return false;
        }
    }

    public static boolean abr() {
        String trim;
        try {
            trim = Build.DISPLAY.split(" ")[2].trim();
        } catch (Exception unused) {
        }
        return Integer.parseInt(trim.substring(0, 1)) >= 5 && Integer.parseInt(trim.substring(2, 3)) >= 2;
    }

    public static boolean abs() {
        return "Meizu".equals(Build.MANUFACTURER) && "Flyme 6.2.0.2A".compareTo(abD()) <= 0 && Build.VERSION.SDK_INT >= 24;
    }

    public static boolean abt() {
        try {
            return "Funtouch OS_2.0".equalsIgnoreCase(avw.get("ro.vivo.os.build.display.id", "unKnow"));
        } catch (Exception unused) {
            return false;
        }
    }

    public static boolean abu() {
        return "funtouch".equals(avw.get("ro.vivo.os.name", "").toLowerCase());
    }

    public static final boolean eC() {
        return "huawei".equals(Build.MANUFACTURER.toLowerCase());
    }

    public static boolean abv() {
        return "Lenovo P1c58".equals(Build.MODEL);
    }

    public static boolean abw() {
        String[] split = "Meizu".equals(Build.MANUFACTURER) ? Build.DISPLAY.split(" ") : null;
        if (split == null) {
            return false;
        }
        try {
            String trim = split[1].trim();
            int parseInt = Integer.parseInt(trim.substring(0, 1));
            Integer.parseInt(trim.substring(2, 3));
            return parseInt > 5;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean abx() {
        return "motorola".equals(Build.MANUFACTURER) && Build.VERSION.SDK_INT >= 25;
    }

    public static boolean cW(Context context) {
        String str = Build.DISPLAY;
        return str != null && str.contains("amigo");
    }

    public static boolean aby() {
        bgl.i(TAG, "in isZUK");
        boolean equals = "zuk".equals(Build.MANUFACTURER.toLowerCase());
        bgl.i(TAG, "isZUK() = " + equals);
        return equals;
    }

    public static boolean abz() {
        return "v7".equals(avw.get("ro.miui.ui.version.name", "").toLowerCase());
    }

    public static boolean abA() {
        boolean equals = "v8".equals(avw.get("ro.miui.ui.version.name", "").toLowerCase());
        bgl.i(TAG, "isMIUI8System() = " + equals);
        return equals;
    }

    public static boolean cX(Context context) {
        return "yulong".equals(Build.MANUFACTURER.toLowerCase()) && Build.VERSION.SDK_INT > 17;
    }

    public static boolean abB() {
        return Build.VERSION.SDK_INT > 20;
    }

    public static boolean abC() {
        String lowerCase = Build.MANUFACTURER.toLowerCase();
        bgl.i(TAG, "isLollipopEnterSettingHome(): manufacturer = " + lowerCase);
        if ("yulong".equals(lowerCase) || "coolpad".equals(lowerCase) || "lemobile".equals(lowerCase) || "letv".equals(lowerCase)) {
            bgl.i(TAG, "yulong|coolpad|lemobile|letv");
            bgl.i(TAG, "isLollipopEnterSettingHome() = true");
            return true;
        }
        String str = Build.DISPLAY;
        if (str != null && str.contains("amigo")) {
            bgl.i(TAG, "gionee amigo system");
            bgl.i(TAG, "isLollipopEnterSettingHome() = true");
            return true;
        }
        bgl.i(TAG, "isLollipopEnterSettingHome() = false");
        return false;
    }

    public static boolean cY(Context context) {
        return (!abB() || abh() || cW(context) || abo()) ? false : true;
    }

    public static String abD() {
        String str = "";
        try {
            if (avo.bUt) {
                return avw.get("ro.build.version.emui", "");
            }
            if (avo.bUx) {
                return avw.get("ro.miui.ui.version.name", "") + " " + avw.get("ro.build.version.incremental", "");
            }
            if (avo.bUw) {
                String str2 = avw.get("ro.vivo.os.build.display.id", "");
                try {
                    if (!"".equals(str2)) {
                        return str2;
                    }
                    return avw.get("ro.vivo.os.name", "") + " " + avw.get("ro.vivo.rom.version", "");
                } catch (Exception e) {
                    e = e;
                    str = str2;
                    e.printStackTrace();
                    return str;
                }
            }
            if (avo.bUv) {
                return avw.get("ro.build.version.opporom", "");
            }
            if (avo.bUu) {
                return avw.get("ro.build.display.id", "");
            }
            if (abf()) {
                return avw.get("ro.letv.release.version", "");
            }
            if ("GiONEE".equalsIgnoreCase(Build.MANUFACTURER)) {
                return avw.get("ro.build.display.id", "");
            }
            if (awa.abN()) {
                return "yunos_" + awa.abO();
            }
            if (!aaV()) {
                return abb() ? avw.get("ro.smartisan.version", "") : "";
            }
            return avw.get("ro.build.nubia.rom.name", "") + " " + avw.get("ro.build.nubia.rom.code", "") + " " + avw.get("ro.build.rom.id", "");
        } catch (Exception e2) {
            e = e2;
        }
    }
}
