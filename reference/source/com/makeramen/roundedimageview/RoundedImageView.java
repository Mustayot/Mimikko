package com.makeramen.roundedimageview;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.ColorFilter;
import android.graphics.Shader;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.net.Uri;
import android.support.annotation.ColorInt;
import android.support.annotation.DimenRes;
import android.support.annotation.DrawableRes;
import android.util.AttributeSet;
import android.util.Log;
import android.widget.ImageView;
import com.makeramen.roundedimageview.c;

/* loaded from: classes.dex */
public class RoundedImageView extends ImageView {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String TAG = "RoundedImageView";
    private static final int TILE_MODE_CLAMP = 0;
    private static final int TILE_MODE_MIRROR = 2;
    private static final int TILE_MODE_REPEAT = 1;
    private static final int bHf = -2;
    public static final float bHg = 0.0f;
    public static final float bHh = 0.0f;
    public static final Shader.TileMode bHi = Shader.TileMode.CLAMP;
    private static final ImageView.ScaleType[] bHj = {ImageView.ScaleType.MATRIX, ImageView.ScaleType.FIT_XY, ImageView.ScaleType.FIT_START, ImageView.ScaleType.FIT_CENTER, ImageView.ScaleType.FIT_END, ImageView.ScaleType.CENTER, ImageView.ScaleType.CENTER_CROP, ImageView.ScaleType.CENTER_INSIDE};
    private ImageView.ScaleType aSJ;
    private Shader.TileMode bGY;
    private Shader.TileMode bGZ;
    private float bHd;
    private ColorStateList bHe;
    private final float[] bHk;
    private Drawable bHl;
    private boolean bHm;
    private boolean bHn;
    private boolean bHo;
    private int bHp;
    private int bHq;
    private ColorFilter mColorFilter;
    private Drawable mDrawable;
    private boolean mHasColorFilter;

    public RoundedImageView(Context context) {
        super(context);
        this.bHk = new float[]{0.0f, 0.0f, 0.0f, 0.0f};
        this.bHe = ColorStateList.valueOf(-16777216);
        this.bHd = 0.0f;
        this.mColorFilter = null;
        this.bHm = false;
        this.mHasColorFilter = false;
        this.bHn = false;
        this.bHo = false;
        this.bGY = bHi;
        this.bGZ = bHi;
    }

    public RoundedImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public RoundedImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.bHk = new float[]{0.0f, 0.0f, 0.0f, 0.0f};
        this.bHe = ColorStateList.valueOf(-16777216);
        this.bHd = 0.0f;
        this.mColorFilter = null;
        this.bHm = false;
        this.mHasColorFilter = false;
        this.bHn = false;
        this.bHo = false;
        this.bGY = bHi;
        this.bGZ = bHi;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, c.d.RoundedImageView, i, 0);
        int i2 = obtainStyledAttributes.getInt(c.d.RoundedImageView_android_scaleType, -1);
        if (i2 >= 0) {
            setScaleType(bHj[i2]);
        } else {
            setScaleType(ImageView.ScaleType.FIT_CENTER);
        }
        float dimensionPixelSize = obtainStyledAttributes.getDimensionPixelSize(c.d.RoundedImageView_riv_corner_radius, -1);
        this.bHk[0] = obtainStyledAttributes.getDimensionPixelSize(c.d.RoundedImageView_riv_corner_radius_top_left, -1);
        this.bHk[1] = obtainStyledAttributes.getDimensionPixelSize(c.d.RoundedImageView_riv_corner_radius_top_right, -1);
        this.bHk[2] = obtainStyledAttributes.getDimensionPixelSize(c.d.RoundedImageView_riv_corner_radius_bottom_right, -1);
        this.bHk[3] = obtainStyledAttributes.getDimensionPixelSize(c.d.RoundedImageView_riv_corner_radius_bottom_left, -1);
        int length = this.bHk.length;
        boolean z = false;
        for (int i3 = 0; i3 < length; i3++) {
            if (this.bHk[i3] < 0.0f) {
                this.bHk[i3] = 0.0f;
            } else {
                z = true;
            }
        }
        if (!z) {
            dimensionPixelSize = dimensionPixelSize < 0.0f ? 0.0f : dimensionPixelSize;
            int length2 = this.bHk.length;
            for (int i4 = 0; i4 < length2; i4++) {
                this.bHk[i4] = dimensionPixelSize;
            }
        }
        this.bHd = obtainStyledAttributes.getDimensionPixelSize(c.d.RoundedImageView_riv_border_width, -1);
        if (this.bHd < 0.0f) {
            this.bHd = 0.0f;
        }
        this.bHe = obtainStyledAttributes.getColorStateList(c.d.RoundedImageView_riv_border_color);
        if (this.bHe == null) {
            this.bHe = ColorStateList.valueOf(-16777216);
        }
        this.bHo = obtainStyledAttributes.getBoolean(c.d.RoundedImageView_riv_mutate_background, false);
        this.bHn = obtainStyledAttributes.getBoolean(c.d.RoundedImageView_riv_oval, false);
        int i5 = obtainStyledAttributes.getInt(c.d.RoundedImageView_riv_tile_mode, -2);
        if (i5 != -2) {
            setTileModeX(parseTileMode(i5));
            setTileModeY(parseTileMode(i5));
        }
        int i6 = obtainStyledAttributes.getInt(c.d.RoundedImageView_riv_tile_mode_x, -2);
        if (i6 != -2) {
            setTileModeX(parseTileMode(i6));
        }
        int i7 = obtainStyledAttributes.getInt(c.d.RoundedImageView_riv_tile_mode_y, -2);
        if (i7 != -2) {
            setTileModeY(parseTileMode(i7));
        }
        WU();
        cx(true);
        if (this.bHo) {
            super.setBackgroundDrawable(this.bHl);
        }
        obtainStyledAttributes.recycle();
    }

    private static Shader.TileMode parseTileMode(int i) {
        switch (i) {
            case 0:
                return Shader.TileMode.CLAMP;
            case 1:
                return Shader.TileMode.REPEAT;
            case 2:
                return Shader.TileMode.MIRROR;
            default:
                return null;
        }
    }

    @Override // android.widget.ImageView, android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        invalidate();
    }

    @Override // android.widget.ImageView
    public ImageView.ScaleType getScaleType() {
        return this.aSJ;
    }

    @Override // android.widget.ImageView
    public void setScaleType(ImageView.ScaleType scaleType) {
        if (this.aSJ != scaleType) {
            this.aSJ = scaleType;
            switch (AnonymousClass1.$SwitchMap$android$widget$ImageView$ScaleType[scaleType.ordinal()]) {
                case 1:
                case 2:
                case 3:
                case 4:
                case 5:
                case 6:
                case 7:
                    super.setScaleType(ImageView.ScaleType.FIT_XY);
                    break;
                default:
                    super.setScaleType(scaleType);
                    break;
            }
            WU();
            cx(false);
            invalidate();
        }
    }

    /* renamed from: com.makeramen.roundedimageview.RoundedImageView$1, reason: invalid class name */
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
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_START.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_END.ordinal()] = 6;
            } catch (NoSuchFieldError unused6) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_XY.ordinal()] = 7;
            } catch (NoSuchFieldError unused7) {
            }
        }
    }

    @Override // android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        this.bHp = 0;
        this.mDrawable = d.u(drawable);
        WU();
        super.setImageDrawable(this.mDrawable);
    }

    @Override // android.widget.ImageView
    public void setImageBitmap(Bitmap bitmap) {
        this.bHp = 0;
        this.mDrawable = d.A(bitmap);
        WU();
        super.setImageDrawable(this.mDrawable);
    }

    @Override // android.widget.ImageView
    public void setImageResource(@DrawableRes int i) {
        if (this.bHp != i) {
            this.bHp = i;
            this.mDrawable = WS();
            WU();
            super.setImageDrawable(this.mDrawable);
        }
    }

    @Override // android.widget.ImageView
    public void setImageURI(Uri uri) {
        super.setImageURI(uri);
        setImageDrawable(getDrawable());
    }

    private Drawable WS() {
        Drawable drawable;
        Resources resources = getResources();
        if (resources == null) {
            return null;
        }
        if (this.bHp != 0) {
            try {
                drawable = resources.getDrawable(this.bHp);
            } catch (Exception e) {
                Log.w(TAG, "Unable to find resource: " + this.bHp, e);
                this.bHp = 0;
            }
            return d.u(drawable);
        }
        drawable = null;
        return d.u(drawable);
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundResource(@DrawableRes int i) {
        if (this.bHq != i) {
            this.bHq = i;
            this.bHl = WT();
            setBackgroundDrawable(this.bHl);
        }
    }

    @Override // android.view.View
    public void setBackgroundColor(int i) {
        this.bHl = new ColorDrawable(i);
        setBackgroundDrawable(this.bHl);
    }

    private Drawable WT() {
        Drawable drawable;
        Resources resources = getResources();
        if (resources == null) {
            return null;
        }
        if (this.bHq != 0) {
            try {
                drawable = resources.getDrawable(this.bHq);
            } catch (Exception e) {
                Log.w(TAG, "Unable to find resource: " + this.bHq, e);
                this.bHq = 0;
            }
            return d.u(drawable);
        }
        drawable = null;
        return d.u(drawable);
    }

    private void WU() {
        a(this.mDrawable, this.aSJ);
    }

    private void cx(boolean z) {
        if (this.bHo) {
            if (z) {
                this.bHl = d.u(this.bHl);
            }
            a(this.bHl, ImageView.ScaleType.FIT_XY);
        }
    }

    @Override // android.widget.ImageView
    public void setColorFilter(ColorFilter colorFilter) {
        if (this.mColorFilter != colorFilter) {
            this.mColorFilter = colorFilter;
            this.mHasColorFilter = true;
            this.bHm = true;
            WV();
            invalidate();
        }
    }

    private void WV() {
        if (this.mDrawable == null || !this.bHm) {
            return;
        }
        this.mDrawable = this.mDrawable.mutate();
        if (this.mHasColorFilter) {
            this.mDrawable.setColorFilter(this.mColorFilter);
        }
    }

    private void a(Drawable drawable, ImageView.ScaleType scaleType) {
        if (drawable == null) {
            return;
        }
        if (drawable instanceof d) {
            d dVar = (d) drawable;
            dVar.b(scaleType).aw(this.bHd).a(this.bHe).cw(this.bHn).a(this.bGY).b(this.bGZ);
            if (this.bHk != null) {
                dVar.d(this.bHk[0], this.bHk[1], this.bHk[2], this.bHk[3]);
            }
            WV();
            return;
        }
        if (drawable instanceof LayerDrawable) {
            LayerDrawable layerDrawable = (LayerDrawable) drawable;
            int numberOfLayers = layerDrawable.getNumberOfLayers();
            for (int i = 0; i < numberOfLayers; i++) {
                a(layerDrawable.getDrawable(i), scaleType);
            }
        }
    }

    @Override // android.view.View
    @Deprecated
    public void setBackgroundDrawable(Drawable drawable) {
        this.bHl = drawable;
        cx(true);
        super.setBackgroundDrawable(this.bHl);
    }

    public float getCornerRadius() {
        return getMaxCornerRadius();
    }

    public float getMaxCornerRadius() {
        float f = 0.0f;
        for (float f2 : this.bHk) {
            f = Math.max(f2, f);
        }
        return f;
    }

    public float jd(int i) {
        return this.bHk[i];
    }

    public void setCornerRadiusDimen(@DimenRes int i) {
        float dimension = getResources().getDimension(i);
        setCornerRadius(dimension, dimension, dimension, dimension);
    }

    public void setCornerRadiusDimen(int i, @DimenRes int i2) {
        setCornerRadius(i, getResources().getDimensionPixelSize(i2));
    }

    public void setCornerRadius(float f) {
        setCornerRadius(f, f, f, f);
    }

    public void setCornerRadius(int i, float f) {
        if (this.bHk[i] == f) {
            return;
        }
        this.bHk[i] = f;
        WU();
        cx(false);
        invalidate();
    }

    public void setCornerRadius(float f, float f2, float f3, float f4) {
        if (this.bHk[0] == f && this.bHk[1] == f2 && this.bHk[2] == f4 && this.bHk[3] == f3) {
            return;
        }
        this.bHk[0] = f;
        this.bHk[1] = f2;
        this.bHk[3] = f3;
        this.bHk[2] = f4;
        WU();
        cx(false);
        invalidate();
    }

    public float getBorderWidth() {
        return this.bHd;
    }

    public void setBorderWidth(@DimenRes int i) {
        setBorderWidth(getResources().getDimension(i));
    }

    public void setBorderWidth(float f) {
        if (this.bHd == f) {
            return;
        }
        this.bHd = f;
        WU();
        cx(false);
        invalidate();
    }

    @ColorInt
    public int getBorderColor() {
        return this.bHe.getDefaultColor();
    }

    public void setBorderColor(@ColorInt int i) {
        setBorderColor(ColorStateList.valueOf(i));
    }

    public ColorStateList getBorderColors() {
        return this.bHe;
    }

    public void setBorderColor(ColorStateList colorStateList) {
        if (this.bHe.equals(colorStateList)) {
            return;
        }
        if (colorStateList == null) {
            colorStateList = ColorStateList.valueOf(-16777216);
        }
        this.bHe = colorStateList;
        WU();
        cx(false);
        if (this.bHd > 0.0f) {
            invalidate();
        }
    }

    public boolean WQ() {
        return this.bHn;
    }

    public void setOval(boolean z) {
        this.bHn = z;
        WU();
        cx(false);
        invalidate();
    }

    public Shader.TileMode getTileModeX() {
        return this.bGY;
    }

    public void setTileModeX(Shader.TileMode tileMode) {
        if (this.bGY == tileMode) {
            return;
        }
        this.bGY = tileMode;
        WU();
        cx(false);
        invalidate();
    }

    public Shader.TileMode getTileModeY() {
        return this.bGZ;
    }

    public void setTileModeY(Shader.TileMode tileMode) {
        if (this.bGZ == tileMode) {
            return;
        }
        this.bGZ = tileMode;
        WU();
        cx(false);
        invalidate();
    }

    public boolean WW() {
        return this.bHo;
    }

    public void cy(boolean z) {
        if (this.bHo == z) {
            return;
        }
        this.bHo = z;
        cx(true);
        invalidate();
    }
}
