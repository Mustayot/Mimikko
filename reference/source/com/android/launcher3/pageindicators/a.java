package com.android.launcher3.pageindicators;

import android.R;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.drawable.Drawable;
import com.android.launcher3.ba;
import com.android.launcher3.util.ac;

/* compiled from: CaretDrawable.java */
/* loaded from: classes.dex */
public class a extends Drawable {
    public static final float agw = -1.0f;
    public static final float agx = 1.0f;
    public static final float agy = 0.0f;
    private final int agB;
    private final boolean agC;
    private float agz = 0.0f;
    private Paint mShadowPaint = new Paint();
    private Paint agA = new Paint();
    private Path mPath = new Path();

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }

    public a(Context context) {
        Resources resources = context.getResources();
        int dimensionPixelSize = resources.getDimensionPixelSize(ba.g.all_apps_caret_stroke_width);
        int dimensionPixelSize2 = resources.getDimensionPixelSize(ba.g.all_apps_caret_shadow_spread);
        this.agA.setColor(ac.h(context, ba.d.workspaceTextColor));
        this.agA.setAntiAlias(true);
        this.agA.setStrokeWidth(dimensionPixelSize);
        this.agA.setStyle(Paint.Style.STROKE);
        this.agA.setStrokeCap(Paint.Cap.ROUND);
        this.agA.setStrokeJoin(Paint.Join.ROUND);
        this.mShadowPaint.setColor(resources.getColor(ba.f.default_shadow_color_no_alpha));
        this.mShadowPaint.setAlpha(ac.k(context, R.attr.spotShadowAlpha));
        this.mShadowPaint.setAntiAlias(true);
        this.mShadowPaint.setStrokeWidth(dimensionPixelSize + (dimensionPixelSize2 * 2));
        this.mShadowPaint.setStyle(Paint.Style.STROKE);
        this.mShadowPaint.setStrokeCap(Paint.Cap.ROUND);
        this.mShadowPaint.setStrokeJoin(Paint.Join.ROUND);
        this.agC = !ac.i(context, ba.d.isWorkspaceDarkText);
        this.agB = resources.getDimensionPixelSize(ba.g.all_apps_caret_size);
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.agB;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.agB;
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        if (Float.compare(this.agA.getAlpha(), 0.0f) == 0) {
            return;
        }
        float width = getBounds().width() - this.mShadowPaint.getStrokeWidth();
        float height = getBounds().height() - this.mShadowPaint.getStrokeWidth();
        float strokeWidth = getBounds().left + (this.mShadowPaint.getStrokeWidth() / 2.0f);
        float strokeWidth2 = getBounds().top + (this.mShadowPaint.getStrokeWidth() / 2.0f);
        float f = height - ((height / 4.0f) * 2.0f);
        this.mPath.reset();
        this.mPath.moveTo(strokeWidth, ((1.0f - rY()) * f) + strokeWidth2);
        this.mPath.lineTo((width / 2.0f) + strokeWidth, (rY() * f) + strokeWidth2);
        this.mPath.lineTo(strokeWidth + width, strokeWidth2 + (f * (1.0f - rY())));
        if (this.agC) {
            canvas.drawPath(this.mPath, this.mShadowPaint);
        }
        canvas.drawPath(this.mPath, this.agA);
    }

    public void T(float f) {
        this.agz = f;
        invalidateSelf();
    }

    public float rX() {
        return this.agz;
    }

    public float rY() {
        return (this.agz - (-1.0f)) / 2.0f;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.agA.setAlpha(i);
        this.mShadowPaint.setAlpha(i);
        invalidateSelf();
    }
}
