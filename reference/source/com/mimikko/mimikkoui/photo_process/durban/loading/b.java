package com.mimikko.mimikkoui.photo_process.durban.loading;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;

/* compiled from: LevelLoadingRenderer.java */
/* loaded from: classes2.dex */
public class b extends d {
    private static final int cIj = 5;
    private static final int cIk = 360;
    private static final float cIl = 288.0f;
    private static final float cIm = 1080.0f;
    private static final float cIo = 0.5f;
    private static final float cIp = 1.0f;
    private static final float cIq = 12.5f;
    private static final float cIr = 2.5f;
    private float cIA;
    private float cIB;
    private int[] cIt;
    private float[] cIu;
    private float cIv;
    private float cIw;
    private float cIx;
    private float cIy;
    private float cIz;
    private final Animator.AnimatorListener mAnimatorListener;
    private final Paint mPaint;
    private float mRotationCount;
    private float mStrokeWidth;
    private final RectF mTempBounds;
    private static final Interpolator LINEAR_INTERPOLATOR = new LinearInterpolator();
    private static final Interpolator MATERIAL_INTERPOLATOR = new com.mimikko.mimikkoui.photo_process.durban.loading.a();
    private static final Interpolator cIh = new AccelerateInterpolator();
    private static final Interpolator cIi = new DecelerateInterpolator();
    private static final float[] cIn = {1.0f, 0.875f, 0.625f};
    private static final int[] cIs = {Color.parseColor("#55ffffff"), Color.parseColor("#b1ffffff"), Color.parseColor("#ffffffff")};

    public b(Context context) {
        super(context);
        this.mPaint = new Paint();
        this.mTempBounds = new RectF();
        this.mAnimatorListener = new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.photo_process.durban.loading.b.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
                super.onAnimationRepeat(animator);
                b.this.storeOriginals();
                b.this.cIy = b.this.cIx;
                b.this.mRotationCount = (b.this.mRotationCount + 1.0f) % 5.0f;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                super.onAnimationStart(animator);
                b.this.mRotationCount = 0.0f;
            }
        };
        init(context);
        arE();
        c(this.mAnimatorListener);
    }

    private void init(Context context) {
        this.mStrokeWidth = e.f(context, cIr);
        this.cIB = e.f(context, cIq);
        this.cIu = new float[3];
        this.cIt = cIs;
    }

    private void arE() {
        this.mPaint.setAntiAlias(true);
        this.mPaint.setStrokeWidth(this.mStrokeWidth);
        this.mPaint.setStyle(Paint.Style.STROKE);
        this.mPaint.setStrokeCap(Paint.Cap.ROUND);
        F((int) this.cIJ, (int) this.cIK);
    }

    public void setCircleColors(int i, int i2, int i3) {
        this.cIt = new int[]{i, i2, i3};
    }

    @Override // com.mimikko.mimikkoui.photo_process.durban.loading.d
    protected void draw(Canvas canvas) {
        int save = canvas.save();
        this.mTempBounds.set(this.mBounds);
        this.mTempBounds.inset(this.cIv, this.cIv);
        canvas.rotate(this.cIw, this.mTempBounds.centerX(), this.mTempBounds.centerY());
        for (int i = 0; i < 3; i++) {
            if (this.cIu[i] != 0.0f) {
                this.mPaint.setColor(this.cIt[i]);
                canvas.drawArc(this.mTempBounds, this.cIx, this.cIu[i], false, this.mPaint);
            }
        }
        canvas.restoreToCount(save);
    }

    @Override // com.mimikko.mimikkoui.photo_process.durban.loading.d
    protected void bm(float f) {
        if (f <= 0.5f) {
            this.cIy = this.cIA + (MATERIAL_INTERPOLATOR.getInterpolation(f / 0.5f) * cIl);
            float f2 = this.cIx - this.cIy;
            float abs = Math.abs(f2) / cIl;
            float interpolation = cIi.getInterpolation(abs) - LINEAR_INTERPOLATOR.getInterpolation(abs);
            float interpolation2 = cIh.getInterpolation(abs) - LINEAR_INTERPOLATOR.getInterpolation(abs);
            float f3 = -f2;
            this.cIu[0] = cIn[0] * f3 * (interpolation + 1.0f);
            this.cIu[1] = cIn[1] * f3 * 1.0f;
            this.cIu[2] = f3 * cIn[2] * (interpolation2 + 1.0f);
        }
        if (f > 0.5f) {
            this.cIx = this.cIz + (MATERIAL_INTERPOLATOR.getInterpolation((f - 0.5f) / 0.5f) * cIl);
            float f4 = this.cIx - this.cIy;
            float abs2 = Math.abs(f4) / cIl;
            if (abs2 > cIn[1]) {
                this.cIu[0] = -f4;
                this.cIu[1] = cIn[1] * cIl;
                this.cIu[2] = cIn[2] * cIl;
            } else if (abs2 > cIn[2]) {
                this.cIu[0] = 0.0f;
                this.cIu[1] = -f4;
                this.cIu[2] = cIn[2] * cIl;
            } else {
                this.cIu[0] = 0.0f;
                this.cIu[1] = 0.0f;
                this.cIu[2] = -f4;
            }
        }
        this.cIw = (f * 216.0f) + ((this.mRotationCount / 5.0f) * cIm);
    }

    @Override // com.mimikko.mimikkoui.photo_process.durban.loading.d
    protected void setAlpha(int i) {
        this.mPaint.setAlpha(i);
    }

    @Override // com.mimikko.mimikkoui.photo_process.durban.loading.d
    protected void setColorFilter(ColorFilter colorFilter) {
        this.mPaint.setColorFilter(colorFilter);
    }

    @Override // com.mimikko.mimikkoui.photo_process.durban.loading.d
    protected void reset() {
        resetOriginals();
    }

    private void F(float f, float f2) {
        float min = (Math.min(f, f2) / 2.0f) - this.cIB;
        float ceil = (float) Math.ceil(this.mStrokeWidth / 2.0f);
        if (min < ceil) {
            min = ceil;
        }
        this.cIv = min;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void storeOriginals() {
        this.cIz = this.cIx;
        this.cIA = this.cIx;
    }

    private void resetOriginals() {
        this.cIz = 0.0f;
        this.cIA = 0.0f;
        this.cIx = 0.0f;
        this.cIy = 0.0f;
        this.cIu[0] = 0.0f;
        this.cIu[1] = 0.0f;
        this.cIu[2] = 0.0f;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(a aVar) {
        this.cIJ = aVar.mWidth > 0 ? aVar.mWidth : this.cIJ;
        this.cIK = aVar.mHeight > 0 ? aVar.mHeight : this.cIK;
        this.mStrokeWidth = aVar.cID > 0 ? aVar.cID : this.mStrokeWidth;
        this.cIB = aVar.cIE > 0 ? aVar.cIE : this.cIB;
        this.mDuration = aVar.mDuration > 0 ? aVar.mDuration : this.mDuration;
        this.cIt = aVar.cIt != null ? aVar.cIt : this.cIt;
        arE();
        F(this.cIJ, this.cIK);
    }

    /* compiled from: LevelLoadingRenderer.java */
    public static class a {
        private int cID;
        private int cIE;
        private int[] cIt;
        private Context mContext;
        private int mDuration;
        private int mHeight;
        private int mWidth;

        public a(Context context) {
            this.mContext = context;
        }

        public a nd(int i) {
            this.mWidth = i;
            return this;
        }

        public a ne(int i) {
            this.mHeight = i;
            return this;
        }

        public a nf(int i) {
            this.cID = i;
            return this;
        }

        public a ng(int i) {
            this.cIE = i;
            return this;
        }

        public a nh(int i) {
            this.mDuration = i;
            return this;
        }

        public a s(int[] iArr) {
            this.cIt = iArr;
            return this;
        }

        public a ni(int i) {
            return s(new int[]{nj(i), nk(i), i});
        }

        public b arF() {
            b bVar = new b(this.mContext);
            bVar.a(this);
            return bVar;
        }

        private int nj(int i) {
            return (i & 255) | ((((i >> 24) & 255) / 3) << 24) | (((i >> 16) & 255) << 16) | (((i >> 8) & 255) << 8);
        }

        private int nk(int i) {
            return (i & 255) | (((((i >> 24) & 255) * 2) / 3) << 24) | (((i >> 16) & 255) << 16) | (((i >> 8) & 255) << 8);
        }
    }
}
