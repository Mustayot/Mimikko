/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhd
 * 原始类名 : NotchUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Build;
import android.support.annotation.NonNull;
import android.view.Window;
import android.view.WindowManager;
import java.lang.reflect.InvocationTargetException;

/* compiled from: NotchUtils.java */
/* loaded from: classes3.dex */
public class NotchUtils {
    private static final String TAG = "NotchUtils";
    private static Boolean cTg;
    private static Boolean cTh;
    private static Boolean cTi;
    private static Boolean cTj;

    public static void d(@NonNull Window window) {
        if (Build.VERSION.SDK_INT >= 28) {
            WindowManager.LayoutParams attributes = window.getAttributes();
            if (attributes != null) {
                attributes.layoutInDisplayCutoutMode = 1;
                window.setAttributes(attributes);
                return;
            }
            return;
        }
        if (atX()) {
            try {
                Window.class.getMethod("addExtraFlags", Integer.TYPE).invoke(window, 1792);
            } catch (Exception unused) {
                bgl.i(TAG, "addExtraFlags not found.");
            }
        } else if (atY()) {
            WindowManager.LayoutParams attributes2 = window.getAttributes();
            try {
                Class<?> cls = Class.forName("com.huawei.android.view.LayoutParamsEx");
                cls.getMethod("addHwFlags", Integer.TYPE).invoke(cls.getConstructor(WindowManager.LayoutParams.class).newInstance(attributes2), 65536);
            } catch (ClassNotFoundException | IllegalAccessException | InstantiationException | NoSuchMethodException | InvocationTargetException unused2) {
                bgl.e("test", "hw add notch screen flag api error");
            } catch (Exception unused3) {
                bgl.e("test", "other Exception");
            }
        }
    }

    private static boolean atX() {
        if (cTg == null) {
            cTg = Boolean.valueOf("1".equals(bhn.get("ro.miui.notch", "0")));
        }
        return cTg.booleanValue();
    }

    public static boolean atY() {
        if (cTh == null) {
            try {
                Class<?> loadClass = Thread.currentThread().getContextClassLoader().loadClass("com.huawei.android.util.HwNotchSizeUtil");
                cTh = Boolean.valueOf(((Boolean) loadClass.getMethod("hasEmuiNotch", new Class[0]).invoke(loadClass, new Object[0])).booleanValue());
            } catch (Exception unused) {
                cTh = false;
            }
        }
        return cTh.booleanValue();
    }

    public static boolean atZ() {
        if (cTi == null) {
            try {
                Class<?> loadClass = Thread.currentThread().getContextClassLoader().loadClass("android.util.FtFeature");
                cTi = Boolean.valueOf(((Boolean) loadClass.getMethod("isFeatureSupport", Integer.TYPE).invoke(loadClass, 32)).booleanValue());
            } catch (Exception unused) {
                cTi = false;
            }
        }
        return cTi.booleanValue();
    }

    public static boolean gi(Context context) {
        if (cTj == null) {
            cTj = Boolean.valueOf(context.getPackageManager().hasSystemFeature("com.oppo.feature.screen.heteromorphism"));
        }
        return cTj.booleanValue();
    }
}
