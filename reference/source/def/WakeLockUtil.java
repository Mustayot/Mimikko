/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bks
 * 原始类名 : WakeLockUtil
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bks.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Build;
import android.os.PowerManager;
import android.support.annotation.NonNull;

/* compiled from: WakeLockUtil.java */
/* loaded from: classes3.dex */
public class WakeLockUtil {
    private static final String TAG = "WakeLockUtil";
    public static final boolean ddL = true;
    private static PowerManager.WakeLock ddM;

    public static void gT(Context context) {
        bjm.d(TAG, "acquireWakeLock");
        if (ddM == null) {
            ddM = ((PowerManager) context.getSystemService("power")).newWakeLock(536870913, "HEMSService");
            if (ddM != null) {
                ddM.acquire();
            }
        }
    }

    public static void axi() {
        bjm.d(TAG, "releaseWakeLock");
        if (ddM != null) {
            if (ddM.isHeld()) {
                try {
                    ddM.release();
                } catch (RuntimeException e) {
                    e.printStackTrace();
                }
            }
            ddM = null;
        }
    }

    public static void gU(Context context) {
        if (((PowerManager) context.getSystemService("power")).isScreenOn()) {
            axi();
        } else {
            gT(context);
        }
    }

    public static boolean gV(@NonNull Context context) {
        PowerManager powerManager = (PowerManager) context.getSystemService("power");
        if (Build.VERSION.SDK_INT < 23 || powerManager == null) {
            return true;
        }
        return powerManager.isIgnoringBatteryOptimizations(context.getPackageName());
    }
}
