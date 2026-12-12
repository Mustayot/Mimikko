/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bjo
 * 原始类名 : PreferenceUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bjo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;
import android.support.annotation.NonNull;

/* compiled from: PreferenceUtils.java */
/* loaded from: classes3.dex */
public class PreferenceUtils {
    public static yw gH(Context context) {
        if (context == null || context.getApplicationContext() == null) {
            return null;
        }
        return yw.b(context.getApplicationContext().getSharedPreferences("mimikko_sp", 0));
    }

    public static SharedPreferences gI(Context context) {
        if (context == null || context.getApplicationContext() == null) {
            return null;
        }
        return context.getApplicationContext().getSharedPreferences("mimikko_sp", 0);
    }

    public static yw gJ(Context context) {
        if (context == null || context.getApplicationContext() == null) {
            return null;
        }
        return yw.b(context.getApplicationContext().getSharedPreferences("mimikko_servant_sp", 0));
    }

    public static SharedPreferences fw(@NonNull Context context) {
        return context.getSharedPreferences("mimikko_servant_sp", 0);
    }

    public static yw gK(Context context) {
        if (context == null || context.getApplicationContext() == null) {
            return null;
        }
        return yw.b(context.getApplicationContext().getSharedPreferences("mimikko_user_sp", 0));
    }

    public static yw gL(Context context) {
        if (context == null || context.getApplicationContext() == null) {
            return null;
        }
        return yw.b(context.getApplicationContext().getSharedPreferences(bjn.cXZ, 0));
    }

    public static SharedPreferences gM(Context context) {
        return context.getSharedPreferences(bjn.cXZ, 0);
    }

    public static SharedPreferences gN(Context context) {
        if (context == null || context.getApplicationContext() == null) {
            return null;
        }
        return context.getApplicationContext().getSharedPreferences("mimikko_user_sp", 0);
    }

    public static SharedPreferences gO(Context context) {
        if (context == null || context.getApplicationContext() == null) {
            return null;
        }
        return context.getApplicationContext().getSharedPreferences(bjn.cYb, 0);
    }
}
