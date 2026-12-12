package com.mimikko.mimikkoui.ui_toolkit_library.button;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.support.annotation.ColorInt;
import android.support.annotation.FloatRange;
import android.support.annotation.IntRange;
import android.support.v7.appcompat.R;
import android.util.AttributeSet;
import def.bic;
import skin.support.widget.SkinCompatButton;

/* loaded from: classes2.dex */
public class StateButton extends SkinCompatButton {
    private int cWd;
    private int cWe;
    private int cWf;
    ColorStateList cWg;
    private boolean cWh;
    private float cWi;
    private float cWj;
    private int cWk;
    private int cWl;
    private int cWm;
    private int cWn;
    private int cWo;
    private int cWp;
    private int cWq;
    private int cWr;
    private int cWs;
    private GradientDrawable cWt;
    private GradientDrawable cWu;
    private GradientDrawable cWv;
    private int[][] cWw;
    StateListDrawable cWx;
    private int mDuration;
    private float mRadius;

    public StateButton(Context context) {
        this(context, null);
    }

    public StateButton(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.buttonStyle);
    }

    public StateButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cWd = 0;
        this.cWe = 0;
        this.cWf = 0;
        this.mDuration = 0;
        this.mRadius = 0.0f;
        this.cWi = 0.0f;
        this.cWj = 0.0f;
        this.cWk = 0;
        this.cWl = 0;
        this.cWm = 0;
        this.cWn = 0;
        this.cWo = 0;
        this.cWp = 0;
        this.cWq = 0;
        this.cWr = 0;
        this.cWs = 0;
        setup(attributeSet);
    }

    private void setup(AttributeSet attributeSet) {
        this.cWw = new int[4][];
        Drawable background = getBackground();
        if (background != null && (background instanceof StateListDrawable)) {
            this.cWx = (StateListDrawable) background;
        } else {
            this.cWx = new StateListDrawable();
        }
        this.cWt = new GradientDrawable();
        this.cWu = new GradientDrawable();
        this.cWv = new GradientDrawable();
        this.cWw[0] = new int[]{android.R.attr.state_enabled, android.R.attr.state_pressed};
        this.cWw[1] = new int[]{android.R.attr.state_enabled, android.R.attr.state_focused};
        this.cWw[3] = new int[]{-16842910};
        this.cWw[2] = new int[]{android.R.attr.state_enabled};
        TypedArray obtainStyledAttributes = getContext().obtainStyledAttributes(attributeSet, bic.o.StateButton);
        this.cWg = getTextColors();
        int colorForState = this.cWg.getColorForState(this.cWw[2], getCurrentTextColor());
        int colorForState2 = this.cWg.getColorForState(this.cWw[0], getCurrentTextColor());
        int colorForState3 = this.cWg.getColorForState(this.cWw[3], getCurrentTextColor());
        this.cWd = obtainStyledAttributes.getColor(bic.o.StateButton_normalTextColor, colorForState);
        this.cWe = obtainStyledAttributes.getColor(bic.o.StateButton_pressedTextColor, colorForState2);
        this.cWf = obtainStyledAttributes.getColor(bic.o.StateButton_unableTextColor, colorForState3);
        auD();
        this.mDuration = obtainStyledAttributes.getInteger(bic.o.StateButton_animationDuration, this.mDuration);
        this.cWx.setEnterFadeDuration(this.mDuration);
        this.cWx.setExitFadeDuration(this.mDuration);
        this.cWq = obtainStyledAttributes.getColor(bic.o.StateButton_normalBackgroundColor, 0);
        this.cWr = obtainStyledAttributes.getColor(bic.o.StateButton_pressedBackgroundColor, 0);
        this.cWs = obtainStyledAttributes.getColor(bic.o.StateButton_unableBackgroundColor, 0);
        this.cWt.setColor(this.cWq);
        this.cWu.setColor(this.cWr);
        this.cWv.setColor(this.cWs);
        this.mRadius = obtainStyledAttributes.getDimensionPixelSize(bic.o.StateButton_radius, 0);
        this.cWh = obtainStyledAttributes.getBoolean(bic.o.StateButton_round, false);
        this.cWt.setCornerRadius(this.mRadius);
        this.cWu.setCornerRadius(this.mRadius);
        this.cWv.setCornerRadius(this.mRadius);
        this.cWi = obtainStyledAttributes.getDimensionPixelSize(bic.o.StateButton_strokeDashWidth, 0);
        this.cWj = obtainStyledAttributes.getDimensionPixelSize(bic.o.StateButton_strokeDashWidth, 0);
        this.cWk = obtainStyledAttributes.getDimensionPixelSize(bic.o.StateButton_normalStrokeWidth, 0);
        this.cWl = obtainStyledAttributes.getDimensionPixelSize(bic.o.StateButton_pressedStrokeWidth, 0);
        this.cWm = obtainStyledAttributes.getDimensionPixelSize(bic.o.StateButton_unableStrokeWidth, 0);
        this.cWn = obtainStyledAttributes.getColor(bic.o.StateButton_normalStrokeColor, 0);
        this.cWo = obtainStyledAttributes.getColor(bic.o.StateButton_pressedStrokeColor, 0);
        this.cWp = obtainStyledAttributes.getColor(bic.o.StateButton_unableStrokeColor, 0);
        auC();
        this.cWx.addState(this.cWw[0], this.cWu);
        this.cWx.addState(this.cWw[1], this.cWu);
        this.cWx.addState(this.cWw[3], this.cWv);
        this.cWx.addState(this.cWw[2], this.cWt);
        if (Build.VERSION.SDK_INT >= 21) {
            setBackgroundDrawable(this.cWx);
        } else {
            setBackgroundDrawable(this.cWt);
        }
        obtainStyledAttributes.recycle();
    }

    @Override // android.widget.TextView, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        setRound(this.cWh);
    }

    public void setNormalStrokeColor(@ColorInt int i) {
        this.cWn = i;
        a(this.cWt, this.cWn, this.cWk);
    }

    public void setPressedStrokeColor(@ColorInt int i) {
        this.cWo = i;
        a(this.cWu, this.cWo, this.cWl);
    }

    public void setUnableStrokeColor(@ColorInt int i) {
        this.cWp = i;
        a(this.cWv, this.cWp, this.cWm);
    }

    public void setStateStrokeColor(@ColorInt int i, @ColorInt int i2, @ColorInt int i3) {
        this.cWn = i;
        this.cWo = i2;
        this.cWp = i3;
        auC();
    }

    public void setNormalStrokeWidth(int i) {
        this.cWk = i;
        a(this.cWt, this.cWn, this.cWk);
    }

    public void setPressedStrokeWidth(int i) {
        this.cWl = i;
        a(this.cWu, this.cWo, this.cWl);
    }

    public void setUnableStrokeWidth(int i) {
        this.cWm = i;
        a(this.cWv, this.cWp, this.cWm);
    }

    public void setStateStrokeWidth(int i, int i2, int i3) {
        this.cWk = i;
        this.cWl = i2;
        this.cWm = i3;
        auC();
    }

    public void setStrokeDash(float f, float f2) {
        this.cWi = f;
        this.cWj = f;
        auC();
    }

    private void auC() {
        a(this.cWt, this.cWn, this.cWk);
        a(this.cWu, this.cWo, this.cWl);
        a(this.cWv, this.cWp, this.cWm);
    }

    private void a(GradientDrawable gradientDrawable, int i, int i2) {
        gradientDrawable.setStroke(i2, i, this.cWi, this.cWj);
    }

    public void setRadius(@FloatRange(from = 0.0d) float f) {
        this.mRadius = f;
        this.cWt.setCornerRadius(this.mRadius);
        this.cWu.setCornerRadius(this.mRadius);
        this.cWv.setCornerRadius(this.mRadius);
    }

    public void setRound(boolean z) {
        this.cWh = z;
        int measuredHeight = getMeasuredHeight();
        if (this.cWh) {
            setRadius(measuredHeight / 2.0f);
        }
    }

    public void setRadius(float[] fArr) {
        this.cWt.setCornerRadii(fArr);
        this.cWu.setCornerRadii(fArr);
        this.cWv.setCornerRadii(fArr);
    }

    public void setStateBackgroundColor(@ColorInt int i, @ColorInt int i2, @ColorInt int i3) {
        this.cWr = i;
        this.cWq = i2;
        this.cWs = i3;
        this.cWt.setColor(this.cWq);
        this.cWu.setColor(this.cWr);
        this.cWv.setColor(this.cWs);
    }

    public void setNormalBackgroundColor(@ColorInt int i) {
        this.cWq = i;
        this.cWt.setColor(this.cWq);
    }

    public void setPressedBackgroundColor(@ColorInt int i) {
        this.cWr = i;
        this.cWu.setColor(this.cWr);
    }

    public void setUnableBackgroundColor(@ColorInt int i) {
        this.cWs = i;
        this.cWv.setColor(this.cWs);
    }

    public void setAnimationDuration(@IntRange(from = 0) int i) {
        this.mDuration = i;
        this.cWx.setEnterFadeDuration(this.mDuration);
    }

    private void auD() {
        this.cWg = new ColorStateList(this.cWw, new int[]{this.cWe, this.cWe, this.cWd, this.cWf});
        setTextColor(this.cWg);
    }

    public void setStateTextColor(@ColorInt int i, @ColorInt int i2, @ColorInt int i3) {
        this.cWd = i;
        this.cWe = i2;
        this.cWf = i3;
        auD();
    }

    public void setNormalTextColor(@ColorInt int i) {
        this.cWd = i;
        auD();
    }

    public void setPressedTextColor(@ColorInt int i) {
        this.cWe = i;
        auD();
    }

    public void setUnableTextColor(@ColorInt int i) {
        this.cWf = i;
        auD();
    }
}
