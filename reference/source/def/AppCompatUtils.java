/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgo
 * 原始类名 : AppCompatUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.support.annotation.AttrRes;
import android.support.annotation.DrawableRes;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.support.v7.appcompat.R;
import android.support.v7.content.res.AppCompatResources;

/* compiled from: AppCompatUtils.java */
/* loaded from: classes3.dex */
public class AppCompatUtils {
    public static final int INVALID_ID = 0;
    private static final int[] APPCOMPAT_CHECK_ATTRS = {R.attr.colorPrimary};
    private static final int[] TEMP_ARRAY = new int[1];

    public static Drawable getDrawable(@NonNull Context context, @DrawableRes int i) {
        if (Build.VERSION.SDK_INT > 21) {
            return ContextCompat.getDrawable(context, i);
        }
        return AppCompatResources.getDrawable(context, i);
    }

    public static void checkAppCompatTheme(Context context) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(APPCOMPAT_CHECK_ATTRS);
        boolean z = !obtainStyledAttributes.hasValue(0);
        obtainStyledAttributes.recycle();
        if (z) {
            throw new IllegalArgumentException("You need to use a Theme.AppCompat theme (or descendant) with the design library.");
        }
    }

    public static int a(@NonNull Context context, int[] iArr) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(iArr);
        int resourceId = obtainStyledAttributes.getResourceId(0, 0);
        obtainStyledAttributes.recycle();
        return resourceId;
    }

    public static int G(@NonNull Context context, @AttrRes int i) {
        TEMP_ARRAY[0] = i;
        return a(context, TEMP_ARRAY);
    }

    public static int getThemeAttrColor(@NonNull Context context, @AttrRes int i) {
        return ContextCompat.getColor(context, G(context, i));
    }

    public static Drawable H(@NonNull Context context, @AttrRes int i) {
        return getDrawable(context, G(context, i));
    }
}
