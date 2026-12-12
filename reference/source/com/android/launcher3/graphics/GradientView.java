package com.android.launcher3.graphics;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.support.v4.graphics.ColorUtils;
import android.support.v4.view.ViewCompat;
import android.util.AttributeSet;
import android.util.DisplayMetrics;
import android.view.View;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.Interpolator;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.dynamicui.d;
import com.android.launcher3.util.ac;

/* loaded from: classes.dex */
public class GradientView extends View implements d.a {
    private static final int ALPHA_MASK_HEIGHT_DP = 500;
    private static final int ALPHA_MASK_WIDTH_DP = 2;
    private static final boolean DEBUG = false;
    private static final int DEFAULT_COLOR = -1;
    private final Interpolator mAccelerator;
    private final int mAlphaColors;
    private final Bitmap mAlphaGradientMask;
    private final RectF mAlphaMaskRect;
    private final float mAlphaStart;
    private int mColor1;
    private int mColor2;
    private final Paint mDebugPaint;
    private final RectF mFinalMaskRect;
    private int mHeight;
    private final int mMaskHeight;
    private final int mMaskWidth;
    private final Paint mPaintNoScrim;
    private final Paint mPaintWithScrim;
    private float mProgress;
    private final int mScrimColor;
    private boolean mShowScrim;
    private final d mWallpaperColorInfo;
    private int mWidth;

    public GradientView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mShowScrim = true;
        this.mColor1 = -1;
        this.mColor2 = -1;
        this.mAlphaMaskRect = new RectF();
        this.mFinalMaskRect = new RectF();
        this.mPaintWithScrim = new Paint();
        this.mPaintNoScrim = new Paint();
        this.mDebugPaint = null;
        this.mAccelerator = new AccelerateInterpolator();
        DisplayMetrics displayMetrics = getResources().getDisplayMetrics();
        this.mMaskHeight = bf.a(500.0f, displayMetrics);
        this.mMaskWidth = bf.a(2.0f, displayMetrics);
        Launcher S = Launcher.S(context);
        this.mAlphaStart = S.gT().ih() ? 0.0f : 100.0f;
        this.mScrimColor = ac.h(context, ba.d.allAppsScrimColor);
        this.mAlphaColors = getResources().getInteger(ba.k.extracted_color_gradient_alpha);
        if (bf.Jv) {
            this.mWallpaperColorInfo = d.az(S);
            updateColors();
        } else {
            this.mWallpaperColorInfo = null;
        }
        this.mAlphaGradientMask = createDitheredAlphaMask();
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (bf.Jv) {
            this.mWallpaperColorInfo.a(this);
        }
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (bf.Jv) {
            this.mWallpaperColorInfo.b(this);
        }
    }

    @Override // com.android.launcher3.dynamicui.d.a
    public void onExtractedColorsChanged(d dVar) {
        if (bf.Jv) {
            updateColors();
        }
        invalidate();
    }

    private void updateColors() {
        this.mColor1 = ColorUtils.setAlphaComponent(this.mWallpaperColorInfo.pO(), this.mAlphaColors);
        this.mColor2 = ColorUtils.setAlphaComponent(this.mWallpaperColorInfo.pa(), this.mAlphaColors);
        if (this.mWidth + this.mHeight > 0) {
            createRadialShader();
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        this.mWidth = getMeasuredWidth();
        this.mHeight = getMeasuredHeight();
        if (this.mWidth + this.mHeight > 0) {
            createRadialShader();
        }
    }

    private void createRadialShader() {
        float max = Math.max(this.mHeight, this.mWidth) * 1.05f;
        float f = (max - this.mHeight) / max;
        this.mPaintNoScrim.setShader(new RadialGradient(this.mWidth * 0.5f, this.mHeight * 1.05f, max, new int[]{this.mColor1, this.mColor1, this.mColor2}, new float[]{0.0f, f, 1.0f}, Shader.TileMode.CLAMP));
        int compositeColors = ColorUtils.compositeColors(this.mScrimColor, this.mColor1);
        this.mPaintWithScrim.setShader(new RadialGradient(this.mWidth * 0.5f, 1.05f * this.mHeight, max, new int[]{compositeColors, compositeColors, ColorUtils.compositeColors(this.mScrimColor, this.mColor2)}, new float[]{0.0f, f, 1.0f}, Shader.TileMode.CLAMP));
    }

    public void setProgress(float f) {
        setProgress(f, true);
    }

    public void setProgress(float f, boolean z) {
        this.mProgress = f;
        this.mShowScrim = z;
        invalidate();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        Paint paint = this.mShowScrim ? this.mPaintWithScrim : this.mPaintNoScrim;
        float f = (this.mProgress * 0.71000004f) + 0.29f;
        float f2 = ((1.0f - f) * this.mHeight) - (this.mMaskHeight * f);
        paint.setAlpha((int) (this.mAlphaStart + ((255.0f - this.mAlphaStart) * this.mAccelerator.getInterpolation(this.mProgress))));
        float floor = (float) Math.floor(this.mMaskHeight + f2);
        this.mAlphaMaskRect.set(0.0f, f2, this.mWidth, floor);
        this.mFinalMaskRect.set(0.0f, floor, this.mWidth, this.mHeight);
        canvas.drawBitmap(this.mAlphaGradientMask, (Rect) null, this.mAlphaMaskRect, paint);
        canvas.drawRect(this.mFinalMaskRect, paint);
    }

    public Bitmap createDitheredAlphaMask() {
        Bitmap createBitmap = Bitmap.createBitmap(this.mMaskWidth, this.mMaskHeight, Bitmap.Config.ALPHA_8);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint = new Paint(4);
        paint.setShader(new LinearGradient(0.0f, 0.0f, 0.0f, this.mMaskHeight, new int[]{ViewCompat.MEASURED_SIZE_MASK, ColorUtils.setAlphaComponent(-1, 242), -1}, new float[]{0.0f, 0.8f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, this.mMaskWidth, this.mMaskHeight, paint);
        return createBitmap;
    }
}
