package skin.support.widget;

import android.R;
import android.content.Context;
import android.content.res.TypedArray;
import android.support.annotation.DrawableRes;
import android.support.v7.widget.AppCompatCheckedTextView;
import android.util.AttributeSet;
import def.clm;
import def.clw;

/* loaded from: classes2.dex */
public class SkinCompatCheckedTextView extends AppCompatCheckedTextView implements g {
    private static final int[] TINT_ATTRS = {R.attr.checkMark};
    private h cXS;
    private a cnK;
    private int eic;

    public SkinCompatCheckedTextView(Context context) {
        this(context, null);
    }

    public SkinCompatCheckedTextView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, clm.b.checkedTextViewStyle);
    }

    public SkinCompatCheckedTextView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.eic = 0;
        this.cnK = new a(this);
        this.cnK.loadFromAttributes(attributeSet, i);
        this.cXS = h.u(this);
        this.cXS.loadFromAttributes(attributeSet, i);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, TINT_ATTRS, i, 0);
        this.eic = obtainStyledAttributes.getResourceId(0, 0);
        obtainStyledAttributes.recycle();
        bct();
    }

    @Override // android.support.v7.widget.AppCompatCheckedTextView, android.widget.CheckedTextView
    public void setCheckMarkDrawable(@DrawableRes int i) {
        this.eic = i;
        bct();
    }

    @Override // android.view.View
    public void setBackgroundResource(@DrawableRes int i) {
        super.setBackgroundResource(i);
        if (this.cnK != null) {
            this.cnK.onSetBackgroundResource(i);
        }
    }

    @Override // android.widget.TextView
    public void setTextAppearance(int i) {
        setTextAppearance(getContext(), i);
    }

    @Override // android.support.v7.widget.AppCompatCheckedTextView, android.widget.TextView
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

    @Override // skin.support.widget.g
    public void aeq() {
        if (this.cnK != null) {
            this.cnK.aeq();
        }
        if (this.cXS != null) {
            this.cXS.aeq();
        }
        bct();
    }

    private void bct() {
        this.eic = c.tq(this.eic);
        if (this.eic != 0) {
            setCheckMarkDrawable(clw.as(getContext(), this.eic));
        }
    }
}
