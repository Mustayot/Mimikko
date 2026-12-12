/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awb
 * 原始类名 : Utils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Calendar;
import java.util.TimeZone;

/* compiled from: Utils.java */
/* loaded from: classes3.dex */
public class Utils {
    private static final int bVV = 10000;
    private static final int bVW = 100;
    private static final TimeZone bVX = TimeZone.getTimeZone("Asia/Shanghai");
    private static final Calendar bVY = Calendar.getInstance(bVX);

    public static TimeZone getTimeZone() {
        return bVX;
    }

    public static Calendar getCalendar() {
        return bVY;
    }

    public static int cc(long j) {
        Calendar calendar = bVY;
        calendar.setTimeInMillis(j);
        return a(calendar);
    }

    public static int a(Calendar calendar) {
        int i = calendar.get(1);
        int i2 = calendar.get(2) + 1;
        return (i * bVV) + (i2 * 100) + calendar.get(5);
    }

    public static int cd(long j) {
        Calendar calendar = bVY;
        calendar.setTimeInMillis(j);
        return b(calendar);
    }

    public static int b(Calendar calendar) {
        return (calendar.get(1) * 100) + calendar.get(2) + 1;
    }
}
