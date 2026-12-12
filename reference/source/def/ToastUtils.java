/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bht
 * 原始类名 : ToastUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bht.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.StringRes;
import android.view.WindowManager;
import android.widget.Toast;

/* compiled from: ToastUtils.java */
/* loaded from: classes3.dex */
public class ToastUtils {
    private static Toast cTN;

    public static void ad(Context context, String str) {
        b(context, str);
    }

    public static void a(@NonNull Context context, @NonNull CharSequence charSequence, int i) {
        if (cTN != null) {
            cTN.cancel();
            release();
        }
        Toast makeText = Toast.makeText(context.getApplicationContext(), charSequence, 0);
        makeText.setDuration(i);
        makeText.show();
        cTN = makeText;
    }

    public static void release() {
        cTN = null;
    }

    public static void b(@NonNull Context context, @StringRes int i, int i2) {
        a(context, context.getResources().getString(i), i2);
    }

    public static void K(@NonNull Context context, @StringRes int i) {
        L(context, i);
    }

    public static void a(@NonNull Context context, @NonNull CharSequence charSequence) {
        b(context, charSequence);
    }

    public static void b(@NonNull Context context, @NonNull CharSequence charSequence) {
        a(context, charSequence, 0);
    }

    public static void L(@NonNull Context context, @StringRes int i) {
        b(context, context.getResources().getString(i));
    }

    public static void c(@NonNull Context context, @NonNull CharSequence charSequence) {
        a(context, charSequence, 1);
    }

    public static void M(@NonNull Context context, @StringRes int i) {
        c(context, context.getResources().getString(i));
    }

    @Nullable
    public static WindowManager.LayoutParams a(@NonNull Toast toast) {
        try {
            return (WindowManager.LayoutParams) toast.getClass().getMethod("getWindowParams", new Class[0]).invoke(toast, new Object[0]);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
