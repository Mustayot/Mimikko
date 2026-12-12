package skin.support.widget;

import android.content.Context;
import android.support.annotation.DrawableRes;
import android.support.v7.widget.AppCompatRadioButton;
import android.util.AttributeSet;
import def.clm;

/* loaded from: classes2.dex */
public class SkinCompatRadioButton extends AppCompatRadioButton implements g {
    private h cXS;
    private a cnK;
    private b eib;

    public SkinCompatRadioButton(Context context) {
        this(context, null);
    }

    public SkinCompatRadioButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, clm.b.radioButtonStyle);
    }

    public SkinCompatRadioButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.eib = new b(this);
        this.eib.loadFromAttributes(attributeSet, i);
        this.cXS = h.u(this);
        this.cXS.loadFromAttributes(attributeSet, i);
        this.cnK = new a(this);
        this.cnK.loadFromAttributes(attributeSet, i);
    }

    @Override // android.support.v7.widget.AppCompatRadioButton, android.widget.CompoundButton
    public void setButtonDrawable(@DrawableRes int i) {
        super.setButtonDrawable(i);
        if (this.eib != null) {
            this.eib.setButtonDrawable(i);
        }
    }

    @Override // android.widget.TextView
    public void setTextAppearance(int i) {
        setTextAppearance(getContext(), i);
    }

    @Override // android.widget.TextView
    public void setTextAppearance(Context context, int i) {
        super.setTextAppearance(context, i);
        if (this.cXS != null) {
            this.cXS.onSetTextAppearance(context, i);
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesRelativeWithIntrinsicBounds(@DrawableRes int i, @DrawableRes int i2, @DrawableRes int i3, @DrawableRes int i4) {
        super.setCompoundDrawablesRelativeWithIntrinsicBounds(i, i2, i3, i4);
        if (this.cXS != null) {
            this.cXS.v(i, i2, i3, i4);
        }
    }

    @Override // android.widget.TextView
    public void setCompoundDrawablesWithIntrinsicBounds(@DrawableRes int i, @DrawableRes int i2, @DrawableRes int i3, @DrawableRes int i4) {
        super.setCompoundDrawablesWithIntrinsicBounds(i, i2, i3, i4);
        if (this.cXS != null) {
            this.cXS.w(i, i2, i3, i4);
        }
    }

    @Override // android.view.View
    public void setBackgroundResource(int i) {
        super.setBackgroundResource(i);
        if (this.cnK != null) {
            this.cnK.onSetBackgroundResource(i);
        }
    }

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.cnK != null) {
            this.cnK.aeq();
        }
        if (this.eib != null) {
            this.eib.aeq();
        }
        if (this.cXS != null) {
            this.cXS.aeq();
        }
    }
}
