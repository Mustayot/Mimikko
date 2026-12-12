/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bap
 * 原始类名 : DateUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bap.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import def.R;
import java.util.Calendar;
import java.util.Date;

/* compiled from: DateUtil.java */
/* loaded from: classes3.dex */
public class DateUtil {
    public static String eM(Context context) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(new Date());
        String[] stringArray = context.getResources().getStringArray(bak.c.CurrentTimes);
        int i = calendar.get(11);
        if (i < 4) {
            return stringArray[0];
        }
        if (i < 6) {
            return stringArray[1];
        }
        if (i < 11) {
            return stringArray[2];
        }
        if (i < 13) {
            return stringArray[3];
        }
        if (i < 16) {
            return stringArray[4];
        }
        return stringArray[5];
    }
}
