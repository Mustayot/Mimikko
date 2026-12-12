package com.github.chrisbanes.photoview;

import android.content.Context;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.support.v4.view.MotionEventCompat;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.ImageView;
import android.widget.OverScroller;
import com.tencent.bugly.beta.tinker.TinkerReport;

/* compiled from: PhotoViewAttacher.java */
/* loaded from: classes.dex */
public class j implements View.OnLayoutChangeListener, View.OnTouchListener, d {
    private static final int EDGE_LEFT = 0;
    private static final int EDGE_RIGHT = 1;
    private static float aSj = 1.75f;
    private static float aSk = 1.0f;
    private static int aSl = 200;
    private static final int aSm = -1;
    private static final int aSn = 2;
    private static int aSo = 1;
    private static float lJ = 3.0f;
    private e aSA;
    private g aSB;
    private f aSC;
    private h aSD;
    private i aSE;
    private b aSF;
    private float aSH;
    private GestureDetector aSu;
    private c aSv;
    private ImageView mImageView;
    private View.OnLongClickListener mLongClickListener;
    private View.OnClickListener mOnClickListener;
    private Interpolator mInterpolator = new AccelerateDecelerateInterpolator();
    private int aSp = aSl;
    private float Gw = aSk;
    private float aSq = aSj;
    private float aSr = lJ;
    private boolean aSs = true;
    private boolean aSt = false;
    private final Matrix aSw = new Matrix();
    private final Matrix aSx = new Matrix();
    private final Matrix aSy = new Matrix();
    private final RectF aSz = new RectF();
    private final float[] mMatrixValues = new float[9];
    private int aSG = 2;
    private boolean aSI = true;
    private ImageView.ScaleType aSJ = ImageView.ScaleType.FIT_CENTER;

    public j(ImageView imageView) {
        this.mImageView = imageView;
        imageView.setOnTouchListener(this);
        imageView.addOnLayoutChangeListener(this);
        if (imageView.isInEditMode()) {
            return;
        }
        this.aSH = 0.0f;
        this.aSv = new c(imageView.getContext(), this);
        this.aSu = new GestureDetector(imageView.getContext(), new GestureDetector.SimpleOnGestureListener() { // from class: com.github.chrisbanes.photoview.j.1
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public void onLongPress(MotionEvent motionEvent) {
                if (j.this.mLongClickListener != null) {
                    j.this.mLongClickListener.onLongClick(j.this.mImageView);
                }
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
                if (j.this.aSE == null || j.this.getScale() > j.aSk || MotionEventCompat.getPointerCount(motionEvent) > j.aSo || MotionEventCompat.getPointerCount(motionEvent2) > j.aSo) {
                    return false;
                }
                return j.this.aSE.onFling(motionEvent, motionEvent2, f, f2);
            }
        });
        this.aSu.setOnDoubleTapListener(new GestureDetector.OnDoubleTapListener() { // from class: com.github.chrisbanes.photoview.j.2
            @Override // android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTapEvent(MotionEvent motionEvent) {
                return false;
            }

            @Override // android.view.GestureDetector.OnDoubleTapListener
            public boolean onSingleTapConfirmed(MotionEvent motionEvent) {
                if (j.this.mOnClickListener != null) {
                    j.this.mOnClickListener.onClick(j.this.mImageView);
                }
                RectF displayRect = j.this.getDisplayRect();
                if (displayRect == null) {
                    return false;
                }
                float x = motionEvent.getX();
                float y = motionEvent.getY();
                if (!displayRect.contains(x, y)) {
                    if (j.this.aSC == null) {
                        return false;
                    }
                    j.this.aSC.onOutsidePhotoTap(j.this.mImageView);
                    return false;
                }
                float width = (x - displayRect.left) / displayRect.width();
                float height = (y - displayRect.top) / displayRect.height();
                if (j.this.aSB == null) {
                    return true;
                }
                j.this.aSB.a(j.this.mImageView, width, height);
                return true;
            }

            @Override // android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTap(MotionEvent motionEvent) {
                try {
                    float scale = j.this.getScale();
                    float x = motionEvent.getX();
                    float y = motionEvent.getY();
                    if (scale < j.this.getMediumScale()) {
                        j.this.setScale(j.this.getMediumScale(), x, y, true);
                    } else if (scale >= j.this.getMediumScale() && scale < j.this.getMaximumScale()) {
                        j.this.setScale(j.this.getMaximumScale(), x, y, true);
                    } else {
                        j.this.setScale(j.this.getMinimumScale(), x, y, true);
                    }
                } catch (ArrayIndexOutOfBoundsException unused) {
                }
                return true;
            }
        });
    }

    public void setOnDoubleTapListener(GestureDetector.OnDoubleTapListener onDoubleTapListener) {
        this.aSu.setOnDoubleTapListener(onDoubleTapListener);
    }

    public void setOnScaleChangeListener(h hVar) {
        this.aSD = hVar;
    }

    public void setOnSingleFlingListener(i iVar) {
        this.aSE = iVar;
    }

    public boolean GM() {
        return this.aSI;
    }

    public RectF getDisplayRect() {
        GQ();
        return g(GN());
    }

    public boolean d(Matrix matrix) {
        if (matrix == null) {
            throw new IllegalArgumentException("Matrix cannot be null");
        }
        if (this.mImageView.getDrawable() == null) {
            return false;
        }
        this.aSy.set(matrix);
        f(GN());
        GQ();
        return true;
    }

    public void am(float f) {
        this.aSH = f % 360.0f;
        update();
        setRotationBy(this.aSH);
        GP();
    }

    public void setRotationTo(float f) {
        this.aSy.setRotate(f % 360.0f);
        GP();
    }

    public void setRotationBy(float f) {
        this.aSy.postRotate(f % 360.0f);
        GP();
    }

    public float getMinimumScale() {
        return this.Gw;
    }

    public float getMediumScale() {
        return this.aSq;
    }

    public float getMaximumScale() {
        return this.aSr;
    }

    public float getScale() {
        return (float) Math.sqrt(((float) Math.pow(a(this.aSy, 0), 2.0d)) + ((float) Math.pow(a(this.aSy, 3), 2.0d)));
    }

    public ImageView.ScaleType getScaleType() {
        return this.aSJ;
    }

    @Override // com.github.chrisbanes.photoview.d
    public void r(float f, float f2) {
        if (this.aSv.GL()) {
            return;
        }
        this.aSy.postTranslate(f, f2);
        GP();
        ViewParent parent = this.mImageView.getParent();
        if (!this.aSs || this.aSv.GL() || this.aSt) {
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
        } else if ((this.aSG == 2 || ((this.aSG == 0 && f >= 1.0f) || (this.aSG == 1 && f <= -1.0f))) && parent != null) {
            parent.requestDisallowInterceptTouchEvent(false);
        }
    }

    @Override // com.github.chrisbanes.photoview.d
    public void c(float f, float f2, float f3, float f4) {
        this.aSF = new b(this.mImageView.getContext());
        this.aSF.j(b(this.mImageView), c(this.mImageView), (int) f3, (int) f4);
        this.mImageView.post(this.aSF);
    }

    @Override // android.view.View.OnLayoutChangeListener
    public void onLayoutChange(View view, int i, int i2, int i3, int i4, int i5, int i6, int i7, int i8) {
        s(this.mImageView.getDrawable());
    }

    @Override // com.github.chrisbanes.photoview.d
    public void f(float f, float f2, float f3) {
        if (getScale() < this.aSr || f < 1.0f) {
            if (getScale() > this.Gw || f > 1.0f) {
                if (this.aSD != null) {
                    this.aSD.g(f, f2, f3);
                }
                this.aSy.postScale(f, f, f2, f3);
                GP();
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:15:0x0056  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0090  */
    /* JADX WARN: Removed duplicated region for block: B:35:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:38:0x008b  */
    @Override // android.view.View.OnTouchListener
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouch(View view, MotionEvent motionEvent) {
        RectF displayRect;
        boolean z;
        boolean z2;
        boolean z3 = false;
        if (!this.aSI || !l.d((ImageView) view)) {
            return false;
        }
        int action = motionEvent.getAction();
        if (action != 3) {
            switch (action) {
                case 0:
                    ViewParent parent = view.getParent();
                    if (parent != null) {
                        parent.requestDisallowInterceptTouchEvent(true);
                    }
                    GR();
                    z = false;
                    break;
                case 1:
                    break;
                default:
                    z = false;
                    break;
            }
            if (this.aSv != null) {
                boolean GL = this.aSv.GL();
                boolean isDragging = this.aSv.isDragging();
                boolean onTouchEvent = this.aSv.onTouchEvent(motionEvent);
                boolean z4 = (GL || this.aSv.GL()) ? false : true;
                boolean z5 = (isDragging || this.aSv.isDragging()) ? false : true;
                if (z4 && z5) {
                    z3 = true;
                }
                this.aSt = z3;
                z2 = onTouchEvent;
            } else {
                z2 = z;
            }
            if (this.aSu != null && this.aSu.onTouchEvent(motionEvent)) {
                return true;
            }
        }
        if (getScale() < this.Gw && (displayRect = getDisplayRect()) != null) {
            view.post(new a(getScale(), this.Gw, displayRect.centerX(), displayRect.centerY()));
            z = true;
            if (this.aSv != null) {
            }
            return this.aSu != null ? z2 : z2;
        }
        z = false;
        if (this.aSv != null) {
        }
        if (this.aSu != null) {
        }
    }

    public void setAllowParentInterceptOnEdge(boolean z) {
        this.aSs = z;
    }

    public void setMinimumScale(float f) {
        l.h(f, this.aSq, this.aSr);
        this.Gw = f;
    }

    public void setMediumScale(float f) {
        l.h(this.Gw, f, this.aSr);
        this.aSq = f;
    }

    public void setMaximumScale(float f) {
        l.h(this.Gw, this.aSq, f);
        this.aSr = f;
    }

    public void setScaleLevels(float f, float f2, float f3) {
        l.h(f, f2, f3);
        this.Gw = f;
        this.aSq = f2;
        this.aSr = f3;
    }

    public void setOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        this.mLongClickListener = onLongClickListener;
    }

    public void setOnClickListener(View.OnClickListener onClickListener) {
        this.mOnClickListener = onClickListener;
    }

    public void setOnMatrixChangeListener(e eVar) {
        this.aSA = eVar;
    }

    public void setOnPhotoTapListener(g gVar) {
        this.aSB = gVar;
    }

    public void setOnOutsidePhotoTapListener(f fVar) {
        this.aSC = fVar;
    }

    public void setScale(float f) {
        setScale(f, false);
    }

    public void setScale(float f, boolean z) {
        setScale(f, this.mImageView.getRight() / 2, this.mImageView.getBottom() / 2, z);
    }

    public void setScale(float f, float f2, float f3, boolean z) {
        if (f < this.Gw || f > this.aSr) {
            throw new IllegalArgumentException("Scale must be within the range of minScale and maxScale");
        }
        if (z) {
            this.mImageView.post(new a(getScale(), f, f2, f3));
        } else {
            this.aSy.setScale(f, f, f2, f3);
            GP();
        }
    }

    public void a(Interpolator interpolator) {
        this.mInterpolator = interpolator;
    }

    public void setScaleType(ImageView.ScaleType scaleType) {
        if (!l.a(scaleType) || scaleType == this.aSJ) {
            return;
        }
        this.aSJ = scaleType;
        update();
    }

    public void setZoomable(boolean z) {
        this.aSI = z;
        update();
    }

    public void update() {
        if (this.aSI) {
            s(this.mImageView.getDrawable());
        } else {
            GO();
        }
    }

    public void c(Matrix matrix) {
        matrix.set(GN());
    }

    public void e(Matrix matrix) {
        matrix.set(this.aSy);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Matrix GN() {
        this.aSx.set(this.aSw);
        this.aSx.postConcat(this.aSy);
        return this.aSx;
    }

    public Matrix getImageMatrix() {
        return this.aSx;
    }

    public void setZoomTransitionDuration(int i) {
        this.aSp = i;
    }

    private float a(Matrix matrix, int i) {
        matrix.getValues(this.mMatrixValues);
        return this.mMatrixValues[i];
    }

    private void GO() {
        this.aSy.reset();
        setRotationBy(this.aSH);
        f(GN());
        GQ();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void f(Matrix matrix) {
        RectF g;
        this.mImageView.setImageMatrix(matrix);
        if (this.aSA == null || (g = g(matrix)) == null) {
            return;
        }
        this.aSA.a(g);
    }

    private void GP() {
        if (GQ()) {
            f(GN());
        }
    }

    private RectF g(Matrix matrix) {
        if (this.mImageView.getDrawable() == null) {
            return null;
        }
        this.aSz.set(0.0f, 0.0f, r0.getIntrinsicWidth(), r0.getIntrinsicHeight());
        matrix.mapRect(this.aSz);
        return this.aSz;
    }

    private void s(Drawable drawable) {
        if (drawable == null) {
            return;
        }
        float b2 = b(this.mImageView);
        float c = c(this.mImageView);
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        this.aSw.reset();
        float f = intrinsicWidth;
        float f2 = b2 / f;
        float f3 = intrinsicHeight;
        float f4 = c / f3;
        if (this.aSJ == ImageView.ScaleType.CENTER) {
            this.aSw.postTranslate((b2 - f) / 2.0f, (c - f3) / 2.0f);
        } else if (this.aSJ == ImageView.ScaleType.CENTER_CROP) {
            float max = Math.max(f2, f4);
            this.aSw.postScale(max, max);
            this.aSw.postTranslate((b2 - (f * max)) / 2.0f, (c - (f3 * max)) / 2.0f);
        } else if (this.aSJ == ImageView.ScaleType.CENTER_INSIDE) {
            float min = Math.min(1.0f, Math.min(f2, f4));
            this.aSw.postScale(min, min);
            this.aSw.postTranslate((b2 - (f * min)) / 2.0f, (c - (f3 * min)) / 2.0f);
        } else {
            RectF rectF = new RectF(0.0f, 0.0f, f, f3);
            RectF rectF2 = new RectF(0.0f, 0.0f, b2, c);
            if (((int) this.aSH) % TinkerReport.KEY_APPLIED_VERSION_CHECK != 0) {
                rectF = new RectF(0.0f, 0.0f, f3, f);
            }
            switch (AnonymousClass3.$SwitchMap$android$widget$ImageView$ScaleType[this.aSJ.ordinal()]) {
                case 1:
                    this.aSw.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.CENTER);
                    break;
                case 2:
                    this.aSw.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.START);
                    break;
                case 3:
                    this.aSw.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.END);
                    break;
                case 4:
                    this.aSw.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.FILL);
                    break;
            }
        }
        GO();
    }

    /* compiled from: PhotoViewAttacher.java */
    /* renamed from: com.github.chrisbanes.photoview.j$3, reason: invalid class name */
    static /* synthetic */ class AnonymousClass3 {
        static final /* synthetic */ int[] $SwitchMap$android$widget$ImageView$ScaleType = new int[ImageView.ScaleType.values().length];

        static {
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_CENTER.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_START.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_END.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_XY.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
        }
    }

    private boolean GQ() {
        float f;
        float f2;
        RectF g = g(GN());
        if (g == null) {
            return false;
        }
        float height = g.height();
        float width = g.width();
        float c = c(this.mImageView);
        float f3 = 0.0f;
        if (height <= c) {
            switch (AnonymousClass3.$SwitchMap$android$widget$ImageView$ScaleType[this.aSJ.ordinal()]) {
                case 2:
                    f = -g.top;
                    break;
                case 3:
                    f = (c - height) - g.top;
                    break;
                default:
                    f = ((c - height) / 2.0f) - g.top;
                    break;
            }
        } else if (g.top > 0.0f) {
            f = -g.top;
        } else {
            f = g.bottom < c ? c - g.bottom : 0.0f;
        }
        float b2 = b(this.mImageView);
        if (width <= b2) {
            switch (AnonymousClass3.$SwitchMap$android$widget$ImageView$ScaleType[this.aSJ.ordinal()]) {
                case 2:
                    f3 = -g.left;
                    break;
                case 3:
                    f2 = (b2 - width) - g.left;
                    f3 = f2;
                    break;
                default:
                    f2 = ((b2 - width) / 2.0f) - g.left;
                    f3 = f2;
                    break;
            }
            this.aSG = 2;
        } else if (g.left > 0.0f) {
            this.aSG = 0;
            f3 = -g.left;
        } else if (g.right < b2) {
            f3 = b2 - g.right;
            this.aSG = 1;
        } else {
            this.aSG = -1;
        }
        this.aSy.postTranslate(f3, f);
        return true;
    }

    private int b(ImageView imageView) {
        return (imageView.getWidth() - imageView.getPaddingLeft()) - imageView.getPaddingRight();
    }

    private int c(ImageView imageView) {
        return (imageView.getHeight() - imageView.getPaddingTop()) - imageView.getPaddingBottom();
    }

    private void GR() {
        if (this.aSF != null) {
            this.aSF.GR();
            this.aSF = null;
        }
    }

    /* compiled from: PhotoViewAttacher.java */
    private class a implements Runnable {
        private final float aSL;
        private final float aSM;
        private final float aSN;
        private final float aSO;
        private final long mStartTime = System.currentTimeMillis();

        public a(float f, float f2, float f3, float f4) {
            this.aSL = f3;
            this.aSM = f4;
            this.aSN = f;
            this.aSO = f2;
        }

        @Override // java.lang.Runnable
        public void run() {
            float GU = GU();
            j.this.f((this.aSN + ((this.aSO - this.aSN) * GU)) / j.this.getScale(), this.aSL, this.aSM);
            if (GU < 1.0f) {
                com.github.chrisbanes.photoview.b.postOnAnimation(j.this.mImageView, this);
            }
        }

        private float GU() {
            return j.this.mInterpolator.getInterpolation(Math.min(1.0f, ((System.currentTimeMillis() - this.mStartTime) * 1.0f) / j.this.aSp));
        }
    }

    /* compiled from: PhotoViewAttacher.java */
    private class b implements Runnable {
        private int QX;
        private int aSP;
        private final OverScroller mScroller;

        public b(Context context) {
            this.mScroller = new OverScroller(context);
        }

        public void GR() {
            this.mScroller.forceFinished(true);
        }

        public void j(int i, int i2, int i3, int i4) {
            int i5;
            int i6;
            int i7;
            int i8;
            RectF displayRect = j.this.getDisplayRect();
            if (displayRect == null) {
                return;
            }
            int round = Math.round(-displayRect.left);
            float f = i;
            if (f < displayRect.width()) {
                i6 = Math.round(displayRect.width() - f);
                i5 = 0;
            } else {
                i5 = round;
                i6 = i5;
            }
            int round2 = Math.round(-displayRect.top);
            float f2 = i2;
            if (f2 < displayRect.height()) {
                i8 = Math.round(displayRect.height() - f2);
                i7 = 0;
            } else {
                i7 = round2;
                i8 = i7;
            }
            this.aSP = round;
            this.QX = round2;
            if (round == i6 && round2 == i8) {
                return;
            }
            this.mScroller.fling(round, round2, i3, i4, i5, i6, i7, i8, 0, 0);
        }

        @Override // java.lang.Runnable
        public void run() {
            if (!this.mScroller.isFinished() && this.mScroller.computeScrollOffset()) {
                int currX = this.mScroller.getCurrX();
                int currY = this.mScroller.getCurrY();
                j.this.aSy.postTranslate(this.aSP - currX, this.QX - currY);
                j.this.f(j.this.GN());
                this.aSP = currX;
                this.QX = currY;
                com.github.chrisbanes.photoview.b.postOnAnimation(j.this.mImageView, this);
            }
        }
    }
}
