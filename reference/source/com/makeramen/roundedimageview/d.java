package com.makeramen.roundedimageview;

import android.content.res.ColorStateList;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.util.Log;
import android.widget.ImageView;
import java.util.HashSet;

/* compiled from: RoundedDrawable.java */
/* loaded from: classes.dex */
public class d extends Drawable {
    public static final String TAG = "RoundedDrawable";
    public static final int bGR = -16777216;
    private final Paint bGU;
    private final Paint bGW;
    private final Bitmap mBitmap;
    private final int mBitmapHeight;
    private final int mBitmapWidth;
    private final RectF anx = new RectF();
    private final RectF bGS = new RectF();
    private final RectF bGT = new RectF();
    private final RectF bGV = new RectF();
    private final Matrix mShaderMatrix = new Matrix();
    private final RectF bGX = new RectF();
    private Shader.TileMode bGY = Shader.TileMode.CLAMP;
    private Shader.TileMode bGZ = Shader.TileMode.CLAMP;
    private boolean bHa = true;
    private float mCornerRadius = 0.0f;
    private final boolean[] bHb = {true, true, true, true};
    private boolean bHc = false;
    private float bHd = 0.0f;
    private ColorStateList bHe = ColorStateList.valueOf(-16777216);
    private ImageView.ScaleType aSJ = ImageView.ScaleType.FIT_CENTER;

    @Override // android.graphics.drawable.Drawable
    public int getOpacity() {
        return -3;
    }

    public d(Bitmap bitmap) {
        this.mBitmap = bitmap;
        this.mBitmapWidth = bitmap.getWidth();
        this.mBitmapHeight = bitmap.getHeight();
        this.bGT.set(0.0f, 0.0f, this.mBitmapWidth, this.mBitmapHeight);
        this.bGU = new Paint();
        this.bGU.setStyle(Paint.Style.FILL);
        this.bGU.setAntiAlias(true);
        this.bGW = new Paint();
        this.bGW.setStyle(Paint.Style.STROKE);
        this.bGW.setAntiAlias(true);
        this.bGW.setColor(this.bHe.getColorForState(getState(), -16777216));
        this.bGW.setStrokeWidth(this.bHd);
    }

    public static d A(Bitmap bitmap) {
        if (bitmap != null) {
            return new d(bitmap);
        }
        return null;
    }

    public static Drawable u(Drawable drawable) {
        if (drawable == null || (drawable instanceof d)) {
            return drawable;
        }
        if (drawable instanceof LayerDrawable) {
            LayerDrawable layerDrawable = (LayerDrawable) drawable;
            int numberOfLayers = layerDrawable.getNumberOfLayers();
            for (int i = 0; i < numberOfLayers; i++) {
                layerDrawable.setDrawableByLayerId(layerDrawable.getId(i), u(layerDrawable.getDrawable(i)));
            }
            return layerDrawable;
        }
        Bitmap v = v(drawable);
        if (v != null) {
            return new d(v);
        }
        return drawable;
    }

    public static Bitmap v(Drawable drawable) {
        if (drawable instanceof BitmapDrawable) {
            return ((BitmapDrawable) drawable).getBitmap();
        }
        try {
            Bitmap createBitmap = Bitmap.createBitmap(Math.max(drawable.getIntrinsicWidth(), 2), Math.max(drawable.getIntrinsicHeight(), 2), Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(createBitmap);
            drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
            drawable.draw(canvas);
            return createBitmap;
        } catch (Exception e) {
            e.printStackTrace();
            Log.w(TAG, "Failed to create bitmap from drawable!");
            return null;
        }
    }

    public Bitmap WO() {
        return this.mBitmap;
    }

    @Override // android.graphics.drawable.Drawable
    public boolean isStateful() {
        return this.bHe.isStateful();
    }

    @Override // android.graphics.drawable.Drawable
    protected boolean onStateChange(int[] iArr) {
        int colorForState = this.bHe.getColorForState(iArr, 0);
        if (this.bGW.getColor() != colorForState) {
            this.bGW.setColor(colorForState);
            return true;
        }
        return super.onStateChange(iArr);
    }

    /* compiled from: RoundedDrawable.java */
    /* renamed from: com.makeramen.roundedimageview.d$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$android$widget$ImageView$ScaleType = new int[ImageView.ScaleType.values().length];

        static {
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.CENTER.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.CENTER_CROP.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.CENTER_INSIDE.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_CENTER.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_END.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_START.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_XY.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    private void WP() {
        float width;
        float f;
        switch (AnonymousClass1.$SwitchMap$android$widget$ImageView$ScaleType[this.aSJ.ordinal()]) {
            case 1:
                this.bGV.set(this.anx);
                this.bGV.inset(this.bHd / 2.0f, this.bHd / 2.0f);
                this.mShaderMatrix.reset();
                this.mShaderMatrix.setTranslate((int) (((this.bGV.width() - this.mBitmapWidth) * 0.5f) + 0.5f), (int) (((this.bGV.height() - this.mBitmapHeight) * 0.5f) + 0.5f));
                break;
            case 2:
                this.bGV.set(this.anx);
                this.bGV.inset(this.bHd / 2.0f, this.bHd / 2.0f);
                this.mShaderMatrix.reset();
                float f2 = 0.0f;
                if (this.mBitmapWidth * this.bGV.height() > this.bGV.width() * this.mBitmapHeight) {
                    width = this.bGV.height() / this.mBitmapHeight;
                    f = (this.bGV.width() - (this.mBitmapWidth * width)) * 0.5f;
                } else {
                    width = this.bGV.width() / this.mBitmapWidth;
                    f2 = (this.bGV.height() - (this.mBitmapHeight * width)) * 0.5f;
                    f = 0.0f;
                }
                this.mShaderMatrix.setScale(width, width);
                this.mShaderMatrix.postTranslate(((int) (f + 0.5f)) + (this.bHd / 2.0f), ((int) (f2 + 0.5f)) + (this.bHd / 2.0f));
                break;
            case 3:
                this.mShaderMatrix.reset();
                float min = (((float) this.mBitmapWidth) > this.anx.width() || ((float) this.mBitmapHeight) > this.anx.height()) ? Math.min(this.anx.width() / this.mBitmapWidth, this.anx.height() / this.mBitmapHeight) : 1.0f;
                float width2 = (int) (((this.anx.width() - (this.mBitmapWidth * min)) * 0.5f) + 0.5f);
                float height = (int) (((this.anx.height() - (this.mBitmapHeight * min)) * 0.5f) + 0.5f);
                this.mShaderMatrix.setScale(min, min);
                this.mShaderMatrix.postTranslate(width2, height);
                this.bGV.set(this.bGT);
                this.mShaderMatrix.mapRect(this.bGV);
                this.bGV.inset(this.bHd / 2.0f, this.bHd / 2.0f);
                this.mShaderMatrix.setRectToRect(this.bGT, this.bGV, Matrix.ScaleToFit.FILL);
                break;
            case 4:
            default:
                this.bGV.set(this.bGT);
                this.mShaderMatrix.setRectToRect(this.bGT, this.anx, Matrix.ScaleToFit.CENTER);
                this.mShaderMatrix.mapRect(this.bGV);
                this.bGV.inset(this.bHd / 2.0f, this.bHd / 2.0f);
                this.mShaderMatrix.setRectToRect(this.bGT, this.bGV, Matrix.ScaleToFit.FILL);
                break;
            case 5:
                this.bGV.set(this.bGT);
                this.mShaderMatrix.setRectToRect(this.bGT, this.anx, Matrix.ScaleToFit.END);
                this.mShaderMatrix.mapRect(this.bGV);
                this.bGV.inset(this.bHd / 2.0f, this.bHd / 2.0f);
                this.mShaderMatrix.setRectToRect(this.bGT, this.bGV, Matrix.ScaleToFit.FILL);
                break;
            case 6:
                this.bGV.set(this.bGT);
                this.mShaderMatrix.setRectToRect(this.bGT, this.anx, Matrix.ScaleToFit.START);
                this.mShaderMatrix.mapRect(this.bGV);
                this.bGV.inset(this.bHd / 2.0f, this.bHd / 2.0f);
                this.mShaderMatrix.setRectToRect(this.bGT, this.bGV, Matrix.ScaleToFit.FILL);
                break;
            case 7:
                this.bGV.set(this.anx);
                this.bGV.inset(this.bHd / 2.0f, this.bHd / 2.0f);
                this.mShaderMatrix.reset();
                this.mShaderMatrix.setRectToRect(this.bGT, this.bGV, Matrix.ScaleToFit.FILL);
                break;
        }
        this.bGS.set(this.bGV);
    }

    @Override // android.graphics.drawable.Drawable
    protected void onBoundsChange(@NonNull Rect rect) {
        super.onBoundsChange(rect);
        this.anx.set(rect);
        WP();
    }

    @Override // android.graphics.drawable.Drawable
    public void draw(@NonNull Canvas canvas) {
        if (this.bHa) {
            BitmapShader bitmapShader = new BitmapShader(this.mBitmap, this.bGY, this.bGZ);
            if (this.bGY == Shader.TileMode.CLAMP && this.bGZ == Shader.TileMode.CLAMP) {
                bitmapShader.setLocalMatrix(this.mShaderMatrix);
            }
            this.bGU.setShader(bitmapShader);
            this.bHa = false;
        }
        if (this.bHc) {
            if (this.bHd > 0.0f) {
                canvas.drawOval(this.bGS, this.bGU);
                canvas.drawOval(this.bGV, this.bGW);
                return;
            } else {
                canvas.drawOval(this.bGS, this.bGU);
                return;
            }
        }
        if (a(this.bHb)) {
            float f = this.mCornerRadius;
            if (this.bHd > 0.0f) {
                canvas.drawRoundRect(this.bGS, f, f, this.bGU);
                canvas.drawRoundRect(this.bGV, f, f, this.bGW);
                o(canvas);
                p(canvas);
                return;
            }
            canvas.drawRoundRect(this.bGS, f, f, this.bGU);
            o(canvas);
            return;
        }
        canvas.drawRect(this.bGS, this.bGU);
        if (this.bHd > 0.0f) {
            canvas.drawRect(this.bGV, this.bGW);
        }
    }

    private void o(Canvas canvas) {
        if (b(this.bHb) || this.mCornerRadius == 0.0f) {
            return;
        }
        float f = this.bGS.left;
        float f2 = this.bGS.top;
        float width = this.bGS.width() + f;
        float height = this.bGS.height() + f2;
        float f3 = this.mCornerRadius;
        if (!this.bHb[0]) {
            this.bGX.set(f, f2, f + f3, f2 + f3);
            canvas.drawRect(this.bGX, this.bGU);
        }
        if (!this.bHb[1]) {
            this.bGX.set(width - f3, f2, width, f3);
            canvas.drawRect(this.bGX, this.bGU);
        }
        if (!this.bHb[2]) {
            this.bGX.set(width - f3, height - f3, width, height);
            canvas.drawRect(this.bGX, this.bGU);
        }
        if (this.bHb[3]) {
            return;
        }
        this.bGX.set(f, height - f3, f3 + f, height);
        canvas.drawRect(this.bGX, this.bGU);
    }

    private void p(Canvas canvas) {
        if (b(this.bHb) || this.mCornerRadius == 0.0f) {
            return;
        }
        float f = this.bGS.left;
        float f2 = this.bGS.top;
        float width = f + this.bGS.width();
        float height = f2 + this.bGS.height();
        float f3 = this.mCornerRadius;
        float f4 = this.bHd / 2.0f;
        if (!this.bHb[0]) {
            canvas.drawLine(f - f4, f2, f + f3, f2, this.bGW);
            canvas.drawLine(f, f2 - f4, f, f2 + f3, this.bGW);
        }
        if (!this.bHb[1]) {
            canvas.drawLine((width - f3) - f4, f2, width, f2, this.bGW);
            canvas.drawLine(width, f2 - f4, width, f2 + f3, this.bGW);
        }
        if (!this.bHb[2]) {
            canvas.drawLine((width - f3) - f4, height, width + f4, height, this.bGW);
            canvas.drawLine(width, height - f3, width, height, this.bGW);
        }
        if (this.bHb[3]) {
            return;
        }
        canvas.drawLine(f - f4, height, f + f3, height, this.bGW);
        canvas.drawLine(f, height - f3, f, height, this.bGW);
    }

    @Override // android.graphics.drawable.Drawable
    public int getAlpha() {
        return this.bGU.getAlpha();
    }

    @Override // android.graphics.drawable.Drawable
    public void setAlpha(int i) {
        this.bGU.setAlpha(i);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public ColorFilter getColorFilter() {
        return this.bGU.getColorFilter();
    }

    @Override // android.graphics.drawable.Drawable
    public void setColorFilter(ColorFilter colorFilter) {
        this.bGU.setColorFilter(colorFilter);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setDither(boolean z) {
        this.bGU.setDither(z);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public void setFilterBitmap(boolean z) {
        this.bGU.setFilterBitmap(z);
        invalidateSelf();
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicWidth() {
        return this.mBitmapWidth;
    }

    @Override // android.graphics.drawable.Drawable
    public int getIntrinsicHeight() {
        return this.mBitmapHeight;
    }

    public float getCornerRadius() {
        return this.mCornerRadius;
    }

    public float jd(int i) {
        if (this.bHb[i]) {
            return this.mCornerRadius;
        }
        return 0.0f;
    }

    public d av(float f) {
        d(f, f, f, f);
        return this;
    }

    public d i(int i, float f) {
        if (f != 0.0f && this.mCornerRadius != 0.0f && this.mCornerRadius != f) {
            throw new IllegalArgumentException("Multiple nonzero corner radii not yet supported.");
        }
        if (f == 0.0f) {
            if (a(i, this.bHb)) {
                this.mCornerRadius = 0.0f;
            }
            this.bHb[i] = false;
        } else {
            if (this.mCornerRadius == 0.0f) {
                this.mCornerRadius = f;
            }
            this.bHb[i] = true;
        }
        return this;
    }

    public d d(float f, float f2, float f3, float f4) {
        HashSet hashSet = new HashSet(4);
        hashSet.add(Float.valueOf(f));
        hashSet.add(Float.valueOf(f2));
        hashSet.add(Float.valueOf(f3));
        hashSet.add(Float.valueOf(f4));
        hashSet.remove(Float.valueOf(0.0f));
        if (hashSet.size() > 1) {
            throw new IllegalArgumentException("Multiple nonzero corner radii not yet supported.");
        }
        if (!hashSet.isEmpty()) {
            float floatValue = ((Float) hashSet.iterator().next()).floatValue();
            if (Float.isInfinite(floatValue) || Float.isNaN(floatValue) || floatValue < 0.0f) {
                throw new IllegalArgumentException("Invalid radius value: " + floatValue);
            }
            this.mCornerRadius = floatValue;
        } else {
            this.mCornerRadius = 0.0f;
        }
        this.bHb[0] = f > 0.0f;
        this.bHb[1] = f2 > 0.0f;
        this.bHb[2] = f3 > 0.0f;
        this.bHb[3] = f4 > 0.0f;
        return this;
    }

    public float getBorderWidth() {
        return this.bHd;
    }

    public d aw(float f) {
        this.bHd = f;
        this.bGW.setStrokeWidth(this.bHd);
        return this;
    }

    public int getBorderColor() {
        return this.bHe.getDefaultColor();
    }

    public d je(@ColorInt int i) {
        return a(ColorStateList.valueOf(i));
    }

    public ColorStateList getBorderColors() {
        return this.bHe;
    }

    public d a(ColorStateList colorStateList) {
        if (colorStateList == null) {
            colorStateList = ColorStateList.valueOf(0);
        }
        this.bHe = colorStateList;
        this.bGW.setColor(this.bHe.getColorForState(getState(), -16777216));
        return this;
    }

    public boolean WQ() {
        return this.bHc;
    }

    public d cw(boolean z) {
        this.bHc = z;
        return this;
    }

    public ImageView.ScaleType getScaleType() {
        return this.aSJ;
    }

    public d b(ImageView.ScaleType scaleType) {
        if (scaleType == null) {
            scaleType = ImageView.ScaleType.FIT_CENTER;
        }
        if (this.aSJ != scaleType) {
            this.aSJ = scaleType;
            WP();
        }
        return this;
    }

    public Shader.TileMode getTileModeX() {
        return this.bGY;
    }

    public d a(Shader.TileMode tileMode) {
        if (this.bGY != tileMode) {
            this.bGY = tileMode;
            this.bHa = true;
            invalidateSelf();
        }
        return this;
    }

    public Shader.TileMode getTileModeY() {
        return this.bGZ;
    }

    public d b(Shader.TileMode tileMode) {
        if (this.bGZ != tileMode) {
            this.bGZ = tileMode;
            this.bHa = true;
            invalidateSelf();
        }
        return this;
    }

    private static boolean a(int i, boolean[] zArr) {
        int length = zArr.length;
        int i2 = 0;
        while (true) {
            if (i2 >= length) {
                return true;
            }
            if (zArr[i2] != (i2 == i)) {
                return false;
            }
            i2++;
        }
    }

    private static boolean a(boolean[] zArr) {
        for (boolean z : zArr) {
            if (z) {
                return true;
            }
        }
        return false;
    }

    private static boolean b(boolean[] zArr) {
        for (boolean z : zArr) {
            if (z) {
                return false;
            }
        }
        return true;
    }

    public Bitmap WR() {
        return v(this);
    }
}
