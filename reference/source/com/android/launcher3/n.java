package com.android.launcher3;

import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.Property;
import android.util.SparseArray;
import com.android.launcher3.graphics.IconPalette;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;

/* compiled from: FastBitmapDrawable.java */
/* loaded from: classes.dex */
public class n extends Drawable {
    public static final int CLICK_FEEDBACK_DURATION = 2000;
    private static final float DISABLED_BRIGHTNESS = 0.5f;
    private static final float DISABLED_DESATURATION = 1.0f;
    private static final float PRESSED_BRIGHTNESS = 0.39215687f;
    private static final int REDUCED_FILTER_VALUE_SPACE = 48;
    private final Bitmap mBitmap;
    private ObjectAnimator mBrightnessAnimator;
    private IconPalette mIconPalette;
    private boolean mIsDisabled;
    private boolean mIsPressed;
    public static final TimeInterpolator CLICK_FEEDBACK_INTERPOLATOR = new TimeInterpolator() { // from class: com.android.launcher3.n.1
        @Override // android.animation.TimeInterpolator
        public float getInterpolation(float f) {
            if (f < 0.05f) {
                return f / 0.05f;
            }
            if (f < 0.3f) {
                return 1.0f;
            }
            return (1.0f - f) / 0.7f;
        }
    };
    private static final SparseArray<ColorFilter> sCachedFilter = new SparseArray<>();
    private static final ColorMatrix sTempBrightnessMatrix = new ColorMatrix();
    private static final ColorMatrix sTempFilterMatrix = new ColorMatrix();
    private static final Property<n, Float> BRIGHTNESS = new Property<n, Float>(Float.TYPE, "brightness") { // from class: com.android.launcher3.n.2
        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public Float get(n nVar) {
            return Float.valueOf(nVar.getBrightness());
        }

        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(n nVar, Float f) {
            nVar.setBrightness(f.floatValue());
        }
    };
    protected final Paint mPaint = new Paint(3);
    private int mDesaturation = 0;
    private int mBrightness = 0;
    private int mAlpha = 255;
    private int mPrevUpdateKey = Integer.MAX_VALUE;

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
    }

    public n(Bitmap bitmap) {
        this.mBitmap = bitmap;
        setFilterBitmap(true);
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(Canvas canvas) {
        canvas.drawBitmap(this.mBitmap, (Rect) null, getBounds(), this.mPaint);
    }

    public IconPalette getIconPalette() {
        if (this.mIconPalette == null) {
            this.mIconPalette = IconPalette.fromDominantColor(bf.b(this.mBitmap, 20), true);
        }
        return this.mIconPalette;
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.mAlpha = i;
        this.mPaint.setAlpha(i);
    }

    @Override // android.graphics.drawable.Drawable
    public void setFilterBitmap(boolean z) {
        this.mPaint.setFilterBitmap(z);
        this.mPaint.setAntiAlias(z);
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.mAlpha;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.mBitmap.getWidth();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.mBitmap.getHeight();
    }

    @Override // android.graphics.drawable.Drawable
    public int getMinimumWidth() {
        return getBounds().width();
    }

    @Override // android.graphics.drawable.Drawable
    public int getMinimumHeight() {
        return getBounds().height();
    }

    public Bitmap getBitmap() {
        return this.mBitmap;
    }

    @Override // android.graphics.drawable.Drawable
    public ColorFilter getColorFilter() {
        return this.mPaint.getColorFilter();
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        boolean z;
        int length = iArr.length;
        int i = 0;
        while (true) {
            if (i >= length) {
                z = false;
                break;
            }
            if (iArr[i] == 16842919) {
                z = true;
                break;
            }
            i++;
        }
        if (this.mIsPressed == z) {
            return false;
        }
        this.mIsPressed = z;
        if (this.mBrightnessAnimator != null) {
            this.mBrightnessAnimator.cancel();
        }
        if (this.mIsPressed) {
            this.mBrightnessAnimator = ObjectAnimator.ofFloat(this, BRIGHTNESS, getExpectedBrightness());
            this.mBrightnessAnimator.setDuration(FloatBallView.cfW);
            this.mBrightnessAnimator.setInterpolator(CLICK_FEEDBACK_INTERPOLATOR);
            this.mBrightnessAnimator.start();
        } else {
            setBrightness(getExpectedBrightness());
        }
        return true;
    }

    private void invalidateDesaturationAndBrightness() {
        setDesaturation(this.mIsDisabled ? 1.0f : 0.0f);
        setBrightness(getExpectedBrightness());
    }

    private float getExpectedBrightness() {
        if (this.mIsDisabled) {
            return 0.5f;
        }
        if (this.mIsPressed) {
            return PRESSED_BRIGHTNESS;
        }
        return 0.0f;
    }

    public void setIsDisabled(boolean z) {
        if (this.mIsDisabled != z) {
            this.mIsDisabled = z;
            invalidateDesaturationAndBrightness();
        }
    }

    private void setDesaturation(float f) {
        int floor = (int) Math.floor(f * 48.0f);
        if (this.mDesaturation != floor) {
            this.mDesaturation = floor;
            updateFilter();
        }
    }

    public float getDesaturation() {
        return this.mDesaturation / 48.0f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setBrightness(float f) {
        int floor = (int) Math.floor(f * 48.0f);
        if (this.mBrightness != floor) {
            this.mBrightness = floor;
            updateFilter();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float getBrightness() {
        return this.mBrightness / 48.0f;
    }

    /* JADX WARN: Removed duplicated region for block: B:7:0x0020 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:9:0x0021  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void updateFilter() {
        int i;
        boolean z;
        if (this.mDesaturation > 0) {
            i = (this.mDesaturation << 16) | this.mBrightness;
        } else {
            if (this.mBrightness > 0) {
                i = 65536 | this.mBrightness;
                z = true;
                if (i != this.mPrevUpdateKey) {
                    return;
                }
                this.mPrevUpdateKey = i;
                if (i != -1) {
                    ColorFilter colorFilter = sCachedFilter.get(i);
                    if (colorFilter == null) {
                        float brightness = getBrightness();
                        int i2 = (int) (255.0f * brightness);
                        if (z) {
                            colorFilter = new PorterDuffColorFilter(Color.argb(i2, 255, 255, 255), PorterDuff.Mode.SRC_ATOP);
                        } else {
                            sTempFilterMatrix.setSaturation(1.0f - getDesaturation());
                            if (this.mBrightness > 0) {
                                float f = 1.0f - brightness;
                                float[] array = sTempBrightnessMatrix.getArray();
                                array[0] = f;
                                array[6] = f;
                                array[12] = f;
                                float f2 = i2;
                                array[4] = f2;
                                array[9] = f2;
                                array[14] = f2;
                                sTempFilterMatrix.preConcat(sTempBrightnessMatrix);
                            }
                            colorFilter = new ColorMatrixColorFilter(sTempFilterMatrix);
                        }
                        sCachedFilter.append(i, colorFilter);
                    }
                    this.mPaint.setColorFilter(colorFilter);
                } else {
                    this.mPaint.setColorFilter(null);
                }
                invalidateSelf();
                return;
            }
            i = -1;
        }
        z = false;
        if (i != this.mPrevUpdateKey) {
        }
    }
}
