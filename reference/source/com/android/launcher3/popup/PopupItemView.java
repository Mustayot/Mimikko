package com.android.launcher3.popup;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.RoundRectShape;
import android.util.AttributeSet;
import android.view.View;
import android.widget.FrameLayout;
import com.android.launcher3.ba;
import com.android.launcher3.bf;

/* loaded from: classes.dex */
public abstract class PopupItemView extends FrameLayout {
    protected int Rq;
    protected final Rect ahP;
    protected View ahQ;
    private final Paint ahR;
    private Bitmap ahS;
    protected final boolean mIsRtl;
    private final Matrix mMatrix;
    private final RectF mTempRectF;

    public PopupItemView(Context context) {
        this(context, null, 0);
    }

    public PopupItemView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public PopupItemView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.ahR = new Paint(5);
        this.mMatrix = new Matrix();
        this.mTempRectF = new RectF();
        this.ahP = new Rect();
        int backgroundRadius = (int) getBackgroundRadius();
        this.ahS = Bitmap.createBitmap(backgroundRadius, backgroundRadius, Bitmap.Config.ALPHA_8);
        Canvas canvas = new Canvas();
        canvas.setBitmap(this.ahS);
        float f = backgroundRadius * 2;
        canvas.drawArc(new RectF(0.0f, 0.0f, f, f), 180.0f, 90.0f, true, this.ahR);
        this.ahR.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        this.mIsRtl = bf.b(getResources());
    }

    @Override // android.view.View
    protected void onFinishInflate() {
        super.onFinishInflate();
        this.ahQ = findViewById(ba.j.popup_item_icon);
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        this.ahP.set(0, 0, getMeasuredWidth(), getMeasuredHeight());
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        if (this.Rq == 0) {
            super.dispatchDraw(canvas);
            return;
        }
        this.mTempRectF.set(0.0f, 0.0f, getWidth(), getHeight());
        int saveLayer = canvas.saveLayer(this.mTempRectF, null, 31);
        super.dispatchDraw(canvas);
        int width = this.ahS.getWidth();
        int height = this.ahS.getHeight();
        int round = Math.round(width / 2.0f);
        int round2 = Math.round(height / 2.0f);
        if ((this.Rq & 1) != 0) {
            this.mMatrix.reset();
            canvas.drawBitmap(this.ahS, this.mMatrix, this.ahR);
            this.mMatrix.setRotate(90.0f, round, round2);
            this.mMatrix.postTranslate(canvas.getWidth() - width, 0.0f);
            canvas.drawBitmap(this.ahS, this.mMatrix, this.ahR);
        }
        if ((this.Rq & 2) != 0) {
            float f = round;
            float f2 = round2;
            this.mMatrix.setRotate(180.0f, f, f2);
            this.mMatrix.postTranslate(canvas.getWidth() - width, canvas.getHeight() - height);
            canvas.drawBitmap(this.ahS, this.mMatrix, this.ahR);
            this.mMatrix.setRotate(270.0f, f, f2);
            this.mMatrix.postTranslate(0.0f, canvas.getHeight() - height);
            canvas.drawBitmap(this.ahS, this.mMatrix, this.ahR);
        }
        canvas.restoreToCount(saveLayer);
    }

    public void setBackgroundWithCorners(int i, int i2) {
        this.Rq = i2;
        float backgroundRadius = (i2 & 1) == 0 ? 0.0f : getBackgroundRadius();
        float backgroundRadius2 = (i2 & 2) != 0 ? getBackgroundRadius() : 0.0f;
        ShapeDrawable shapeDrawable = new ShapeDrawable(new RoundRectShape(new float[]{backgroundRadius, backgroundRadius, backgroundRadius, backgroundRadius, backgroundRadius2, backgroundRadius2, backgroundRadius2, backgroundRadius2}, null, null));
        shapeDrawable.getPaint().setColor(i);
        setBackground(shapeDrawable);
    }

    protected float getBackgroundRadius() {
        return getResources().getDimensionPixelSize(ba.g.bg_round_rect_radius);
    }
}
