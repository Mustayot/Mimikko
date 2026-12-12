/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhh
 * 原始类名 : ProcessInfoUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Process;
import android.support.annotation.NonNull;
import android.text.TextUtils;
import java.util.List;

/* compiled from: ProcessInfoUtil.java */
/* loaded from: classes3.dex */
public class ProcessInfoUtil {
    private static final String TAG = "ProcessInfoUtil";
    private static Boolean cOA;
    private static String cOt;

    public static String fu(Context context) {
        if (cOt != null) {
            return cOt;
        }
        int myPid = Process.myPid();
        ActivityManager activityManager = (ActivityManager) context.getSystemService("activity");
        List<ActivityManager.RunningAppProcessInfo> runningAppProcesses = activityManager != null ? activityManager.getRunningAppProcesses() : null;
        if (runningAppProcesses == null) {
            return null;
        }
        for (ActivityManager.RunningAppProcessInfo runningAppProcessInfo : runningAppProcesses) {
            if (runningAppProcessInfo.pid == myPid) {
                String str = runningAppProcessInfo.processName;
                bgl.d(TAG, "getCurrentProcessName=" + str);
                cOt = str;
                return str;
            }
        }
        return "";
    }

    public static String N(Context context, String str) {
        if (context == null) {
            return "";
        }
        return context.getPackageName() + str;
    }

    public static boolean aa(@NonNull Context context, String str) {
        return TextUtils.equals(fu(context), context.getPackageName() + str);
    }

    public static boolean fv(@NonNull Context context) {
        if (cOA == null) {
            String fu = fu(context);
            cOA = fu != null ? Boolean.valueOf(TextUtils.equals(fu, context.getPackageName())) : null;
        }
        if (cOA != null) {
            return cOA.booleanValue();
        }
        return true;
    }
}
