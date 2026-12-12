package skin.support.design.widget;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.support.annotation.StyleRes;
import android.support.design.widget.TextInputLayout;
import android.util.AttributeSet;
import android.widget.TextView;
import def.clm;
import def.clw;
import def.cma;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import skin.support.widget.SkinCompatEditText;
import skin.support.widget.a;
import skin.support.widget.c;
import skin.support.widget.g;

/* loaded from: classes2.dex */
public class SkinMaterialTextInputLayout extends TextInputLayout implements g {
    private a cnK;
    private int ehE;
    private int ehF;
    private int ehG;
    private int ehH;
    private int ehI;

    public SkinMaterialTextInputLayout(Context context) {
        this(context, null);
    }

    public SkinMaterialTextInputLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public SkinMaterialTextInputLayout(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.ehE = 0;
        this.ehF = 0;
        this.ehG = 0;
        this.ehH = 0;
        this.ehI = 0;
        this.cnK = new a(this);
        this.cnK.loadFromAttributes(attributeSet, i);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, cma.m.TextInputLayout, i, cma.l.Widget_Design_TextInputLayout);
        if (obtainStyledAttributes.hasValue(cma.m.TextInputLayout_android_textColorHint)) {
            int resourceId = obtainStyledAttributes.getResourceId(cma.m.TextInputLayout_android_textColorHint, 0);
            this.ehH = resourceId;
            this.ehI = resourceId;
            bch();
        }
        to(obtainStyledAttributes.getResourceId(cma.m.TextInputLayout_errorTextAppearance, 0));
        tn(obtainStyledAttributes.getResourceId(cma.m.TextInputLayout_counterTextAppearance, 0));
        this.ehE = obtainStyledAttributes.getResourceId(cma.m.TextInputLayout_passwordToggleDrawable, 0);
        obtainStyledAttributes.recycle();
    }

    private void tn(@StyleRes int i) {
        if (i != 0) {
            TypedArray obtainStyledAttributes = getContext().obtainStyledAttributes(i, clm.l.SkinTextAppearance);
            if (obtainStyledAttributes.hasValue(clm.l.SkinTextAppearance_android_textColor)) {
                this.ehF = obtainStyledAttributes.getResourceId(clm.l.SkinTextAppearance_android_textColor, 0);
            }
            obtainStyledAttributes.recycle();
        }
        bcf();
    }

    @Override // android.support.design.widget.TextInputLayout
    public void setCounterEnabled(boolean z) {
        super.setCounterEnabled(z);
        if (z) {
            bcf();
        }
    }

    private void bcf() {
        TextView counterView;
        this.ehF = c.tq(this.ehF);
        if (this.ehF == 0 || (counterView = getCounterView()) == null) {
            return;
        }
        counterView.setTextColor(clw.getColor(getContext(), this.ehF));
        updateEditTextBackground();
    }

    private TextView getCounterView() {
        try {
            Field declaredField = TextInputLayout.class.getDeclaredField("mCounterView");
            declaredField.setAccessible(true);
            return (TextView) declaredField.get(this);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    @Override // android.support.design.widget.TextInputLayout
    public void setErrorTextAppearance(@StyleRes int i) {
        super.setErrorTextAppearance(i);
        to(i);
    }

    private void to(@StyleRes int i) {
        if (i != 0) {
            TypedArray obtainStyledAttributes = getContext().obtainStyledAttributes(i, clm.l.SkinTextAppearance);
            if (obtainStyledAttributes.hasValue(clm.l.SkinTextAppearance_android_textColor)) {
                this.ehG = obtainStyledAttributes.getResourceId(clm.l.SkinTextAppearance_android_textColor, 0);
            }
            obtainStyledAttributes.recycle();
        }
        bcg();
    }

    @Override // android.support.design.widget.TextInputLayout
    public void setErrorEnabled(boolean z) {
        super.setErrorEnabled(z);
        if (z) {
            bcg();
        }
    }

    private void bcg() {
        TextView errorView;
        this.ehG = c.tq(this.ehG);
        if (this.ehG == 0 || this.ehG == cma.e.design_error || (errorView = getErrorView()) == null) {
            return;
        }
        errorView.setTextColor(clw.getColor(getContext(), this.ehG));
        updateEditTextBackground();
    }

    private TextView getErrorView() {
        try {
            Field declaredField = TextInputLayout.class.getDeclaredField("mErrorView");
            declaredField.setAccessible(true);
            return (TextView) declaredField.get(this);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    private void updateEditTextBackground() {
        try {
            Method declaredMethod = TextInputLayout.class.getDeclaredMethod("updateEditTextBackground", new Class[0]);
            declaredMethod.setAccessible(true);
            declaredMethod.invoke(this, new Object[0]);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void setDefaultTextColor(ColorStateList colorStateList) {
        try {
            Field declaredField = TextInputLayout.class.getDeclaredField("mDefaultTextColor");
            declaredField.setAccessible(true);
            declaredField.set(this, colorStateList);
            bci();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void bch() {
        this.ehH = c.tq(this.ehH);
        if (this.ehH != 0 && this.ehH != cma.e.abc_hint_foreground_material_light) {
            setFocusedTextColor(clw.getColorStateList(getContext(), this.ehH));
            return;
        }
        if (getEditText() != null) {
            int i = 0;
            if (getEditText() instanceof SkinCompatEditText) {
                i = ((SkinCompatEditText) getEditText()).getTextColorResId();
            } else if (getEditText() instanceof SkinMaterialTextInputEditText) {
                i = ((SkinMaterialTextInputEditText) getEditText()).getTextColorResId();
            }
            int tq = c.tq(i);
            if (tq != 0) {
                setFocusedTextColor(clw.getColorStateList(getContext(), tq));
            }
        }
    }

    private void setFocusedTextColor(ColorStateList colorStateList) {
        try {
            Field declaredField = TextInputLayout.class.getDeclaredField("mFocusedTextColor");
            declaredField.setAccessible(true);
            declaredField.set(this, colorStateList);
            bci();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    private void bci() {
        try {
            Method declaredMethod = TextInputLayout.class.getDeclaredMethod("updateLabelState", Boolean.TYPE);
            declaredMethod.setAccessible(true);
            declaredMethod.invoke(this, false);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override // skin.support.widget.g
    public void aeq() {
        bcg();
        bcf();
        bch();
        if (this.cnK != null) {
            this.cnK.aeq();
        }
    }
}
