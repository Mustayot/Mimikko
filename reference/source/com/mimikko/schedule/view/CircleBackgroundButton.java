package com.mimikko.schedule.view;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.support.annotation.ColorInt;
import android.support.v7.widget.AppCompatTextView;
import android.util.AttributeSet;

/* loaded from: classes2.dex */
public class CircleBackgroundButton extends AppCompatTextView {
    private int bgColor;
    private Paint paint;

    public CircleBackgroundButton(Context context) {
        super(context);
        this.paint = new Paint(1);
        this.bgColor = 0;
    }

    public CircleBackgroundButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.paint = new Paint(1);
        this.bgColor = 0;
    }

    public void setBgColor(@ColorInt int i) {
        this.bgColor = i;
        postInvalidate();
    }

    @Override // android.widget.TextView, android.view.View
    protected void onDraw(Canvas canvas) {
        this.paint.setColor(this.bgColor);
        canvas.drawCircle(getMeasuredWidth() / 2.0f, getMeasuredHeight() / 2.0f, Math.min(r0, r1) / 2.0f, this.paint);
        super.onDraw(canvas);
    }
}
