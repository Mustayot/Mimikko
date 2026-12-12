package com.android.launcher3.widget;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.View;
import com.android.launcher3.ba;
import com.android.launcher3.bf;

/* loaded from: classes.dex */
public class WidgetImageView extends View {
    private Drawable Wp;
    private final int apb;
    private Bitmap mBitmap;
    private final RectF mDstRectF;
    private final Paint mPaint;

    @Override // android.view.View
    public boolean hasOverlappingRendering() {
        return false;
    }

    public WidgetImageView(Context context) {
        this(context, null);
    }

    public WidgetImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public WidgetImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mPaint = new Paint(3);
        this.mDstRectF = new RectF();
        this.apb = context.getResources().getDimensionPixelSize(ba.g.profile_badge_margin);
    }

    public void setBitmap(Bitmap bitmap, Drawable drawable) {
        this.mBitmap = bitmap;
        this.Wp = drawable;
        invalidate();
    }

    public Bitmap getBitmap() {
        return this.mBitmap;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.mBitmap != null) {
            tz();
            canvas.drawBitmap(this.mBitmap, (Rect) null, this.mDstRectF, this.mPaint);
            if (this.Wp != null) {
                this.Wp.draw(canvas);
            }
        }
    }

    private void tz() {
        float width = getWidth();
        float height = getHeight();
        float width2 = this.mBitmap.getWidth();
        float f = width2 > width ? width / width2 : 1.0f;
        float f2 = width2 * f;
        float height2 = this.mBitmap.getHeight() * f;
        this.mDstRectF.left = (width - f2) / 2.0f;
        this.mDstRectF.right = (width + f2) / 2.0f;
        if (height2 > height) {
            this.mDstRectF.top = 0.0f;
            this.mDstRectF.bottom = height2;
        } else {
            this.mDstRectF.top = (height - height2) / 2.0f;
            this.mDstRectF.bottom = (height + height2) / 2.0f;
        }
        if (this.Wp != null) {
            Rect bounds = this.Wp.getBounds();
            int c = bf.c((int) ((this.mDstRectF.right + this.apb) - bounds.width()), this.apb, getWidth() - bounds.width());
            int c2 = bf.c((int) ((this.mDstRectF.bottom + this.apb) - bounds.height()), this.apb, getHeight() - bounds.height());
            this.Wp.setBounds(c, c2, bounds.width() + c, bounds.height() + c2);
        }
    }

    public Rect getBitmapBounds() {
        tz();
        Rect rect = new Rect();
        this.mDstRectF.round(rect);
        return rect;
    }
}
