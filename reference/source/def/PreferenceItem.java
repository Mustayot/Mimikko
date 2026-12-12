/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bit
 * 原始类名 : PreferenceItem
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bit.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Intent;
import android.support.annotation.ColorInt;
import android.support.annotation.DrawableRes;
import android.support.annotation.IdRes;
import android.support.annotation.LayoutRes;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import def.R;
import def.MenuPreferenceItem;
import def.SeekBarPreferenceItem;

/* compiled from: PreferenceItem.java */
/* loaded from: classes3.dex */
public class PreferenceItem {
    public static final int cXc = 0;
    public static final int cXd = 1;

    @LayoutRes
    public int cWW;
    public String cXe;

    @ColorInt
    protected int cXf;
    public boolean cXg;
    public boolean cXh;

    @LayoutRes
    public int cXj;

    @IdRes
    public int cXk;
    private Object cXl;
    protected boolean enable;

    @DrawableRes
    public int iconResId;
    public Intent intent;
    public String summary;
    public String title;
    public int ze;
    private boolean cXi = true;
    private boolean aGi = true;

    public boolean auI() {
        return false;
    }

    public static bit iy(String str) {
        return a(str, false, bic.l.preference_category);
    }

    public static bit auS() {
        return a("", false, 0);
    }

    public static bit a(bit bitVar, @DrawableRes int i, String str, String str2, Intent intent) {
        if (bitVar == null) {
            bitVar = new PreferenceItem();
        }
        bitVar.cXj = bic.l.preference_item;
        bitVar.ze = 0;
        bitVar.cXh = false;
        bitVar.iconResId = i;
        bitVar.title = str;
        bitVar.summary = str2;
        bitVar.cXg = true;
        bitVar.enable = true;
        bitVar.intent = intent;
        return bitVar;
    }

    public static bit a(@DrawableRes int i, String str, String str2, Intent intent) {
        return a((bit) null, i, str, str2, intent);
    }

    public static bit a(bit bitVar, @LayoutRes int i) {
        bit a = a(bitVar, 0, (String) null, (String) null, (Intent) null);
        a.cXj = i;
        a.ze = 0;
        a.cXh = false;
        return a;
    }

    public static biw a(@DrawableRes int i, String str, String str2, @LayoutRes int i2, @IdRes int i3) {
        biw biwVar = (biw) a(new TwoStatePreferenceItem(), i, str, str2, (Intent) null);
        biwVar.cXj = bic.l.preference_item;
        biwVar.cWW = i2;
        biwVar.cXk = i3;
        return biwVar;
    }

    public static biw b(@DrawableRes int i, String str, String str2) {
        biw biwVar = (biw) a(new TwoStatePreferenceItem(), i, str, str2, (Intent) null);
        biwVar.cXj = bic.l.preference_item;
        biwVar.cWW = bic.l.preference_item_widget_switch;
        biwVar.cXk = bic.i.switch_button;
        return biwVar;
    }

    public static biw a(String str, String str2, boolean z, boolean z2, Object obj) {
        biw b = b(0, str, str2);
        b.setChecked(z);
        b.setEnable(z2);
        b.aQ(obj);
        return b;
    }

    public static biw a(String str, boolean z, boolean z2, Object obj) {
        return a(str, (String) null, z, z2, obj);
    }

    public static biq a(@DrawableRes int i, String str, String[] strArr, int i2, @Nullable biq.a aVar) {
        biq biqVar = (biq) a(new MenuPreferenceItem(), i, str, (String) null, (Intent) null);
        biqVar.cXj = bic.l.preference_item;
        biqVar.l(strArr);
        biqVar.setValue(i2);
        biqVar.a(aVar);
        return biqVar;
    }

    public static biq a(@DrawableRes int i, String str, @NonNull SparseArray<String> sparseArray, int i2, @Nullable biq.a aVar) {
        biq biqVar = (biq) a(new MenuPreferenceItem(), i, str, (String) null, (Intent) null);
        biqVar.cXj = bic.l.preference_item;
        biqVar.c(sparseArray);
        biqVar.setValue(i2);
        biqVar.a(aVar);
        return biqVar;
    }

    public static biv a(@DrawableRes int i, String str, int i2, int i3, int i4, biv.a aVar) {
        biv bivVar = (biv) a(new SeekBarPreferenceItem(i2, i3, i4, aVar), i, str, (String) null, (Intent) null);
        bivVar.cXg = false;
        bivVar.cXj = bic.l.preference_item_seekbar;
        return bivVar;
    }

    public void setEnable(boolean z) {
        this.enable = z;
    }

    public boolean isEnable() {
        return this.enable;
    }

    public void setTintColor(@ColorInt int i) {
        this.cXf = i;
    }

    public void eN(boolean z) {
        this.cXi = z;
    }

    public void setSummary(String str) {
        this.summary = str;
    }

    private void a(TextView textView, String str) {
        if (textView != null) {
            textView.setVisibility(TextUtils.isEmpty(str) ? 8 : 0);
            textView.setText(str);
        }
    }

    private void b(TextView textView, String str) {
        if (textView != null) {
            textView.setText(str);
        }
    }

    private void i(View view, boolean z) {
        view.setEnabled(z);
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
                i(viewGroup.getChildAt(childCount), z);
            }
        }
    }

    public void a(biu biuVar) {
        biuVar.itemView.setVisibility(isVisible() ? 0 : 8);
        biuVar.cXh = this.cXh;
        biuVar.itemView.setClickable(this.cXg);
        if (biuVar.icon != null && biuVar.cXn != null) {
            if (this.iconResId != 0 && this.cXi) {
                biuVar.icon.setVisibility(0);
                biuVar.cXn.setVisibility(0);
                biuVar.icon.setImageResource(this.iconResId);
                if (this.cXf != 0) {
                    bhs.a(biuVar.icon, this.cXf);
                }
            } else {
                biuVar.icon.setVisibility(8);
                biuVar.cXn.setVisibility(8);
            }
        }
        b(biuVar.car, this.title);
        a(biuVar.cXm, this.summary);
        if (biuVar.car != null) {
            biuVar.car.setContentDescription(this.summary);
        }
        i(biuVar.itemView, isEnable());
    }

    public static bit a(String str, boolean z, @LayoutRes int i) {
        bil bilVar = new CategoryPreferenceItem();
        bilVar.ze = 1;
        bilVar.cXh = true;
        bilVar.title = str;
        bilVar.cXg = z;
        bilVar.cXj = i;
        return bilVar;
    }

    public static bit iz(String str) {
        return a(str, false, bic.l.preference_category_no_icon);
    }

    public static bip a(@DrawableRes int i, String str, String str2, String str3, @LayoutRes int i2, @LayoutRes int i3, @IdRes int i4, Intent intent, String str4) {
        bip bipVar = (bip) a(new HorizontalPreferenceItem(), i, str, str2, intent);
        bipVar.cXj = i2;
        bipVar.cXe = str4;
        bipVar.cWW = i3;
        bipVar.cXk = i4;
        bipVar.setValue(str3);
        return bipVar;
    }

    public static bit c(@DrawableRes int i, String str, String str2) {
        return a(i, str, str2, null, bic.l.preference_item_horizontal, 0, 0, null, null);
    }

    public static bip a(@DrawableRes int i, String str, String str2, String str3, Intent intent, String str4) {
        return a(i, str, str2, str3, bic.l.preference_item, bic.l.preference_item_horizontal_widget, bic.i.value, intent, str4);
    }

    public static bip a(@DrawableRes int i, String str, String str2, String str3, Intent intent) {
        return a(i, str, str2, str3, intent, (String) null);
    }

    public static bip a(@DrawableRes int i, String str, String str2, String str3, String str4) {
        return a(i, str, str2, str3, (Intent) null, str4);
    }

    public static bip a(@DrawableRes int i, String str, String str2, String str3) {
        return a(i, str, str2, str3, (Intent) null, (String) null);
    }

    public Object auT() {
        return this.cXl;
    }

    public void aQ(Object obj) {
        this.cXl = obj;
    }

    public boolean isVisible() {
        return this.aGi;
    }

    public void setVisible(boolean z) {
        this.aGi = z;
    }
}
