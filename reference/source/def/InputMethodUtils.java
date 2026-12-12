/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgx
 * 原始类名 : InputMethodUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.NonNull;
import android.view.View;
import android.view.inputmethod.InputMethodManager;

/* compiled from: InputMethodUtils.java */
/* loaded from: classes3.dex */
public class InputMethodUtils {
    private static final String TAG = "InputMethodUtils";

    public static InputMethodManager gd(@NonNull Context context) {
        return (InputMethodManager) context.getSystemService("input_method");
    }

    public static void bY(@NonNull View view) {
        try {
            InputMethodManager gd = gd(view.getContext());
            if (gd != null) {
                gd.showSoftInput(view, 0);
            }
        } catch (Exception e) {
            bgl.e(TAG, "show ", e);
        }
    }

    public static void hide(@NonNull View view) {
        try {
            InputMethodManager gd = gd(view.getContext());
            if (gd != null) {
                gd.hideSoftInputFromWindow(view.getWindowToken(), 0);
            }
        } catch (Exception e) {
            bgl.e(TAG, "hide : ", e);
        }
    }

    public static boolean ge(@NonNull Context context) {
        InputMethodManager gd = gd(context);
        return gd != null && gd.isActive();
    }
}
