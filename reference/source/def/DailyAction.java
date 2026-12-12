/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.beo
 * 原始类名 : DailyAction
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/beo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import android.text.TextUtils;

/* compiled from: DailyAction.java */
/* loaded from: classes3.dex */
public class DailyAction {
    public static final String ACTION_CHARGING = "charging";
    public static final String cLA = "night";
    public static final String cLB = "morning_again";
    public static final String cLC = "night_again";
    public static final String cLD = "breakfast";
    public static final String cLE = "lunch";
    public static final String cLF = "dinner";
    public static final String cLG = "homework";
    public static final String cLH = "work";
    public static final String cLI = "school_go";
    public static final String cLJ = "work_go";
    public static final String cLK = "invite";
    public static final String cLL = "birthday";
    public static final String cLM = "shake";
    public static final String cLN = "tap_face";
    public static final String cLO = "tap_head";
    public static final String cLP = "tap_chest";
    public static final String cLQ = "tap_hand";
    public static final String cLR = "tap_waist";
    public static final String cLS = "tap_x";
    public static final String cLT = "tap_leg";
    public static final String cLU = "ban_update";
    public static final String cLV = "schedule";
    public static final String cLW = "weather_sun";
    public static final String cLX = "weather_cloudy";
    public static final String cLY = "weather_rain";
    public static final String cLZ = "weather_snow";
    public static final String cLy = "idle";
    public static final String cLz = "morning";
    public static final String cMA = "shake_morning";
    public static final String cMB = "tap_face_moring";
    public static final String cMC = "tap_chest_morning";
    public static final String cMD = "tap_head_morning";
    public static final String cME = "tap_hand_morning";
    public static final String cMF = "tap_leg_morning";
    public static final String cMG = "tap_waist_morning";
    public static final String cMH = "tap_x_morning";
    public static final String cMI = "shake_noon";
    public static final String cMJ = "tap_face_noon";
    public static final String cMK = "tap_chest_noon";
    public static final String cML = "tap_head_noon";
    public static final String cMM = "tap_hand_noon";
    public static final String cMN = "tap_leg_noon";
    public static final String cMO = "tap_waist_noon";
    public static final String cMP = "tap_x_noon";
    public static final String cMQ = "shake_night";
    public static final String cMR = "tap_face_night";
    public static final String cMS = "tap_chest_night";
    public static final String cMT = "tap_head_night";
    public static final String cMU = "tap_hand_night";
    public static final String cMV = "tap_leg_night";
    public static final String cMW = "tap_waist_night";
    public static final String cMX = "tap_x_night";
    public static final String cMY = "dressup";
    public static final String cMZ = "sleep_idle";
    public static final String cMa = "weather_haze";
    public static final String cMb = "weather_fog";
    public static final String cMc = "random_ask";
    public static final String cMd = "random_cute";
    public static final String cMe = "outdoor";
    public static final String cMf = "eat";
    public static final String cMg = "buy";
    public static final String cMh = "birthday_friend";
    public static final String cMi = "awake";
    public static final String cMj = "error";
    public static final String cMk = "sorry";
    public static final String cMl = "thank";
    public static final String cMm = "lowpower";
    public static final String cMn = "charged";
    public static final String cMo = "network_yes";
    public static final String cMp = "network_no";
    public static final String cMq = "wifi_yes";
    public static final String cMr = "wifi_no";
    public static final String cMs = "go_home";
    public static final String cMt = "sleepy";
    public static final String cMu = "yes";
    public static final String cMv = "resume_short";
    public static final String cMw = "resume_long";
    public static final String cMx = "random_work";
    public static final String cMy = "random_homework";
    public static final String cMz = "morning_resume";
    public static final String cNa = "add_ask";
    public static final String cNb = "sleeping";

    public static boolean hN(@Nullable String str) {
        return TextUtils.equals(str, "idle") || TextUtils.equals(str, cMZ) || TextUtils.equals(str, cNb);
    }

    public static boolean hO(@Nullable String str) {
        return TextUtils.equals(str, cLW) || TextUtils.equals(str, cLX) || TextUtils.equals(str, cLY) || TextUtils.equals(str, cLZ) || TextUtils.equals(str, cMa) || TextUtils.equals(str, cMb);
    }

    public static boolean hP(@Nullable String str) {
        return TextUtils.equals(str, cMp);
    }

    public static boolean hQ(@Nullable String str) {
        return TextUtils.equals(str, cLL);
    }
}
