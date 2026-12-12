/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgr
 * 原始类名 : ColorUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.support.annotation.AttrRes;
import android.support.annotation.ColorInt;
import android.support.annotation.ColorRes;
import android.support.annotation.FloatRange;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.v4.view.ViewCompat;
import com.umeng.socialize.net.dplus.CommonNetImpl;

/* compiled from: ColorUtils.java */
/* loaded from: classes3.dex */
public class ColorUtils {
    private static final int bsT = 16842910;
    private static final int bsU = 16842912;
    private static final int bsV = 16842919;

    @ColorInt
    public static final int cSV = 1318400;
    private static final int cSW = 180;

    public static int nV(@ColorInt int i) {
        return i - cSV;
    }

    @NonNull
    public static ColorStateList s(@AttrRes int i, @ColorInt int i2, @ColorInt int i3) {
        return new ColorStateList(new int[][]{new int[]{-i}, new int[]{i}}, new int[]{i2, i3});
    }

    public static int getColor(@NonNull Context context, @ColorRes int i) {
        return context.getResources().getColor(i);
    }

    @ColorInt
    public static int setAlphaComponent(@ColorInt int i, @IntRange(from = 0, to = 255) int i2) {
        return (i & ViewCompat.MEASURED_SIZE_MASK) | (bha.c(i2, 0, 255) << 24);
    }

    @ColorInt
    public static int l(@ColorInt int i, @FloatRange(from = 0.0d, to = 1.0d) float f) {
        return (i & ViewCompat.MEASURED_SIZE_MASK) | (((int) (bha.b(f, 0.0f, 1.0f) * 255.0f)) << 24);
    }

    public static ColorStateList hz(int i) {
        int i2 = i - (-1728053248);
        return new ColorStateList(new int[][]{new int[]{-16842910, 16842912}, new int[]{-16842910}, new int[]{16842919, -16842912}, new int[]{16842919, 16842912}, new int[]{16842912}, new int[]{-16842912}}, new int[]{i - (-1442840576), -4539718, i2, i2, i | (-16777216), -1118482});
    }

    public static ColorStateList hA(int i) {
        int i2 = i - (-805306368);
        return new ColorStateList(new int[][]{new int[]{-16842910, 16842912}, new int[]{-16842910}, new int[]{16842912, 16842919}, new int[]{-16842912, 16842919}, new int[]{16842912}, new int[]{-16842912}}, new int[]{i - (-520093696), CommonNetImpl.FLAG_AUTH, i2, CommonNetImpl.FLAG_SHARE, i2, CommonNetImpl.FLAG_SHARE});
    }

    public static int nW(int i) {
        double red = Color.red(i);
        Double.isNaN(red);
        double green = Color.green(i);
        Double.isNaN(green);
        double d = (red * 0.3d) + (green * 0.59d);
        double blue = Color.blue(i);
        Double.isNaN(blue);
        return (int) (d + (blue * 0.11d));
    }

    public static boolean nX(int i) {
        return nW(i) >= 180;
    }
}
