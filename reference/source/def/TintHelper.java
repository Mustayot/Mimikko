/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhs
 * 原始类名 : TintHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.res.ColorStateList;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.support.v4.graphics.drawable.DrawableCompat;
import android.support.v4.view.ViewCompat;
import android.support.v4.widget.CompoundButtonCompat;
import android.support.v4.widget.ImageViewCompat;
import android.support.v7.widget.SwitchCompat;
import android.view.View;
import android.widget.CompoundButton;
import android.widget.ImageView;
import android.widget.ProgressBar;
import android.widget.SeekBar;
import android.widget.TextView;
import com.mimikko.mimikkoui.toolkit.widget.SwitchButton;
import com.mimikko.mimikkoui.toolkit.widget.VectorCompatTextView;
import def.R;

/* compiled from: TintHelper.java */
/* loaded from: classes3.dex */
public class TintHelper {
    public static void x(@NonNull View view, @ColorInt int i) {
        ViewCompat.setBackgroundTintList(view, ColorStateList.valueOf(i));
    }

    public static void a(@NonNull View view, @NonNull ColorStateList colorStateList) {
        ViewCompat.setBackgroundTintList(view, colorStateList);
    }

    public static void a(@NonNull CompoundButton compoundButton, @ColorInt int i) {
        CompoundButtonCompat.setButtonTintList(compoundButton, ColorStateList.valueOf(i));
    }

    public static void a(@NonNull CompoundButton compoundButton, @NonNull ColorStateList colorStateList) {
        CompoundButtonCompat.setButtonTintList(compoundButton, colorStateList);
    }

    public static void a(@NonNull ImageView imageView, @ColorInt int i) {
        a(imageView, ColorStateList.valueOf(i));
    }

    public static void a(@NonNull ImageView imageView, ColorStateList colorStateList) {
        ImageViewCompat.setImageTintList(imageView, colorStateList);
    }

    public static void a(@NonNull TextView textView, @ColorInt int i) {
        a(textView, ColorStateList.valueOf(i));
    }

    public static void a(@NonNull TextView textView, @NonNull ColorStateList colorStateList) {
        if (Build.VERSION.SDK_INT >= 23) {
            textView.setCompoundDrawableTintList(colorStateList);
            return;
        }
        if (textView instanceof VectorCompatTextView) {
            ((VectorCompatTextView) textView).setDrawableTint(colorStateList);
            return;
        }
        Drawable[] compoundDrawables = textView.getCompoundDrawables();
        if (a(compoundDrawables, colorStateList)) {
            textView.setCompoundDrawables(compoundDrawables[0], compoundDrawables[1], compoundDrawables[2], compoundDrawables[3]);
            return;
        }
        Drawable[] compoundDrawablesRelative = textView.getCompoundDrawablesRelative();
        if (a(compoundDrawablesRelative, colorStateList)) {
            textView.setCompoundDrawablesRelative(compoundDrawablesRelative[0], compoundDrawablesRelative[1], compoundDrawablesRelative[2], compoundDrawablesRelative[3]);
        }
    }

    private static boolean a(Drawable[] drawableArr, @NonNull ColorStateList colorStateList) {
        boolean z = false;
        for (int i = 0; i < drawableArr.length; i++) {
            Drawable drawable = drawableArr[i];
            if (drawable != null) {
                drawableArr[i] = a(drawable, colorStateList);
                z = true;
            }
        }
        return z;
    }

    public static Drawable c(@NonNull Drawable drawable, int i) {
        return a(drawable, ColorStateList.valueOf(i));
    }

    public static Drawable a(@NonNull Drawable drawable, @NonNull ColorStateList colorStateList) {
        Drawable.ConstantState constantState = drawable.getConstantState();
        Drawable mutate = DrawableCompat.wrap(constantState == null ? drawable : constantState.newDrawable()).mutate();
        mutate.setBounds(0, 0, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
        DrawableCompat.setTintList(mutate, colorStateList);
        return mutate;
    }

    public static void a(@NonNull ProgressBar progressBar, @ColorInt int i) {
        if (Build.VERSION.SDK_INT >= 21) {
            progressBar.setIndeterminateTintList(ColorStateList.valueOf(i));
            return;
        }
        Drawable indeterminateDrawable = progressBar.getIndeterminateDrawable();
        if (indeterminateDrawable != null) {
            progressBar.setIndeterminateDrawable(c(indeterminateDrawable, i));
        }
    }

    public static void b(@NonNull ProgressBar progressBar, @ColorInt int i) {
        if (Build.VERSION.SDK_INT >= 21) {
            progressBar.setProgressTintList(ColorStateList.valueOf(i));
            progressBar.setProgressBackgroundTintList(ColorStateList.valueOf(i));
        } else {
            Drawable progressDrawable = progressBar.getProgressDrawable();
            if (progressDrawable != null) {
                progressBar.setProgressDrawable(c(progressDrawable, i));
            }
        }
    }

    public static void a(SwitchCompat switchCompat, @ColorInt int i) {
        switchCompat.setThumbTintList(bgr.hz(i));
        switchCompat.setTrackTintList(bgr.hA(i));
    }

    public static void a(SwitchButton switchButton, @ColorInt int i, boolean z) {
        int color;
        int color2;
        int i2 = i - (-1728053248);
        if (z) {
            color = switchButton.getResources().getColor(bfp.e.switch_back_unchecked_color);
        } else {
            color = switchButton.getResources().getColor(bfp.e.switch_back_unchecked_color_custom);
        }
        if (z) {
            color2 = switchButton.getResources().getColor(bfp.e.switch_button_unchecked_color);
        } else {
            color2 = switchButton.getResources().getColor(bfp.e.switch_button_unchecked_color_custom);
        }
        switchButton.setSwitchBackgroundColor(i2, color);
        switchButton.setSwitchButtonColor(i, color2);
    }

    public static void a(SeekBar seekBar, @ColorInt int i) {
        if (Build.VERSION.SDK_INT >= 21) {
            seekBar.setProgressTintList(ColorStateList.valueOf(i));
            seekBar.setThumbTintList(ColorStateList.valueOf(i));
        } else {
            seekBar.getProgressDrawable().setColorFilter(new PorterDuffColorFilter(i, PorterDuff.Mode.SRC_IN));
            seekBar.getThumb().setColorFilter(new PorterDuffColorFilter(i, PorterDuff.Mode.SRC_IN));
        }
    }
}
