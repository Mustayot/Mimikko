package com.mimikko.mimikkoui.ui_toolkit_library.view;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.view.View;
import def.bic;

/* loaded from: classes2.dex */
public class ThemeCircleView extends View {
    private boolean cYG;
    private int cYH;
    private int cYI;
    private int cYJ;
    private Paint mPaint;

    public ThemeCircleView(Context context) {
        super(context);
        this.cYG = false;
        init();
    }

    public ThemeCircleView(Context context, @Nullable AttributeSet attributeSet) {
        super(context, attributeSet);
        this.cYG = false;
        init();
    }

    public ThemeCircleView(Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cYG = false;
        init();
    }

    private void init() {
        this.cYH = (int) getResources().getDimension(bic.g.dp_10);
        this.cYI = (int) getResources().getDimension(bic.g.dp_12);
        this.cYJ = (int) getResources().getDimension(bic.g.dp_15);
        this.mPaint = new Paint(1);
        this.mPaint.setAntiAlias(true);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int i3 = this.cYJ * 2;
        setMeasuredDimension(i3, i3);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        this.mPaint.setStyle(Paint.Style.FILL);
        canvas.drawCircle(this.cYJ, this.cYJ, this.cYH, this.mPaint);
        if (this.cYG) {
            this.mPaint.setStyle(Paint.Style.STROKE);
            this.mPaint.setStrokeWidth(getResources().getDimension(bic.g.dp_5) * 0.1f);
            canvas.drawCircle(this.cYJ, this.cYJ, this.cYI, this.mPaint);
        }
    }

    public void setIsShowOut(boolean z) {
        this.cYG = z;
        invalidate();
    }

    public void setPaintColor(int i) {
        this.mPaint.setColor(i);
        invalidate();
    }

    public int getPaintColor() {
        return this.mPaint.getColor();
    }

    public void setInRadius(int i) {
        this.cYI = i + 4;
        this.cYJ = this.cYI + 4;
    }

    public boolean getIsShowOut() {
        return this.cYG;
    }
}
