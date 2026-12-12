package com.dd.processbutton;

import android.R;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.util.AttributeSet;
import android.widget.Button;
import com.dd.processbutton.b;

/* loaded from: classes.dex */
public class FlatButton extends Button {
    private StateListDrawable aRe;
    private CharSequence aRf;
    private float cornerRadius;

    public FlatButton(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init(context, attributeSet);
    }

    public FlatButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init(context, attributeSet);
    }

    public FlatButton(Context context) {
        super(context);
        init(context, null);
    }

    private void init(Context context, AttributeSet attributeSet) {
        this.aRe = new StateListDrawable();
        if (attributeSet != null) {
            a(context, attributeSet);
        }
        this.aRf = getText().toString();
        setBackgroundCompat(this.aRe);
    }

    private void a(Context context, AttributeSet attributeSet) {
        TypedArray a = a(context, attributeSet, b.f.FlatButton);
        if (a == null) {
            return;
        }
        try {
            this.cornerRadius = a.getDimension(b.f.FlatButton_pb_cornerRadius, getDimension(b.c.corner_radius));
            this.aRe.addState(new int[]{R.attr.state_pressed}, b(a));
            this.aRe.addState(new int[]{R.attr.state_focused}, b(a));
            this.aRe.addState(new int[]{R.attr.state_selected}, b(a));
            this.aRe.addState(new int[0], a(a));
        } finally {
            a.recycle();
        }
    }

    private LayerDrawable a(TypedArray typedArray) {
        LayerDrawable layerDrawable = (LayerDrawable) getDrawable(b.d.rect_normal).mutate();
        GradientDrawable gradientDrawable = (GradientDrawable) layerDrawable.getDrawable(0).mutate();
        gradientDrawable.setCornerRadius(getCornerRadius());
        gradientDrawable.setColor(typedArray.getColor(b.f.FlatButton_pb_colorPressed, getColor(b.C0024b.blue_pressed)));
        GradientDrawable gradientDrawable2 = (GradientDrawable) layerDrawable.getDrawable(1).mutate();
        gradientDrawable2.setCornerRadius(getCornerRadius());
        gradientDrawable2.setColor(typedArray.getColor(b.f.FlatButton_pb_colorNormal, getColor(b.C0024b.blue_normal)));
        return layerDrawable;
    }

    private Drawable b(TypedArray typedArray) {
        GradientDrawable gradientDrawable = (GradientDrawable) getDrawable(b.d.rect_pressed).mutate();
        gradientDrawable.setCornerRadius(getCornerRadius());
        gradientDrawable.setColor(typedArray.getColor(b.f.FlatButton_pb_colorPressed, getColor(b.C0024b.blue_pressed)));
        return gradientDrawable;
    }

    protected Drawable getDrawable(int i) {
        return getResources().getDrawable(i);
    }

    protected float getDimension(int i) {
        return getResources().getDimension(i);
    }

    protected int getColor(int i) {
        return getResources().getColor(i);
    }

    protected TypedArray a(Context context, AttributeSet attributeSet, int[] iArr) {
        return context.obtainStyledAttributes(attributeSet, iArr, 0, 0);
    }

    public float getCornerRadius() {
        return this.cornerRadius;
    }

    public StateListDrawable getNormalDrawable() {
        return this.aRe;
    }

    public CharSequence getNormalText() {
        return this.aRf;
    }

    public void setNormalText(CharSequence charSequence) {
        this.aRf = charSequence;
    }

    @SuppressLint({"NewApi"})
    public void setBackgroundCompat(Drawable drawable) {
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingRight = getPaddingRight();
        int paddingBottom = getPaddingBottom();
        if (Build.VERSION.SDK_INT >= 16) {
            setBackground(drawable);
        } else {
            setBackgroundDrawable(drawable);
        }
        setPadding(paddingLeft, paddingTop, paddingRight, paddingBottom);
    }
}
