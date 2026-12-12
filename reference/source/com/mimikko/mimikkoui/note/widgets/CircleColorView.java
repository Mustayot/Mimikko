package com.mimikko.mimikkoui.note.widgets;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.View;
import def.bbe;

/* loaded from: classes2.dex */
public class CircleColorView extends View {
    private static final String TAG = "CircleColorView";
    private boolean cCk;
    private float cCl;
    private float cCm;
    private Paint mPaint;

    public CircleColorView(Context context) {
        this(context, null);
    }

    public CircleColorView(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public CircleColorView(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cCk = false;
        XP();
    }

    private void XP() {
        this.mPaint = new Paint(1);
        this.mPaint.setAntiAlias(true);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int dimensionPixelSize = getContext().getResources().getDimensionPixelSize(bbe.g.note_circleSize);
        float f = dimensionPixelSize;
        this.cCl = 0.6f * f;
        this.cCm = f * 0.8f;
        int i3 = dimensionPixelSize * 2;
        setMeasuredDimension(getPaddingLeft() + i3 + getPaddingRight(), i3 + getPaddingTop() + getPaddingBottom());
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int width = canvas.getWidth() / 2;
        int width2 = canvas.getWidth() / 2;
        this.mPaint.setStyle(Paint.Style.FILL);
        float f = width;
        float f2 = width2;
        canvas.drawCircle(f, f2, this.cCl, this.mPaint);
        if (this.cCk) {
            this.mPaint.setStyle(Paint.Style.STROKE);
            this.mPaint.setStrokeWidth(getContext().getResources().getDimensionPixelSize(bbe.g.note_circle_color_stroke_width));
            canvas.drawCircle(f, f2, this.cCm, this.mPaint);
        }
    }

    public void setSelector(boolean z) {
        this.cCk = z;
        invalidate();
    }

    public void setPaintColor(int i) {
        this.mPaint.setColor(i);
        invalidate();
    }

    public int getPaintColor() {
        return this.mPaint.getColor();
    }

    @Override // android.view.View
    public boolean isSelected() {
        return this.cCk;
    }
}
