package com.mimikko.mimikkoui.photo_process.durban.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import com.mimikko.mimikkoui.photo_process.durban.model.c;
import def.bbg;
import def.bdl;
import def.bdn;
import def.bdr;
import def.bdu;
import def.bea;
import java.lang.ref.WeakReference;
import java.util.Arrays;

/* loaded from: classes2.dex */
public class CropImageView extends TransformImageView {
    public static final int cJu = 0;
    public static final int cJv = 500;
    public static final float cJw = 10.0f;
    public static final float cJx = 0.0f;
    public static final float cJy = 0.0f;
    private float Gw;
    private float aSr;
    private int cIR;
    private int cIS;
    private final RectF cIY;
    private float cJA;
    private bdn cJB;
    private Runnable cJC;
    private Runnable cJD;
    private long cJE;
    private float cJz;
    private final Matrix mTempMatrix;

    public CropImageView(Context context) {
        this(context, null);
    }

    public CropImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public CropImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cIY = new RectF();
        this.mTempMatrix = new Matrix();
        this.cJA = 10.0f;
        this.cJD = null;
        this.cIR = 0;
        this.cIS = 0;
        this.cJE = 500L;
    }

    public void a(@NonNull Bitmap.CompressFormat compressFormat, int i, @Nullable bdl bdlVar) {
        asa();
        setImageToWrapCropBounds(false);
        new bdr(getContext(), getViewBitmap(), new c(this.cIY, bea.g(this.cKI), getCurrentScale(), getCurrentAngle()), new com.mimikko.mimikkoui.photo_process.durban.model.a(this.cIR, this.cIS, compressFormat, i, getImagePath(), getOutputDirectory(), getExifInfo()), bdlVar).execute(new Void[0]);
    }

    public float getMaxScale() {
        return this.aSr;
    }

    public float getMinScale() {
        return this.Gw;
    }

    public float getTargetAspectRatio() {
        return this.cJz;
    }

    public void setCropRect(RectF rectF) {
        this.cJz = rectF.width() / rectF.height();
        this.cIY.set(rectF.left - getPaddingLeft(), rectF.top - getPaddingTop(), rectF.right - getPaddingRight(), rectF.bottom - getPaddingBottom());
        ase();
        setImageToWrapCropBounds();
    }

    public void setTargetAspectRatio(float f) {
        if (getDrawable() == null) {
            this.cJz = f;
            return;
        }
        if (f == 0.0f) {
            this.cJz = r0.getIntrinsicWidth() / r0.getIntrinsicHeight();
        } else {
            this.cJz = f;
        }
        if (this.cJB != null) {
            this.cJB.onCropAspectRatioChanged(this.cJz);
        }
    }

    @Nullable
    public bdn getCropBoundsChangeListener() {
        return this.cJB;
    }

    public void setCropBoundsChangeListener(@Nullable bdn bdnVar) {
        this.cJB = bdnVar;
    }

    public void setMaxResultImageSizeX(@IntRange(from = 10) int i) {
        this.cIR = i;
    }

    public void setMaxResultImageSizeY(@IntRange(from = 10) int i) {
        this.cIS = i;
    }

    public void setImageToWrapCropBoundsAnimDuration(@IntRange(from = 100) long j) {
        if (j > 0) {
            this.cJE = j;
            return;
        }
        throw new IllegalArgumentException("Animation duration cannot be negative value.");
    }

    public void setMaxScaleMultiplier(float f) {
        this.cJA = f;
    }

    public void bn(float f) {
        l(f, this.cIY.centerX(), this.cIY.centerY());
    }

    public void l(float f, float f2, float f3) {
        if (f >= getMinScale()) {
            n(f / getCurrentScale(), f2, f3);
        }
    }

    public void bo(float f) {
        m(f, this.cIY.centerX(), this.cIY.centerY());
    }

    public void m(float f, float f2, float f3) {
        if (f <= getMaxScale()) {
            n(f / getCurrentScale(), f2, f3);
        }
    }

    @Override // com.mimikko.mimikkoui.photo_process.durban.view.TransformImageView
    public void n(float f, float f2, float f3) {
        if (f > 1.0f && getCurrentScale() * f <= getMaxScale()) {
            super.n(f, f2, f3);
        } else {
            if (f >= 1.0f || getCurrentScale() * f < getMinScale()) {
                return;
            }
            super.n(f, f2, f3);
        }
    }

    public void bp(float f) {
        o(f, this.cIY.centerX(), this.cIY.centerY());
    }

    public void asa() {
        removeCallbacks(this.cJC);
        removeCallbacks(this.cJD);
    }

    public void setImageToWrapCropBounds() {
        setImageToWrapCropBounds(true);
    }

    public void setImageToWrapCropBounds(boolean z) {
        float f;
        float max;
        float f2;
        if (!this.cKP || asd()) {
            return;
        }
        float f3 = this.cKJ[0];
        float f4 = this.cKJ[1];
        float currentScale = getCurrentScale();
        float centerX = this.cIY.centerX() - f3;
        float centerY = this.cIY.centerY() - f4;
        this.mTempMatrix.reset();
        this.mTempMatrix.setTranslate(centerX, centerY);
        float[] copyOf = Arrays.copyOf(this.cKI, this.cKI.length);
        this.mTempMatrix.mapPoints(copyOf);
        boolean h = h(copyOf);
        if (h) {
            float[] asb = asb();
            float f5 = -(asb[0] + asb[2]);
            f2 = -(asb[1] + asb[3]);
            f = f5;
            max = 0.0f;
        } else {
            RectF rectF = new RectF(this.cIY);
            this.mTempMatrix.reset();
            this.mTempMatrix.setRotate(getCurrentAngle());
            this.mTempMatrix.mapRect(rectF);
            float[] f6 = bea.f(this.cKI);
            f = centerX;
            max = (Math.max(rectF.width() / f6[0], rectF.height() / f6[1]) * currentScale) - currentScale;
            f2 = centerY;
        }
        if (z) {
            a aVar = new a(this, this.cJE, f3, f4, f, f2, currentScale, max, h);
            this.cJC = aVar;
            post(aVar);
        } else {
            L(f, f2);
            if (h) {
                return;
            }
            m(currentScale + max, this.cIY.centerX(), this.cIY.centerY());
        }
    }

    private float[] asb() {
        this.mTempMatrix.reset();
        this.mTempMatrix.setRotate(-getCurrentAngle());
        float[] copyOf = Arrays.copyOf(this.cKI, this.cKI.length);
        float[] b2 = bea.b(this.cIY);
        this.mTempMatrix.mapPoints(copyOf);
        this.mTempMatrix.mapPoints(b2);
        RectF g = bea.g(copyOf);
        RectF g2 = bea.g(b2);
        float f = g.left - g2.left;
        float f2 = g.top - g2.top;
        float f3 = g.right - g2.right;
        float f4 = g.bottom - g2.bottom;
        float[] fArr = new float[4];
        if (f <= 0.0f) {
            f = 0.0f;
        }
        fArr[0] = f;
        if (f2 <= 0.0f) {
            f2 = 0.0f;
        }
        fArr[1] = f2;
        if (f3 >= 0.0f) {
            f3 = 0.0f;
        }
        fArr[2] = f3;
        if (f4 >= 0.0f) {
            f4 = 0.0f;
        }
        fArr[3] = f4;
        this.mTempMatrix.reset();
        this.mTempMatrix.setRotate(getCurrentAngle());
        this.mTempMatrix.mapPoints(fArr);
        return fArr;
    }

    @Override // com.mimikko.mimikkoui.photo_process.durban.view.TransformImageView
    protected void asc() {
        super.asc();
        Drawable drawable = getDrawable();
        if (drawable == null) {
            return;
        }
        float intrinsicWidth = drawable.getIntrinsicWidth();
        float intrinsicHeight = drawable.getIntrinsicHeight();
        if (this.cJz == 0.0f) {
            this.cJz = intrinsicWidth / intrinsicHeight;
        }
        int i = (int) (this.cKg / this.cJz);
        if (i > this.cKh) {
            this.cIY.set((this.cKg - ((int) (this.cKh * this.cJz))) / 2, 0.0f, r2 + r4, this.cKh);
        } else {
            this.cIY.set(0.0f, (this.cKh - i) / 2, this.cKg, i + r4);
        }
        H(intrinsicWidth, intrinsicHeight);
        I(intrinsicWidth, intrinsicHeight);
        if (this.cJB != null) {
            this.cJB.onCropAspectRatioChanged(this.cJz);
        }
        if (this.cKL != null) {
            this.cKL.bl(getCurrentScale());
            this.cKL.bk(getCurrentAngle());
        }
    }

    protected boolean asd() {
        return h(this.cKI);
    }

    protected boolean h(float[] fArr) {
        this.mTempMatrix.reset();
        this.mTempMatrix.setRotate(-getCurrentAngle());
        float[] copyOf = Arrays.copyOf(fArr, fArr.length);
        this.mTempMatrix.mapPoints(copyOf);
        float[] b2 = bea.b(this.cIY);
        this.mTempMatrix.mapPoints(b2);
        return bea.g(copyOf).contains(bea.g(b2));
    }

    protected void a(float f, float f2, float f3, long j) {
        if (f > getMaxScale()) {
            f = getMaxScale();
        }
        float currentScale = getCurrentScale();
        b bVar = new b(this, j, currentScale, f - currentScale, f2, f3);
        this.cJD = bVar;
        post(bVar);
    }

    private void ase() {
        if (getDrawable() == null) {
            return;
        }
        H(r0.getIntrinsicWidth(), r0.getIntrinsicHeight());
    }

    private void H(float f, float f2) {
        this.Gw = Math.min(Math.min(this.cIY.width() / f, this.cIY.width() / f2), Math.min(this.cIY.height() / f2, this.cIY.height() / f));
        this.aSr = this.Gw * this.cJA;
    }

    private void I(float f, float f2) {
        float width = this.cIY.width();
        float height = this.cIY.height();
        float max = Math.max(this.cIY.width() / f, this.cIY.height() / f2);
        float f3 = ((width - (f * max)) / 2.0f) + this.cIY.left;
        float f4 = ((height - (f2 * max)) / 2.0f) + this.cIY.top;
        this.cKK.reset();
        this.cKK.postScale(max, max);
        this.cKK.postTranslate(f3, f4);
        setImageMatrix(this.cKK);
    }

    protected void c(@NonNull TypedArray typedArray) {
        float abs = Math.abs(typedArray.getFloat(bbg.p.durban_CropView_durban_aspect_ratio_x, 0.0f));
        float abs2 = Math.abs(typedArray.getFloat(bbg.p.durban_CropView_durban_aspect_ratio_y, 0.0f));
        if (abs == 0.0f || abs2 == 0.0f) {
            this.cJz = 0.0f;
        } else {
            this.cJz = abs / abs2;
        }
    }

    private static class a implements Runnable {
        private final WeakReference<CropImageView> cJF;
        private final long cJG;
        private final float cJH;
        private final float cJI;
        private final float cJJ;
        private final float cJK;
        private final float cJL;
        private final float cJM;
        private final boolean cJN;
        private final long mStartTime = System.currentTimeMillis();

        public a(CropImageView cropImageView, long j, float f, float f2, float f3, float f4, float f5, float f6, boolean z) {
            this.cJF = new WeakReference<>(cropImageView);
            this.cJG = j;
            this.cJH = f;
            this.cJI = f2;
            this.cJJ = f3;
            this.cJK = f4;
            this.cJL = f5;
            this.cJM = f6;
            this.cJN = z;
        }

        @Override // java.lang.Runnable
        public void run() {
            CropImageView cropImageView = this.cJF.get();
            if (cropImageView == null) {
                return;
            }
            float min = Math.min(this.cJG, System.currentTimeMillis() - this.mStartTime);
            float j = bdu.j(min, 0.0f, this.cJJ, this.cJG);
            float j2 = bdu.j(min, 0.0f, this.cJK, this.cJG);
            float k = bdu.k(min, 0.0f, this.cJM, this.cJG);
            if (min < this.cJG) {
                cropImageView.L(j - (cropImageView.cKJ[0] - this.cJH), j2 - (cropImageView.cKJ[1] - this.cJI));
                if (!this.cJN) {
                    cropImageView.m(this.cJL + k, cropImageView.cIY.centerX(), cropImageView.cIY.centerY());
                }
                if (cropImageView.asd()) {
                    return;
                }
                cropImageView.post(this);
            }
        }
    }

    private static class b implements Runnable {
        private final WeakReference<CropImageView> cJF;
        private final long cJG;
        private final float cJL;
        private final float cJM;
        private final float cJO;
        private final float cJP;
        private final long mStartTime = System.currentTimeMillis();

        public b(CropImageView cropImageView, long j, float f, float f2, float f3, float f4) {
            this.cJF = new WeakReference<>(cropImageView);
            this.cJG = j;
            this.cJL = f;
            this.cJM = f2;
            this.cJO = f3;
            this.cJP = f4;
        }

        @Override // java.lang.Runnable
        public void run() {
            CropImageView cropImageView = this.cJF.get();
            if (cropImageView == null) {
                return;
            }
            float min = Math.min(this.cJG, System.currentTimeMillis() - this.mStartTime);
            float k = bdu.k(min, 0.0f, this.cJM, this.cJG);
            if (min < this.cJG) {
                cropImageView.m(this.cJL + k, this.cJO, this.cJP);
                cropImageView.post(this);
            } else {
                cropImageView.setImageToWrapCropBounds();
            }
        }
    }
}
