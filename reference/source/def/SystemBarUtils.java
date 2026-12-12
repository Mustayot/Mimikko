/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhm
 * 原始类名 : SystemBarUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.TargetApi;
import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.os.Build;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.Window;
import android.view.WindowManager;
import def.R;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/* compiled from: SystemBarUtils.java */
/* loaded from: classes3.dex */
public class SystemBarUtils {
    public static final String cEN = "status_bar_height";
    public static Boolean cTA = null;
    private static Boolean cTB = null;
    private static Boolean cTC = null;
    public static final String cTt = "navigation_bar_height";
    public static final String cTu = "navigation_bar_height_landscape";
    public static final String cTv = "navigation_bar_width";
    public static final String cTw = "config_showNavigationBar";
    public static String cTx;
    public static Boolean cTy;
    public static int cTz;

    static {
        String str = bhn.get("ro.miui.ui.version.name", "");
        cTB = Boolean.valueOf("V6".equals(str) || "V7".equals(str) || "V8".equals(str));
        cTx = bhn.get("qemu.hw.mainkeys", "");
    }

    public static void ac(@NonNull Activity activity) {
        Window window = activity.getWindow();
        if (Build.VERSION.SDK_INT >= 21) {
            window.clearFlags(67108864);
            window.addFlags(Integer.MIN_VALUE);
            window.setStatusBarColor(0);
            window.getDecorView().setSystemUiVisibility(window.getDecorView().getSystemUiVisibility() | 1024 | 256);
            return;
        }
        window.addFlags(67108864);
    }

    public static void e(@NonNull Window window) {
        if (Build.VERSION.SDK_INT >= 21) {
            window.clearFlags(134217728);
            window.addFlags(Integer.MIN_VALUE);
            window.getDecorView().setSystemUiVisibility(window.getDecorView().getSystemUiVisibility() | 512 | 256);
            window.setNavigationBarColor(0);
            return;
        }
        window.addFlags(134217728);
    }

    public static void ad(@NonNull Activity activity) {
        e(activity.getWindow());
    }

    public static boolean aua() {
        return cTB.booleanValue() || aub().booleanValue() || Build.VERSION.SDK_INT >= 23;
    }

    public static boolean h(@NonNull Activity activity, boolean z) {
        return a(activity.getWindow(), z);
    }

    public static boolean a(@NonNull Window window, boolean z) {
        if (Build.VERSION.SDK_INT < 19) {
            return false;
        }
        if (cTB.booleanValue()) {
            return b(window, z);
        }
        if (aub().booleanValue()) {
            return c(window, z);
        }
        if (Build.VERSION.SDK_INT >= 23) {
            window.addFlags(Integer.MIN_VALUE);
            window.clearFlags(67108864);
            View decorView = window.getDecorView();
            int systemUiVisibility = decorView.getSystemUiVisibility();
            decorView.setSystemUiVisibility(z ? systemUiVisibility | 8192 : systemUiVisibility & (-8193));
            return true;
        }
        if (Build.VERSION.SDK_INT < 21) {
            return false;
        }
        window.clearFlags(67108864);
        return false;
    }

    private static Boolean aub() {
        if (Build.VERSION.SDK_INT >= 23) {
            return false;
        }
        if (cTC == null) {
            try {
                Field declaredField = WindowManager.LayoutParams.class.getDeclaredField("MEIZU_FLAG_DARK_STATUS_BAR_ICON");
                boolean z = true;
                declaredField.setAccessible(true);
                if (declaredField.getInt(null) == 0) {
                    z = false;
                }
                cTC = Boolean.valueOf(z);
            } catch (Exception unused) {
                cTC = false;
            }
        }
        return cTC;
    }

    private static boolean b(Window window, boolean z) {
        if (window != null) {
            Class<?> cls = window.getClass();
            try {
                Class<?> cls2 = Class.forName("android.view.MiuiWindowManager$LayoutParams");
                int i = cls2.getField("EXTRA_FLAG_STATUS_BAR_DARK_MODE").getInt(cls2);
                Method method = cls.getMethod("setExtraFlags", Integer.TYPE, Integer.TYPE);
                if (z) {
                    method.invoke(window, Integer.valueOf(i), Integer.valueOf(i));
                } else {
                    method.invoke(window, 0, Integer.valueOf(i));
                }
                return true;
            } catch (Exception unused) {
            }
        }
        return false;
    }

    private static boolean c(Window window, boolean z) {
        if (window != null) {
            try {
                WindowManager.LayoutParams attributes = window.getAttributes();
                Field declaredField = WindowManager.LayoutParams.class.getDeclaredField("MEIZU_FLAG_DARK_STATUS_BAR_ICON");
                Field declaredField2 = WindowManager.LayoutParams.class.getDeclaredField("meizuFlags");
                declaredField.setAccessible(true);
                declaredField2.setAccessible(true);
                int i = declaredField.getInt(null);
                int i2 = declaredField2.getInt(attributes);
                declaredField2.setInt(attributes, z ? i2 | i : (i ^ (-1)) & i2);
                window.setAttributes(attributes);
                return true;
            } catch (Exception unused) {
            }
        }
        return false;
    }

    public static void i(@NonNull Activity activity, boolean z) {
        d(activity.getWindow(), z);
    }

    public static void d(@Nullable Window window, boolean z) {
        if (window == null || !gr(window.getContext()).booleanValue()) {
            return;
        }
        if (Build.VERSION.SDK_INT >= 26) {
            a(window, z, 16);
        } else if (aud().booleanValue()) {
            a(window, z, cTz);
        }
    }

    public static boolean auc() {
        return Build.VERSION.SDK_INT >= 26 || aud().booleanValue();
    }

    private static Boolean aud() {
        if (cTA == null) {
            try {
                cTz = View.class.getField("SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR").getInt(View.class);
            } catch (Exception e) {
                e.printStackTrace();
                cTz = 0;
            }
            cTA = Boolean.valueOf(cTz != 0);
        }
        return cTA;
    }

    private static void a(@NonNull Window window, boolean z, int i) {
        View decorView = window.getDecorView();
        int systemUiVisibility = decorView.getSystemUiVisibility();
        decorView.setSystemUiVisibility(z ? systemUiVisibility | i : (i ^ (-1)) & systemUiVisibility);
    }

    public static Boolean gr(@NonNull Context context) {
        if (cTy != null) {
            return cTy;
        }
        Resources resources = context.getResources();
        int identifier = resources.getIdentifier(cTw, "bool", "android");
        boolean z = true;
        if (identifier != 0) {
            boolean z2 = resources.getBoolean(identifier);
            if ("1".equals(cTx)) {
                z = false;
            } else if (!"0".equals(cTx)) {
                z = z2;
            }
            cTy = Boolean.valueOf(z);
            return cTy;
        }
        cTy = Boolean.valueOf(!ViewConfiguration.get(context).hasPermanentMenuKey());
        return cTy;
    }

    public static int fn(Context context) {
        return a(context.getResources(), "status_bar_height");
    }

    @TargetApi(14)
    public static int gs(Context context) {
        Resources resources = context.getResources();
        if (gr(context).booleanValue()) {
            return a(resources, resources.getConfiguration().orientation == 1 ? cTt : cTu);
        }
        return 0;
    }

    @TargetApi(14)
    public static int gt(Context context) {
        Resources resources = context.getResources();
        if (gr(context).booleanValue()) {
            return a(resources, cTv);
        }
        return 0;
    }

    public static int a(Resources resources, String str) {
        int identifier = resources.getIdentifier(str, "dimen", "android");
        if (identifier > 0) {
            return resources.getDimensionPixelSize(identifier);
        }
        return 0;
    }

    public static int gu(Context context) {
        TypedValue typedValue = new TypedValue();
        context.getTheme().resolveAttribute(bfp.c.actionBarSize, typedValue, true);
        return TypedValue.complexToDimensionPixelSize(typedValue.data, context.getResources().getDisplayMetrics());
    }
}
