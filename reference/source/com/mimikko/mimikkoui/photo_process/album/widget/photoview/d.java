package com.mimikko.mimikkoui.photo_process.album.widget.photoview;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;
import android.support.v4.view.MotionEventCompat;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.Interpolator;
import android.widget.ImageView;
import com.tencent.bugly.beta.tinker.TinkerReport;
import def.bde;
import def.bdf;
import def.bdg;
import def.bdk;
import java.lang.ref.WeakReference;

/* compiled from: PhotoViewAttacher.java */
/* loaded from: classes2.dex */
public class d implements View.OnTouchListener, ViewTreeObserver.OnGlobalLayoutListener, com.mimikko.mimikkoui.photo_process.album.widget.photoview.c, bdf {
    static final int EDGE_LEFT = 0;
    static final int EDGE_RIGHT = 1;
    static final int aSm = -1;
    static final int aSn = 2;
    static int aSo = 1;
    private float Gw;
    private int aSG;
    private float aSH;
    private boolean aSI;
    private ImageView.ScaleType aSJ;
    private float aSq;
    private float aSr;
    private boolean aSs;
    private boolean aSt;
    private GestureDetector aSu;
    private final Matrix aSw;
    private final Matrix aSx;
    private final Matrix aSy;
    private final RectF aSz;
    int cGX;
    private WeakReference<ImageView> cGY;
    private bde cGZ;
    private c cHa;
    private InterfaceC0070d cHb;
    private g cHc;
    private e cHd;
    private f cHe;
    private int cHf;
    private int cHg;
    private int cHh;
    private int cHi;
    private b cHj;
    private Interpolator mInterpolator;
    private View.OnLongClickListener mLongClickListener;
    private final float[] mMatrixValues;

    /* compiled from: PhotoViewAttacher.java */
    public interface c {
        void a(RectF rectF);
    }

    /* compiled from: PhotoViewAttacher.java */
    /* renamed from: com.mimikko.mimikkoui.photo_process.album.widget.photoview.d$d, reason: collision with other inner class name */
    public interface InterfaceC0070d {
        void arj();

        void d(View view, float f, float f2);
    }

    /* compiled from: PhotoViewAttacher.java */
    public interface e {
        void g(float f, float f2, float f3);
    }

    /* compiled from: PhotoViewAttacher.java */
    public interface f {
        boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2);
    }

    /* compiled from: PhotoViewAttacher.java */
    public interface g {
        void e(View view, float f, float f2);
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public com.mimikko.mimikkoui.photo_process.album.widget.photoview.c are() {
        return this;
    }

    private static void h(float f2, float f3, float f4) {
        if (f2 >= f3) {
            throw new IllegalArgumentException("Minimum zoom has to be less than Medium zoom. Call setMinimumZoom() with a more appropriate value");
        }
        if (f3 >= f4) {
            throw new IllegalArgumentException("Medium zoom has to be less than Maximum zoom. Call setMaximumZoom() with a more appropriate value");
        }
    }

    private static boolean d(ImageView imageView) {
        return (imageView == null || imageView.getDrawable() == null) ? false : true;
    }

    /* compiled from: PhotoViewAttacher.java */
    /* renamed from: com.mimikko.mimikkoui.photo_process.album.widget.photoview.d$2, reason: invalid class name */
    static /* synthetic */ class AnonymousClass2 {
        static final /* synthetic */ int[] $SwitchMap$android$widget$ImageView$ScaleType = new int[ImageView.ScaleType.values().length];

        static {
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.MATRIX.ordinal()] = 1;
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
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_CENTER.ordinal()] = 4;
            } catch (NoSuchFieldError unused4) {
            }
            try {
                $SwitchMap$android$widget$ImageView$ScaleType[ImageView.ScaleType.FIT_XY.ordinal()] = 5;
            } catch (NoSuchFieldError unused5) {
            }
        }
    }

    private static boolean a(ImageView.ScaleType scaleType) {
        if (scaleType == null) {
            return false;
        }
        if (AnonymousClass2.$SwitchMap$android$widget$ImageView$ScaleType[scaleType.ordinal()] != 1) {
            return true;
        }
        throw new IllegalArgumentException(scaleType.name() + " is not supported in PhotoView");
    }

    private static void g(ImageView imageView) {
        if (imageView == null || (imageView instanceof com.mimikko.mimikkoui.photo_process.album.widget.photoview.c) || ImageView.ScaleType.MATRIX.equals(imageView.getScaleType())) {
            return;
        }
        imageView.setScaleType(ImageView.ScaleType.MATRIX);
    }

    public d(ImageView imageView) {
        this(imageView, true);
    }

    public d(ImageView imageView, boolean z) {
        this.mInterpolator = new AccelerateDecelerateInterpolator();
        this.cGX = 200;
        this.Gw = 1.0f;
        this.aSq = 1.75f;
        this.aSr = 3.0f;
        this.aSs = true;
        this.aSt = false;
        this.aSw = new Matrix();
        this.aSx = new Matrix();
        this.aSy = new Matrix();
        this.aSz = new RectF();
        this.mMatrixValues = new float[9];
        this.aSG = 2;
        this.aSJ = ImageView.ScaleType.FIT_CENTER;
        this.cGY = new WeakReference<>(imageView);
        imageView.setDrawingCacheEnabled(true);
        imageView.setOnTouchListener(this);
        ViewTreeObserver viewTreeObserver = imageView.getViewTreeObserver();
        if (viewTreeObserver != null) {
            viewTreeObserver.addOnGlobalLayoutListener(this);
        }
        g(imageView);
        if (imageView.isInEditMode()) {
            return;
        }
        this.cGZ = bdg.a(imageView.getContext(), this);
        this.aSu = new GestureDetector(imageView.getContext(), new GestureDetector.SimpleOnGestureListener() { // from class: com.mimikko.mimikkoui.photo_process.album.widget.photoview.d.1
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public void onLongPress(MotionEvent motionEvent) {
                if (d.this.mLongClickListener != null) {
                    d.this.mLongClickListener.onLongClick(d.this.arf());
                }
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f2, float f3) {
                if (d.this.cHe == null || d.this.getScale() > 1.0f || MotionEventCompat.getPointerCount(motionEvent) > d.aSo || MotionEventCompat.getPointerCount(motionEvent2) > d.aSo) {
                    return false;
                }
                return d.this.cHe.onFling(motionEvent, motionEvent2, f2, f3);
            }
        });
        this.aSu.setOnDoubleTapListener(new com.mimikko.mimikkoui.photo_process.album.widget.photoview.b(this));
        this.aSH = 0.0f;
        setZoomable(z);
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setOnDoubleTapListener(GestureDetector.OnDoubleTapListener onDoubleTapListener) {
        if (onDoubleTapListener != null) {
            this.aSu.setOnDoubleTapListener(onDoubleTapListener);
        } else {
            this.aSu.setOnDoubleTapListener(new com.mimikko.mimikkoui.photo_process.album.widget.photoview.b(this));
        }
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void a(e eVar) {
        this.cHd = eVar;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void a(f fVar) {
        this.cHe = fVar;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public boolean arc() {
        return this.aSI;
    }

    public void cleanup() {
        if (this.cGY == null) {
            return;
        }
        ImageView imageView = this.cGY.get();
        if (imageView != null) {
            ViewTreeObserver viewTreeObserver = imageView.getViewTreeObserver();
            if (viewTreeObserver != null && viewTreeObserver.isAlive()) {
                viewTreeObserver.removeGlobalOnLayoutListener(this);
            }
            imageView.setOnTouchListener(null);
            GR();
        }
        if (this.aSu != null) {
            this.aSu.setOnDoubleTapListener(null);
        }
        this.cHa = null;
        this.cHb = null;
        this.cHc = null;
        this.cGY = null;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public RectF getDisplayRect() {
        GQ();
        return g(GN());
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public boolean d(Matrix matrix) {
        if (matrix == null) {
            throw new IllegalArgumentException("Matrix cannot be null");
        }
        ImageView arf = arf();
        if (arf == null || arf.getDrawable() == null) {
            return false;
        }
        this.aSy.set(matrix);
        f(GN());
        GQ();
        return true;
    }

    public void am(float f2) {
        this.aSH = f2 % 360.0f;
        update();
        setRotationBy(this.aSH);
        GP();
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setRotationTo(float f2) {
        this.aSy.setRotate(f2 % 360.0f);
        GP();
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setRotationBy(float f2) {
        this.aSy.postRotate(f2 % 360.0f);
        GP();
    }

    public ImageView arf() {
        ImageView imageView = this.cGY != null ? this.cGY.get() : null;
        if (imageView == null) {
            cleanup();
        }
        return imageView;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public float getMinimumScale() {
        return this.Gw;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public float getMediumScale() {
        return this.aSq;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public float getMaximumScale() {
        return this.aSr;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public float getScale() {
        return (float) Math.sqrt(((float) Math.pow(a(this.aSy, 0), 2.0d)) + ((float) Math.pow(a(this.aSy, 3), 2.0d)));
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public ImageView.ScaleType getScaleType() {
        return this.aSJ;
    }

    @Override // def.bdf
    public void r(float f2, float f3) {
        if (this.cGZ.GL()) {
            return;
        }
        ImageView arf = arf();
        this.aSy.postTranslate(f2, f3);
        GP();
        ViewParent parent = arf.getParent();
        if (!this.aSs || this.cGZ.GL() || this.aSt) {
            if (parent != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
        } else if ((this.aSG == 2 || ((this.aSG == 0 && f2 >= 1.0f) || (this.aSG == 1 && f2 <= -1.0f))) && parent != null) {
            parent.requestDisallowInterceptTouchEvent(false);
        }
    }

    @Override // def.bdf
    public void c(float f2, float f3, float f4, float f5) {
        ImageView arf = arf();
        this.cHj = new b(arf.getContext());
        this.cHj.j(b(arf), c(arf), (int) f4, (int) f5);
        arf.post(this.cHj);
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public void onGlobalLayout() {
        ImageView arf = arf();
        if (arf != null) {
            if (this.aSI) {
                int top = arf.getTop();
                int right = arf.getRight();
                int bottom = arf.getBottom();
                int left = arf.getLeft();
                if (top == this.cHf && bottom == this.cHh && left == this.cHi && right == this.cHg) {
                    return;
                }
                s(arf.getDrawable());
                this.cHf = top;
                this.cHg = right;
                this.cHh = bottom;
                this.cHi = left;
                return;
            }
            s(arf.getDrawable());
        }
    }

    @Override // def.bdf
    public void f(float f2, float f3, float f4) {
        if (getScale() < this.aSr || f2 < 1.0f) {
            if (getScale() > this.Gw || f2 > 1.0f) {
                if (this.cHd != null) {
                    this.cHd.g(f2, f3, f4);
                }
                this.aSy.postScale(f2, f2, f3, f4);
                GP();
            }
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:14:0x0056  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0090  */
    /* JADX WARN: Removed duplicated region for block: B:34:? A[ADDED_TO_REGION, RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:37:0x008b  */
    @Override // android.view.View.OnTouchListener
    @SuppressLint({"ClickableViewAccessibility"})
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouch(View view, MotionEvent motionEvent) {
        RectF displayRect;
        boolean z;
        boolean z2;
        boolean z3 = false;
        if (!this.aSI || !d((ImageView) view)) {
            return false;
        }
        ViewParent parent = view.getParent();
        int action = motionEvent.getAction();
        if (action != 3) {
            switch (action) {
                case 0:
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
            if (this.cGZ != null) {
                boolean GL = this.cGZ.GL();
                boolean isDragging = this.cGZ.isDragging();
                boolean onTouchEvent = this.cGZ.onTouchEvent(motionEvent);
                boolean z4 = (GL || this.cGZ.GL()) ? false : true;
                boolean z5 = (isDragging || this.cGZ.isDragging()) ? false : true;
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
            if (this.cGZ != null) {
            }
            return this.aSu != null ? z2 : z2;
        }
        z = false;
        if (this.cGZ != null) {
        }
        if (this.aSu != null) {
        }
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setAllowParentInterceptOnEdge(boolean z) {
        this.aSs = z;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setMinimumScale(float f2) {
        h(f2, this.aSq, this.aSr);
        this.Gw = f2;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setMediumScale(float f2) {
        h(this.Gw, f2, this.aSr);
        this.aSq = f2;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setMaximumScale(float f2) {
        h(this.Gw, this.aSq, f2);
        this.aSr = f2;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setScaleLevels(float f2, float f3, float f4) {
        h(f2, f3, f4);
        this.Gw = f2;
        this.aSq = f3;
        this.aSr = f4;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        this.mLongClickListener = onLongClickListener;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void a(c cVar) {
        this.cHa = cVar;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void a(InterfaceC0070d interfaceC0070d) {
        this.cHb = interfaceC0070d;
    }

    @Nullable
    InterfaceC0070d arg() {
        return this.cHb;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void a(g gVar) {
        this.cHc = gVar;
    }

    @Nullable
    g arh() {
        return this.cHc;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setScale(float f2) {
        setScale(f2, false);
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setScale(float f2, boolean z) {
        if (arf() != null) {
            setScale(f2, r0.getRight() / 2, r0.getBottom() / 2, z);
        }
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setScale(float f2, float f3, float f4, boolean z) {
        ImageView arf = arf();
        if (arf == null || f2 < this.Gw || f2 > this.aSr) {
            return;
        }
        if (z) {
            arf.post(new a(getScale(), f2, f3, f4));
        } else {
            this.aSy.setScale(f2, f2, f3, f4);
            GP();
        }
    }

    public void a(Interpolator interpolator) {
        this.mInterpolator = interpolator;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setScaleType(ImageView.ScaleType scaleType) {
        if (!a(scaleType) || scaleType == this.aSJ) {
            return;
        }
        this.aSJ = scaleType;
        update();
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setZoomable(boolean z) {
        this.aSI = z;
        update();
    }

    public void update() {
        ImageView arf = arf();
        if (arf != null) {
            if (this.aSI) {
                g(arf);
                s(arf.getDrawable());
            } else {
                GO();
            }
        }
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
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

    private void GR() {
        if (this.cHj != null) {
            this.cHj.GR();
            this.cHj = null;
        }
    }

    public Matrix getImageMatrix() {
        return this.aSx;
    }

    private void GP() {
        if (GQ()) {
            f(GN());
        }
    }

    private void ari() {
        ImageView arf = arf();
        if (arf != null && !(arf instanceof com.mimikko.mimikkoui.photo_process.album.widget.photoview.c) && !ImageView.ScaleType.MATRIX.equals(arf.getScaleType())) {
            throw new IllegalStateException("The ImageView's ScaleType has been changed since attaching a PhotoViewAttacher. You should call setScaleType on the PhotoViewAttacher instead of on the ImageView");
        }
    }

    private boolean GQ() {
        RectF g2;
        float f2;
        float f3;
        ImageView arf = arf();
        if (arf == null || (g2 = g(GN())) == null) {
            return false;
        }
        float height = g2.height();
        float width = g2.width();
        float c2 = c(arf);
        float f4 = 0.0f;
        if (height <= c2) {
            switch (AnonymousClass2.$SwitchMap$android$widget$ImageView$ScaleType[this.aSJ.ordinal()]) {
                case 2:
                    f2 = -g2.top;
                    break;
                case 3:
                    f2 = (c2 - height) - g2.top;
                    break;
                default:
                    f2 = ((c2 - height) / 2.0f) - g2.top;
                    break;
            }
        } else if (g2.top > 0.0f) {
            f2 = -g2.top;
        } else {
            f2 = g2.bottom < c2 ? c2 - g2.bottom : 0.0f;
        }
        float b2 = b(arf);
        if (width <= b2) {
            switch (AnonymousClass2.$SwitchMap$android$widget$ImageView$ScaleType[this.aSJ.ordinal()]) {
                case 2:
                    f3 = -g2.left;
                    break;
                case 3:
                    f3 = (b2 - width) - g2.left;
                    break;
                default:
                    f3 = ((b2 - width) / 2.0f) - g2.left;
                    break;
            }
            f4 = f3;
            this.aSG = 2;
        } else if (g2.left > 0.0f) {
            this.aSG = 0;
            f4 = -g2.left;
        } else if (g2.right < b2) {
            f4 = b2 - g2.right;
            this.aSG = 1;
        } else {
            this.aSG = -1;
        }
        this.aSy.postTranslate(f4, f2);
        return true;
    }

    private RectF g(Matrix matrix) {
        Drawable drawable;
        ImageView arf = arf();
        if (arf == null || (drawable = arf.getDrawable()) == null) {
            return null;
        }
        this.aSz.set(0.0f, 0.0f, drawable.getIntrinsicWidth(), drawable.getIntrinsicHeight());
        matrix.mapRect(this.aSz);
        return this.aSz;
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public Bitmap ard() {
        ImageView arf = arf();
        if (arf == null) {
            return null;
        }
        return arf.getDrawingCache();
    }

    @Override // com.mimikko.mimikkoui.photo_process.album.widget.photoview.c
    public void setZoomTransitionDuration(int i) {
        if (i < 0) {
            i = 200;
        }
        this.cGX = i;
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
        RectF g2;
        ImageView arf = arf();
        if (arf != null) {
            ari();
            arf.setImageMatrix(matrix);
            if (this.cHa == null || (g2 = g(matrix)) == null) {
                return;
            }
            this.cHa.a(g2);
        }
    }

    private void s(Drawable drawable) {
        ImageView arf = arf();
        if (arf == null || drawable == null) {
            return;
        }
        float b2 = b(arf);
        float c2 = c(arf);
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        this.aSw.reset();
        float f2 = intrinsicWidth;
        float f3 = b2 / f2;
        float f4 = intrinsicHeight;
        float f5 = c2 / f4;
        if (this.aSJ == ImageView.ScaleType.CENTER) {
            this.aSw.postTranslate((b2 - f2) / 2.0f, (c2 - f4) / 2.0f);
        } else if (this.aSJ == ImageView.ScaleType.CENTER_CROP) {
            float max = Math.max(f3, f5);
            this.aSw.postScale(max, max);
            this.aSw.postTranslate((b2 - (f2 * max)) / 2.0f, (c2 - (f4 * max)) / 2.0f);
        } else if (this.aSJ == ImageView.ScaleType.CENTER_INSIDE) {
            float min = Math.min(1.0f, Math.min(f3, f5));
            this.aSw.postScale(min, min);
            this.aSw.postTranslate((b2 - (f2 * min)) / 2.0f, (c2 - (f4 * min)) / 2.0f);
        } else {
            RectF rectF = new RectF(0.0f, 0.0f, f2, f4);
            RectF rectF2 = new RectF(0.0f, 0.0f, b2, c2);
            if (((int) this.aSH) % TinkerReport.KEY_APPLIED_VERSION_CHECK != 0) {
                rectF = new RectF(0.0f, 0.0f, f4, f2);
            }
            switch (AnonymousClass2.$SwitchMap$android$widget$ImageView$ScaleType[this.aSJ.ordinal()]) {
                case 2:
                    this.aSw.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.START);
                    break;
                case 3:
                    this.aSw.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.END);
                    break;
                case 4:
                    this.aSw.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.CENTER);
                    break;
                case 5:
                    this.aSw.setRectToRect(rectF, rectF2, Matrix.ScaleToFit.FILL);
                    break;
            }
        }
        GO();
    }

    private int b(ImageView imageView) {
        if (imageView == null) {
            return 0;
        }
        return (imageView.getWidth() - imageView.getPaddingLeft()) - imageView.getPaddingRight();
    }

    private int c(ImageView imageView) {
        if (imageView == null) {
            return 0;
        }
        return (imageView.getHeight() - imageView.getPaddingTop()) - imageView.getPaddingBottom();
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
            ImageView arf = d.this.arf();
            if (arf == null) {
                return;
            }
            float GU = GU();
            d.this.f((this.aSN + ((this.aSO - this.aSN) * GU)) / d.this.getScale(), this.aSL, this.aSM);
            if (GU < 1.0f) {
                com.mimikko.mimikkoui.photo_process.album.widget.photoview.a.postOnAnimation(arf, this);
            }
        }

        private float GU() {
            return d.this.mInterpolator.getInterpolation(Math.min(1.0f, ((System.currentTimeMillis() - this.mStartTime) * 1.0f) / d.this.cGX));
        }
    }

    /* compiled from: PhotoViewAttacher.java */
    private class b implements Runnable {
        private int QX;
        private int aSP;
        private final bdk cHl;

        public b(Context context) {
            this.cHl = bdk.fq(context);
        }

        public void GR() {
            this.cHl.forceFinished(true);
        }

        public void j(int i, int i2, int i3, int i4) {
            int i5;
            int i6;
            int i7;
            int i8;
            RectF displayRect = d.this.getDisplayRect();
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
            this.cHl.fling(round, round2, i3, i4, i5, i6, i7, i8, 0, 0);
        }

        @Override // java.lang.Runnable
        public void run() {
            ImageView arf;
            if (this.cHl.isFinished() || (arf = d.this.arf()) == null || !this.cHl.computeScrollOffset()) {
                return;
            }
            int currX = this.cHl.getCurrX();
            int currY = this.cHl.getCurrY();
            d.this.aSy.postTranslate(this.aSP - currX, this.QX - currY);
            d.this.f(d.this.GN());
            this.aSP = currX;
            this.QX = currY;
            com.mimikko.mimikkoui.photo_process.album.widget.photoview.a.postOnAnimation(arf, this);
        }
    }
}
