package com.mimikko.mimikkoui.photo_process.durban.view;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Region;
import android.os.Build;
import android.support.annotation.ColorInt;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.v4.content.ContextCompat;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import def.bbg;
import def.bdo;
import def.bea;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

/* loaded from: classes2.dex */
public class OverlayView extends View {
    public static final int cKb = 0;
    public static final int cKc = 1;
    public static final int cKd = 2;
    public static final int cKe = 0;
    private final RectF abj;
    private float cJz;
    private int cKA;
    private int cKB;
    private int cKC;
    private bdo cKD;
    private boolean cKE;
    private final RectF cKf;
    protected int cKg;
    protected int cKh;
    protected float[] cKi;
    protected float[] cKj;
    private int cKk;
    private int cKl;
    private float[] cKm;
    private boolean cKn;
    private boolean cKo;
    private boolean cKp;
    private int cKq;
    private Path cKr;
    private Paint cKs;
    private Paint cKt;
    private Paint cKu;
    private Paint cKv;
    private int cKw;
    private float cKx;
    private float cKy;
    private int cKz;

    @Retention(RetentionPolicy.SOURCE)
    /* loaded from: classes.dex */
    public @interface a {
    }

    public OverlayView(Context context) {
        this(context, null);
    }

    public OverlayView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public OverlayView(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.cKf = new RectF();
        this.abj = new RectF();
        this.cKm = null;
        this.cKr = new Path();
        this.cKs = new Paint(1);
        this.cKt = new Paint(1);
        this.cKu = new Paint(1);
        this.cKv = new Paint(1);
        this.cKw = 0;
        this.cKx = -1.0f;
        this.cKy = -1.0f;
        this.cKz = -1;
        init();
    }

    protected void init() {
        this.cKA = getResources().getDimensionPixelSize(bbg.f.durban_dp_30);
        this.cKB = getResources().getDimensionPixelSize(bbg.f.durban_dp_100);
        this.cKC = getResources().getDimensionPixelSize(bbg.f.durban_dp_10);
        if (Build.VERSION.SDK_INT >= 18 || Build.VERSION.SDK_INT < 11) {
            return;
        }
        setLayerType(1, null);
    }

    public void setOverlayViewChangeListener(bdo bdoVar) {
        this.cKD = bdoVar;
    }

    @NonNull
    public RectF getCropViewRect() {
        return this.cKf;
    }

    @Deprecated
    public boolean asj() {
        return this.cKw == 1;
    }

    @Deprecated
    public void setFreestyleCropEnabled(boolean z) {
        this.cKw = z ? 1 : 0;
    }

    public int getFreestyleCropMode() {
        return this.cKw;
    }

    public void setFreestyleCropMode(int i) {
        this.cKw = i;
        postInvalidate();
    }

    public void setCircleDimmedLayer(boolean z) {
        this.cKp = z;
    }

    public void setCropGridRowCount(@IntRange(from = 0) int i) {
        this.cKk = i;
        this.cKm = null;
    }

    public void setCropGridColumnCount(@IntRange(from = 0) int i) {
        this.cKl = i;
        this.cKm = null;
    }

    public void setShowCropFrame(boolean z) {
        this.cKn = z;
    }

    public void setShowCropGrid(boolean z) {
        this.cKo = z;
    }

    public void setDimmedColor(@ColorInt int i) {
        this.cKq = i;
    }

    public void setCropFrameStrokeWidth(@IntRange(from = 0) int i) {
        this.cKu.setStrokeWidth(i);
    }

    public void setCropGridStrokeWidth(@IntRange(from = 0) int i) {
        this.cKt.setStrokeWidth(i);
    }

    public void setCropFrameColor(@ColorInt int i) {
        this.cKu.setColor(i);
    }

    public void setCropGridColor(@ColorInt int i) {
        this.cKt.setColor(i);
    }

    public void setTargetAspectRatio(float f) {
        this.cJz = f;
        if (this.cKg > 0) {
            setupCropBounds();
            postInvalidate();
        } else {
            this.cKE = true;
        }
    }

    public void setupCropBounds() {
        int i = (int) (this.cKg / this.cJz);
        if (i > this.cKh) {
            int i2 = (this.cKg - ((int) (this.cKh * this.cJz))) / 2;
            this.cKf.set(getPaddingLeft() + i2, getPaddingTop(), getPaddingLeft() + r0 + i2, getPaddingTop() + this.cKh);
        } else {
            int i3 = (this.cKh - i) / 2;
            this.cKf.set(getPaddingLeft(), getPaddingTop() + i3, getPaddingLeft() + this.cKg, getPaddingTop() + i + i3);
        }
        if (this.cKD != null) {
            this.cKD.onCropRectUpdated(this.cKf);
        }
        ask();
    }

    private void ask() {
        this.cKi = bea.b(this.cKf);
        this.cKj = bea.c(this.cKf);
        this.cKm = null;
        this.cKr.reset();
        this.cKr.addCircle(this.cKf.centerX(), this.cKf.centerY(), Math.min(this.cKf.width(), this.cKf.height()) / 2.0f, Path.Direction.CW);
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        if (z) {
            int paddingLeft = getPaddingLeft();
            int paddingTop = getPaddingTop();
            int width = getWidth() - getPaddingRight();
            int height = getHeight() - getPaddingBottom();
            this.cKg = width - paddingLeft;
            this.cKh = height - paddingTop;
            if (this.cKE) {
                this.cKE = false;
                setTargetAspectRatio(this.cJz);
            }
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        q(canvas);
        r(canvas);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.cKf.isEmpty() || this.cKw == 0) {
            return false;
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        if ((motionEvent.getAction() & 255) == 0) {
            this.cKz = K(x, y);
            boolean z = this.cKz != -1;
            if (!z) {
                this.cKx = -1.0f;
                this.cKy = -1.0f;
            } else if (this.cKx < 0.0f) {
                this.cKx = x;
                this.cKy = y;
            }
            return z;
        }
        if ((motionEvent.getAction() & 255) == 2 && motionEvent.getPointerCount() == 1 && this.cKz != -1) {
            float min = Math.min(Math.max(x, getPaddingLeft()), getWidth() - getPaddingRight());
            float min2 = Math.min(Math.max(y, getPaddingTop()), getHeight() - getPaddingBottom());
            J(min, min2);
            this.cKx = min;
            this.cKy = min2;
            return true;
        }
        if ((motionEvent.getAction() & 255) == 1) {
            this.cKx = -1.0f;
            this.cKy = -1.0f;
            this.cKz = -1;
            if (this.cKD != null) {
                this.cKD.onCropRectUpdated(this.cKf);
            }
        }
        return false;
    }

    private void J(float f, float f2) {
        this.abj.set(this.cKf);
        switch (this.cKz) {
            case 0:
                this.abj.set(f, f2, this.cKf.right, this.cKf.bottom);
                break;
            case 1:
                this.abj.set(this.cKf.left, f2, f, this.cKf.bottom);
                break;
            case 2:
                this.abj.set(this.cKf.left, this.cKf.top, f, f2);
                break;
            case 3:
                this.abj.set(f, this.cKf.top, this.cKf.right, f2);
                break;
            case 4:
                this.abj.offset(f - this.cKx, f2 - this.cKy);
                if (this.abj.left <= getLeft() || this.abj.top <= getTop() || this.abj.right >= getRight() || this.abj.bottom >= getBottom()) {
                    return;
                }
                this.cKf.set(this.abj);
                ask();
                postInvalidate();
                return;
        }
        boolean z = this.abj.height() >= ((float) this.cKB);
        boolean z2 = this.abj.width() >= ((float) this.cKB);
        this.cKf.set((z2 ? this.abj : this.cKf).left, (z ? this.abj : this.cKf).top, (z2 ? this.abj : this.cKf).right, (z ? this.abj : this.cKf).bottom);
        if (z || z2) {
            ask();
            postInvalidate();
        }
    }

    private int K(float f, float f2) {
        double d = this.cKA;
        int i = -1;
        for (int i2 = 0; i2 < 8; i2 += 2) {
            double sqrt = Math.sqrt(Math.pow(f - this.cKi[i2], 2.0d) + Math.pow(f2 - this.cKi[i2 + 1], 2.0d));
            if (sqrt < d) {
                i = i2 / 2;
                d = sqrt;
            }
        }
        if (this.cKw == 1 && i < 0 && this.cKf.contains(f, f2)) {
            return 4;
        }
        return i;
    }

    protected void q(@NonNull Canvas canvas) {
        canvas.save();
        if (this.cKp) {
            canvas.clipPath(this.cKr, Region.Op.DIFFERENCE);
        } else {
            canvas.clipRect(this.cKf, Region.Op.DIFFERENCE);
        }
        canvas.drawColor(this.cKq);
        canvas.restore();
        if (this.cKp) {
            canvas.drawCircle(this.cKf.centerX(), this.cKf.centerY(), Math.min(this.cKf.width(), this.cKf.height()) / 2.0f, this.cKs);
        }
    }

    protected void r(@NonNull Canvas canvas) {
        if (this.cKo) {
            if (this.cKm == null && !this.cKf.isEmpty()) {
                this.cKm = new float[(this.cKk * 4) + (this.cKl * 4)];
                int i = 0;
                int i2 = 0;
                while (i < this.cKk) {
                    int i3 = i2 + 1;
                    this.cKm[i2] = this.cKf.left;
                    int i4 = i3 + 1;
                    float f = i + 1.0f;
                    this.cKm[i3] = (this.cKf.height() * (f / (this.cKk + 1))) + this.cKf.top;
                    int i5 = i4 + 1;
                    this.cKm[i4] = this.cKf.right;
                    this.cKm[i5] = (this.cKf.height() * (f / (this.cKk + 1))) + this.cKf.top;
                    i++;
                    i2 = i5 + 1;
                }
                for (int i6 = 0; i6 < this.cKl; i6++) {
                    int i7 = i2 + 1;
                    float f2 = i6 + 1.0f;
                    this.cKm[i2] = (this.cKf.width() * (f2 / (this.cKl + 1))) + this.cKf.left;
                    int i8 = i7 + 1;
                    this.cKm[i7] = this.cKf.top;
                    int i9 = i8 + 1;
                    this.cKm[i8] = (this.cKf.width() * (f2 / (this.cKl + 1))) + this.cKf.left;
                    i2 = i9 + 1;
                    this.cKm[i9] = this.cKf.bottom;
                }
            }
            if (this.cKm != null) {
                canvas.drawLines(this.cKm, this.cKt);
            }
        }
        if (this.cKn) {
            canvas.drawRect(this.cKf, this.cKu);
        }
        if (this.cKw != 0) {
            canvas.save();
            this.abj.set(this.cKf);
            this.abj.inset(this.cKC, -this.cKC);
            canvas.clipRect(this.abj, Region.Op.DIFFERENCE);
            this.abj.set(this.cKf);
            this.abj.inset(-this.cKC, this.cKC);
            canvas.clipRect(this.abj, Region.Op.DIFFERENCE);
            canvas.drawRect(this.cKf, this.cKv);
            canvas.restore();
        }
    }

    protected void c(@NonNull TypedArray typedArray) {
        this.cKp = typedArray.getBoolean(bbg.p.durban_CropView_durban_circle_dimmed_layer, false);
        this.cKq = typedArray.getColor(bbg.p.durban_CropView_durban_dimmed_color, ContextCompat.getColor(getContext(), bbg.e.durban_CropDimmed));
        this.cKs.setColor(this.cKq);
        this.cKs.setStyle(Paint.Style.STROKE);
        this.cKs.setStrokeWidth(1.0f);
        d(typedArray);
        this.cKn = typedArray.getBoolean(bbg.p.durban_CropView_durban_show_frame, true);
        e(typedArray);
        this.cKo = typedArray.getBoolean(bbg.p.durban_CropView_durban_show_grid, true);
    }

    private void d(@NonNull TypedArray typedArray) {
        int dimensionPixelSize = typedArray.getDimensionPixelSize(bbg.p.durban_CropView_durban_frame_stroke_size, getResources().getDimensionPixelSize(bbg.f.durban_dp_1));
        int color = typedArray.getColor(bbg.p.durban_CropView_durban_frame_color, ContextCompat.getColor(getContext(), bbg.e.durban_CropFrameLine));
        this.cKu.setStrokeWidth(dimensionPixelSize);
        this.cKu.setColor(color);
        this.cKu.setStyle(Paint.Style.STROKE);
        this.cKv.setStrokeWidth(dimensionPixelSize * 3);
        this.cKv.setColor(color);
        this.cKv.setStyle(Paint.Style.STROKE);
    }

    private void e(@NonNull TypedArray typedArray) {
        int dimensionPixelSize = typedArray.getDimensionPixelSize(bbg.p.durban_CropView_durban_grid_stroke_size, getResources().getDimensionPixelSize(bbg.f.durban_dp_1));
        int color = typedArray.getColor(bbg.p.durban_CropView_durban_grid_color, ContextCompat.getColor(getContext(), bbg.e.durban_CropGridLine));
        this.cKt.setStrokeWidth(dimensionPixelSize);
        this.cKt.setColor(color);
        this.cKk = typedArray.getInt(bbg.p.durban_CropView_durban_grid_row_count, 2);
        this.cKl = typedArray.getInt(bbg.p.durban_CropView_durban_grid_column_count, 2);
    }
}
