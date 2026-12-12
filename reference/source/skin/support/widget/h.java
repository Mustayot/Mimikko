package skin.support.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.support.annotation.DrawableRes;
import android.util.AttributeSet;
import android.widget.TextView;
import def.clm;
import def.clw;

/* compiled from: SkinCompatTextHelper.java */
/* loaded from: classes2.dex */
public class h extends c {
    private static final String TAG = "h";
    private int ehs = 0;
    private int eip = 0;
    protected int eiq = 0;
    protected int eir = 0;
    protected int eis = 0;
    protected int eit = 0;
    final TextView mView;

    public static h u(TextView textView) {
        if (Build.VERSION.SDK_INT >= 17) {
            return new i(textView);
        }
        return new h(textView);
    }

    public h(TextView textView) {
        this.mView = textView;
    }

    public void loadFromAttributes(AttributeSet attributeSet, int i) {
        Context context = this.mView.getContext();
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, clm.l.SkinCompatTextHelper, i, 0);
        int resourceId = obtainStyledAttributes.getResourceId(clm.l.SkinCompatTextHelper_android_textAppearance, 0);
        if (obtainStyledAttributes.hasValue(clm.l.SkinCompatTextHelper_android_drawableLeft)) {
            this.eir = obtainStyledAttributes.getResourceId(clm.l.SkinCompatTextHelper_android_drawableLeft, 0);
        }
        if (obtainStyledAttributes.hasValue(clm.l.SkinCompatTextHelper_android_drawableTop)) {
            this.eit = obtainStyledAttributes.getResourceId(clm.l.SkinCompatTextHelper_android_drawableTop, 0);
        }
        if (obtainStyledAttributes.hasValue(clm.l.SkinCompatTextHelper_android_drawableRight)) {
            this.eis = obtainStyledAttributes.getResourceId(clm.l.SkinCompatTextHelper_android_drawableRight, 0);
        }
        if (obtainStyledAttributes.hasValue(clm.l.SkinCompatTextHelper_android_drawableBottom)) {
            this.eiq = obtainStyledAttributes.getResourceId(clm.l.SkinCompatTextHelper_android_drawableBottom, 0);
        }
        obtainStyledAttributes.recycle();
        if (resourceId != 0) {
            TypedArray obtainStyledAttributes2 = context.obtainStyledAttributes(resourceId, clm.l.SkinTextAppearance);
            if (obtainStyledAttributes2.hasValue(clm.l.SkinTextAppearance_android_textColor)) {
                this.ehs = obtainStyledAttributes2.getResourceId(clm.l.SkinTextAppearance_android_textColor, 0);
            }
            if (obtainStyledAttributes2.hasValue(clm.l.SkinTextAppearance_android_textColorHint)) {
                this.eip = obtainStyledAttributes2.getResourceId(clm.l.SkinTextAppearance_android_textColorHint, 0);
            }
            obtainStyledAttributes2.recycle();
        }
        TypedArray obtainStyledAttributes3 = context.obtainStyledAttributes(attributeSet, clm.l.SkinTextAppearance, i, 0);
        if (obtainStyledAttributes3.hasValue(clm.l.SkinTextAppearance_android_textColor)) {
            this.ehs = obtainStyledAttributes3.getResourceId(clm.l.SkinTextAppearance_android_textColor, 0);
        }
        if (obtainStyledAttributes3.hasValue(clm.l.SkinTextAppearance_android_textColorHint)) {
            this.eip = obtainStyledAttributes3.getResourceId(clm.l.SkinTextAppearance_android_textColorHint, 0);
        }
        obtainStyledAttributes3.recycle();
        aeq();
    }

    public void onSetTextAppearance(Context context, int i) {
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(i, clm.l.SkinTextAppearance);
        if (obtainStyledAttributes.hasValue(clm.l.SkinTextAppearance_android_textColor)) {
            this.ehs = obtainStyledAttributes.getResourceId(clm.l.SkinTextAppearance_android_textColor, 0);
        }
        if (obtainStyledAttributes.hasValue(clm.l.SkinTextAppearance_android_textColorHint)) {
            this.eip = obtainStyledAttributes.getResourceId(clm.l.SkinTextAppearance_android_textColorHint, 0);
        }
        obtainStyledAttributes.recycle();
        bcw();
        bcv();
    }

    private void bcv() {
        this.eip = tq(this.eip);
        if (this.eip == clm.d.abc_hint_foreground_material_light || this.eip == 0) {
            return;
        }
        try {
            this.mView.setHintTextColor(clw.getColorStateList(this.mView.getContext(), this.eip));
        } catch (Exception unused) {
        }
    }

    private void bcw() {
        this.ehs = tq(this.ehs);
        if (this.ehs == clm.d.abc_primary_text_disable_only_material_light || this.ehs == clm.d.abc_secondary_text_material_light || this.ehs == 0) {
            return;
        }
        try {
            this.mView.setTextColor(clw.getColorStateList(this.mView.getContext(), this.ehs));
        } catch (Exception unused) {
        }
    }

    public void v(@DrawableRes int i, @DrawableRes int i2, @DrawableRes int i3, @DrawableRes int i4) {
        this.eir = i;
        this.eit = i2;
        this.eis = i3;
        this.eiq = i4;
        bcx();
    }

    public void w(@DrawableRes int i, @DrawableRes int i2, @DrawableRes int i3, @DrawableRes int i4) {
        this.eir = i;
        this.eit = i2;
        this.eis = i3;
        this.eiq = i4;
        bcy();
    }

    protected void bcx() {
        bcy();
    }

    protected void bcy() {
        this.eir = tq(this.eir);
        Drawable as = this.eir != 0 ? clw.as(this.mView.getContext(), this.eir) : null;
        this.eit = tq(this.eit);
        Drawable as2 = this.eit != 0 ? clw.as(this.mView.getContext(), this.eit) : null;
        this.eis = tq(this.eis);
        Drawable as3 = this.eis != 0 ? clw.as(this.mView.getContext(), this.eis) : null;
        this.eiq = tq(this.eiq);
        Drawable as4 = this.eiq != 0 ? clw.as(this.mView.getContext(), this.eiq) : null;
        if (this.eir == 0 && this.eit == 0 && this.eis == 0 && this.eiq == 0) {
            return;
        }
        this.mView.setCompoundDrawablesWithIntrinsicBounds(as, as2, as3, as4);
    }

    public int getTextColorResId() {
        return this.ehs;
    }

    @Override // skin.support.widget.c
    public void aeq() {
        bcx();
        bcw();
        bcv();
    }
}
