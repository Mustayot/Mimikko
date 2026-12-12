package com.mimikko.mimikkoui.float_ball.menu;

import android.content.Context;
import android.content.res.TypedArray;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.View;
import android.widget.LinearLayout;
import com.mimikko.mimikkoui.float_ball.f;

/* loaded from: classes2.dex */
public class RatioLinearLayout extends LinearLayout {
    private float chI;

    public RatioLinearLayout(Context context) {
        this(context, null);
    }

    public RatioLinearLayout(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public RatioLinearLayout(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.chI = -1.0f;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f.o.RatioLinearLayout);
        if (obtainStyledAttributes != null) {
            this.chI = obtainStyledAttributes.getFloat(f.o.RatioLinearLayout_ratio, -1.0f);
            obtainStyledAttributes.recycle();
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        if (this.chI > 0.0f) {
            i2 = View.MeasureSpec.makeMeasureSpec((int) (View.MeasureSpec.getSize(i) * this.chI), 1073741824);
        }
        super.onMeasure(i, i2);
    }
}
