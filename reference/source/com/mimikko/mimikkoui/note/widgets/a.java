package com.mimikko.mimikkoui.note.widgets;

import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;

/* compiled from: RoundCornerDrawable.java */
/* loaded from: classes2.dex */
public class a extends Drawable {
    public static final int NORMAL = 16;
    public static final int cCR = 1;
    public static final int cCS = 2;
    public static final int cCT = 4;
    public static final int cCU = 8;
    public static final int cCV = 15;
    protected final RectF bGT;
    protected final BitmapShader cCX;
    private int cCY;
    protected final float cornerRadius;
    protected final RectF cCW = new RectF();
    protected final Paint paint = new Paint();

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    public a(Bitmap bitmap, int i, int i2) {
        this.cornerRadius = i;
        this.cCY = i2;
        this.cCX = new BitmapShader(bitmap, Shader.TileMode.CLAMP, Shader.TileMode.CLAMP);
        this.bGT = new RectF(0.0f, 0.0f, bitmap.getWidth(), bitmap.getHeight());
        this.paint.setAntiAlias(true);
        this.paint.setShader(this.cCX);
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        this.cCW.set(0.0f, 0.0f, rect.width(), rect.height());
        Matrix matrix = new Matrix();
        matrix.setRectToRect(this.bGT, this.cCW, Matrix.ScaleToFit.FILL);
        this.cCX.setLocalMatrix(matrix);
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        canvas.drawRoundRect(this.cCW, this.cornerRadius, this.cornerRadius, this.paint);
        int i = this.cCY ^ 15;
        if ((i & 1) != 0) {
            canvas.drawRect(0.0f, 0.0f, this.cornerRadius, this.cornerRadius, this.paint);
        }
        if ((i & 2) != 0) {
            canvas.drawRect(this.cCW.right - this.cornerRadius, 0.0f, this.cCW.right, this.cornerRadius, this.paint);
        }
        if ((i & 4) != 0) {
            canvas.drawRect(0.0f, this.cCW.bottom - this.cornerRadius, this.cornerRadius, this.cCW.bottom, this.paint);
        }
        if ((i & 8) != 0) {
            canvas.drawRect(this.cCW.right - this.cornerRadius, this.cCW.bottom - this.cornerRadius, this.cCW.right, this.cCW.bottom, this.paint);
        }
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.paint.setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.paint.setColorFilter(colorFilter);
    }
}
