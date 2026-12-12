/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.blw
 * 原始类名 : UserConverUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/blw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import com.mimikko.common.config.enums.Career;
import com.mimikko.user.b;

/* compiled from: UserConverUtils.java */
/* loaded from: classes3.dex */
public class UserConverUtils {
    public static String R(Context context, int i) {
        if (i == 1) {
            return context.getString(b.q.gender_male);
        }
        return i == 2 ? context.getString(b.q.gender_female) : "";
    }

    public static int aq(Context context, String str) {
        if (TextUtils.isEmpty(str) || context == null) {
            return 0;
        }
        return str.equals(context.getString(b.q.gender_male)) ? 1 : 2;
    }

    public static String S(Context context, int i) {
        if (i == 0) {
            return context.getString(b.q.career_soho);
        }
        if (i == 1) {
            return context.getString(b.q.career_office);
        }
        return i == 2 ? context.getString(b.q.career_student) : "";
    }

    public static int ar(Context context, String str) {
        if (TextUtils.isEmpty(str) || context == null || str.equals(context.getString(b.q.career_soho))) {
            return 0;
        }
        if (str.equals(context.getString(b.q.career_office))) {
            return 1;
        }
        return str.equals(context.getString(b.q.career_student)) ? 2 : 0;
    }

    public static Career pv(int i) {
        switch (i) {
            case 1:
                return Career.OFFICE;
            case 2:
                return Career.STUDENT;
            default:
                return Career.SOHO;
        }
    }
}
