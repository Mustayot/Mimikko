package com.mimikko.mimikkoui.toolkit.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.support.v7.widget.AppCompatImageView;
import android.util.AttributeSet;
import android.view.View;
import def.bfp;

/* loaded from: classes2.dex */
public class StaticRatioImageView extends AppCompatImageView {
    private float chI;

    public StaticRatioImageView(Context context) {
        this(context, null);
    }

    public void setRatio(float f) {
        this.chI = f;
    }

    public StaticRatioImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public StaticRatioImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.chI = 1.0f;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, bfp.m.StaticRatioImageView);
        this.chI = obtainStyledAttributes.getFloat(bfp.m.StaticRatioImageView_ratio, this.chI);
        obtainStyledAttributes.recycle();
    }

    @Override // android.widget.ImageView, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int size = View.MeasureSpec.getSize(i);
        setMeasuredDimension(size, (int) (size * this.chI));
    }
}
