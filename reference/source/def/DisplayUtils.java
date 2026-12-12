/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bcw
 * 原始类名 : DisplayUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bcw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.os.Build;
import android.util.DisplayMetrics;
import android.view.Display;

/* compiled from: DisplayUtils.java */
/* loaded from: classes3.dex */
public class DisplayUtils {
    private static boolean cEL = false;
    public static int cGQ;
    public static int cGR;
    private static float cGS;
    private static float cGT;

    public static void X(Activity activity) {
        if (cEL) {
            return;
        }
        cEL = true;
        Display defaultDisplay = activity.getWindowManager().getDefaultDisplay();
        DisplayMetrics displayMetrics = new DisplayMetrics();
        if (Build.VERSION.SDK_INT >= 17) {
            defaultDisplay.getRealMetrics(displayMetrics);
        } else {
            defaultDisplay.getMetrics(displayMetrics);
        }
        cGQ = displayMetrics.widthPixels;
        cGR = displayMetrics.heightPixels;
        cGS = displayMetrics.density;
        cGT = displayMetrics.scaledDensity;
    }

    public static int bh(float f) {
        return (int) ((f / cGS) + 0.5f);
    }

    public static int dip2px(float f) {
        return (int) ((f * cGS) + 0.5f);
    }

    public static int bi(float f) {
        return (int) ((f / cGT) + 0.5f);
    }

    public static int bj(float f) {
        return (int) ((f * cGT) + 0.5f);
    }
}
