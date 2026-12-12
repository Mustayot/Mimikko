/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.avo
 * 原始类名 : PhoneModelMatchUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/avo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Build;
import android.text.TextUtils;

/* compiled from: PhoneModelMatchUtil.java */
/* loaded from: classes3.dex */
public class PhoneModelMatchUtil {
    public static boolean bUt;
    public static boolean bUu;
    public static boolean bUv;
    public static boolean bUw;
    public static boolean bUx;
    public static boolean bUy;
    public static boolean bUz;

    static {
        aaG();
    }

    private static void aaG() {
        aaI();
        aaH();
        aaK();
        if (aaJ() || aaL() || eH() || !aaM()) {
        }
    }

    private static void aaH() {
        if (avw.get("ro.mediatek.platform", "-101").toUpperCase().contains("MT")) {
            bUz = true;
        }
    }

    private static void aaI() {
        String str;
        try {
            str = avw.get("ro.rom.different.version", "");
        } catch (Exception e) {
            e.printStackTrace();
            str = null;
        }
        if (TextUtils.isEmpty(str) || !str.contains("ColorOS")) {
            return;
        }
        bUy = true;
    }

    public static boolean aaJ() {
        if (Build.BRAND.toLowerCase().contains("huawei") || Build.BRAND.toLowerCase().equals("honor")) {
            bUt = true;
        }
        return bUt;
    }

    public static boolean aaK() {
        if (Build.BRAND.toLowerCase().contains("meizu")) {
            bUu = true;
        }
        return bUu;
    }

    private static boolean aaL() {
        if (Build.BRAND.toLowerCase().contains("oppo")) {
            bUv = true;
        }
        return bUv;
    }

    private static boolean eH() {
        if (Build.BRAND.toLowerCase().contains("vivo")) {
            bUw = true;
        }
        return bUw;
    }

    private static boolean aaM() {
        if (Build.BRAND.toLowerCase().equals("xiaomi")) {
            bUx = true;
        }
        return bUx;
    }
}
