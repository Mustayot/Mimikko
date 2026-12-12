package com.mimikko.mimikkoui.photo_process.durban.view;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v7.widget.AppCompatImageView;
import android.util.AttributeSet;
import android.util.Log;
import android.widget.ImageView;
import com.mimikko.mimikkoui.photo_process.durban.model.b;
import def.bdm;
import def.bds;
import def.bdt;
import def.bdx;
import def.bea;

/* loaded from: classes2.dex */
public class TransformImageView extends AppCompatImageView {
    private static final String TAG = "TransformImageView";
    private static final int cKF = 8;
    private static final int cKG = 2;
    private static final int cKH = 9;
    private String cEY;
    private String cHX;
    private b cIU;
    protected final float[] cKI;
    protected final float[] cKJ;
    protected Matrix cKK;
    protected a cKL;
    private float[] cKM;
    private float[] cKN;
    protected boolean cKO;
    protected boolean cKP;
    private int cKQ;
    protected int cKg;
    protected int cKh;
    private final float[] mMatrixValues;

    public interface a {
        void amZ();

        void arB();

        void bk(float f);

        void bl(float f);
    }

    public TransformImageView(Context context) {
        this(context, null);
    }

    public TransformImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public TransformImageView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cKI = new float[8];
        this.cKJ = new float[2];
        this.mMatrixValues = new float[9];
        this.cKK = new Matrix();
        this.cKO = false;
        this.cKP = false;
        this.cKQ = 0;
        init();
    }

    public void setTransformImageListener(a aVar) {
        this.cKL = aVar;
    }

    @Override // android.widget.ImageView
    public void setScaleType(ImageView.ScaleType scaleType) {
        if (scaleType == ImageView.ScaleType.MATRIX) {
            super.setScaleType(scaleType);
        } else {
            Log.w(TAG, "Invalid ScaleType. Only ScaleType.MATRIX can be used");
        }
    }

    public void setMaxBitmapSize(int i) {
        this.cKQ = i;
    }

    public int getMaxBitmapSize() {
        if (this.cKQ <= 0) {
            this.cKQ = bdt.fs(getContext());
        }
        return this.cKQ;
    }

    @Override // android.support.v7.widget.AppCompatImageView, android.widget.ImageView
    public void setImageBitmap(Bitmap bitmap) {
        setImageDrawable(new bdx(bitmap));
    }

    public String getImagePath() {
        return this.cEY;
    }

    public String getOutputDirectory() {
        return this.cHX;
    }

    public b getExifInfo() {
        return this.cIU;
    }

    public void setOutputDirectory(String str) {
        this.cHX = str;
    }

    public void setImagePath(@NonNull String str) throws Exception {
        this.cEY = str;
        int maxBitmapSize = getMaxBitmapSize();
        new bds(getContext(), maxBitmapSize, maxBitmapSize, new bdm() { // from class: com.mimikko.mimikkoui.photo_process.durban.view.TransformImageView.1
            @Override // def.bdm
            public void a(@NonNull Bitmap bitmap, @NonNull b bVar) {
                TransformImageView.this.cIU = bVar;
                TransformImageView.this.cKO = true;
                TransformImageView.this.setImageBitmap(bitmap);
            }

            @Override // def.bdm
            public void arD() {
                if (TransformImageView.this.cKL != null) {
                    TransformImageView.this.cKL.amZ();
                }
            }
        }).execute(str);
    }

    public float getCurrentScale() {
        return getMatrixScale(this.cKK);
    }

    public float getMatrixScale(@NonNull Matrix matrix) {
        return (float) Math.sqrt(Math.pow(b(matrix, 0), 2.0d) + Math.pow(b(matrix, 3), 2.0d));
    }

    public float getCurrentAngle() {
        return h(this.cKK);
    }

    public float h(@NonNull Matrix matrix) {
        return (float) (-(Math.atan2(b(matrix, 1), b(matrix, 0)) * 57.29577951308232d));
    }

    @Override // android.widget.ImageView
    public void setImageMatrix(Matrix matrix) {
        super.setImageMatrix(matrix);
        this.cKK.set(matrix);
        asl();
    }

    @Nullable
    public Bitmap getViewBitmap() {
        if (getDrawable() == null || !(getDrawable() instanceof bdx)) {
            return null;
        }
        return ((bdx) getDrawable()).getBitmap();
    }

    public void L(float f, float f2) {
        if (f == 0.0f && f2 == 0.0f) {
            return;
        }
        this.cKK.postTranslate(f, f2);
        setImageMatrix(this.cKK);
    }

    public void n(float f, float f2, float f3) {
        if (f != 0.0f) {
            this.cKK.postScale(f, f, f2, f3);
            setImageMatrix(this.cKK);
            if (this.cKL != null) {
                this.cKL.bl(getMatrixScale(this.cKK));
            }
        }
    }

    public void o(float f, float f2, float f3) {
        if (f != 0.0f) {
            this.cKK.postRotate(f, f2, f3);
            setImageMatrix(this.cKK);
            if (this.cKL != null) {
                this.cKL.bk(h(this.cKK));
            }
        }
    }

    protected void init() {
        setScaleType(ImageView.ScaleType.MATRIX);
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        if (z || (this.cKO && !this.cKP)) {
            int paddingLeft = getPaddingLeft();
            int paddingTop = getPaddingTop();
            int width = getWidth() - getPaddingRight();
            int height = getHeight() - getPaddingBottom();
            this.cKg = width - paddingLeft;
            this.cKh = height - paddingTop;
            asc();
        }
    }

    protected void asc() {
        Drawable drawable = getDrawable();
        if (drawable == null) {
            return;
        }
        float intrinsicWidth = drawable.getIntrinsicWidth();
        float intrinsicHeight = drawable.getIntrinsicHeight();
        Log.d(TAG, String.format("Image size: [%d:%d]", Integer.valueOf((int) intrinsicWidth), Integer.valueOf((int) intrinsicHeight)));
        RectF rectF = new RectF(0.0f, 0.0f, intrinsicWidth, intrinsicHeight);
        this.cKM = bea.b(rectF);
        this.cKN = bea.c(rectF);
        this.cKP = true;
        if (this.cKL != null) {
            this.cKL.arB();
        }
    }

    protected float b(@NonNull Matrix matrix, @IntRange(from = 0, to = 9) int i) {
        matrix.getValues(this.mMatrixValues);
        return this.mMatrixValues[i];
    }

    protected void a(@NonNull String str, @NonNull Matrix matrix) {
        Log.d(TAG, str + ": matrix: { x: " + b(matrix, 2) + ", y: " + b(matrix, 5) + ", scale: " + getMatrixScale(matrix) + ", angle: " + h(matrix) + " }");
    }

    private void asl() {
        this.cKK.mapPoints(this.cKI, this.cKM);
        this.cKK.mapPoints(this.cKJ, this.cKN);
    }
}
