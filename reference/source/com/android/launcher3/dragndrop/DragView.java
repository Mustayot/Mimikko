package com.android.launcher3.dragndrop;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.FloatArrayEvaluator;
import android.animation.ValueAnimator;
import android.annotation.TargetApi;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.AdaptiveIconDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.os.Handler;
import android.os.Looper;
import android.support.animation.FloatPropertyCompat;
import android.support.animation.SpringAnimation;
import android.support.animation.SpringForce;
import android.support.v4.view.ViewCompat;
import android.view.View;
import android.view.animation.DecelerateInterpolator;
import com.android.launcher3.Launcher;
import com.android.launcher3.LauncherModel;
import com.android.launcher3.aa;
import com.android.launcher3.ac;
import com.android.launcher3.ad;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.compat.q;
import com.android.launcher3.dragndrop.DragLayer;
import com.android.launcher3.graphics.IconNormalizer;
import com.android.launcher3.graphics.LauncherIcons;
import com.android.launcher3.n;
import java.util.Arrays;
import java.util.List;

/* loaded from: classes.dex */
public class DragView extends View {
    public static final int VQ = 120;
    public static final int VR = 150;
    private boolean VT;
    private Bitmap VU;
    private final int VV;
    private final int VW;
    private final int VX;
    private final float VY;
    private Point VZ;
    private Rect Wa;
    private boolean Wb;
    float Wc;
    private boolean Wd;
    ValueAnimator We;
    private float Wf;
    float[] Wg;
    private ValueAnimator Wh;
    private int Wi;
    private int Wj;
    private Drawable Wk;
    private Drawable Wl;
    private b Wm;
    private b Wn;
    private Path Wo;
    private Drawable Wp;
    private ColorMatrixColorFilter Wq;
    private Bitmap mBitmap;
    private int mLastTouchX;
    private int mLastTouchY;
    Paint mPaint;
    private final int[] mTempLoc;
    private final Launcher pD;
    private final DragLayer pI;
    final com.android.launcher3.dragndrop.b zS;
    private static final ColorMatrix VO = new ColorMatrix();
    private static final ColorMatrix VP = new ColorMatrix();
    static float VS = 1.0f;

    public DragView(Launcher launcher, Bitmap bitmap, int i, int i2, final float f, float f2) {
        super(launcher);
        this.VT = true;
        this.mTempLoc = new int[2];
        this.VZ = null;
        this.Wa = null;
        this.Wb = false;
        this.Wc = 0.0f;
        this.Wd = false;
        this.Wf = 1.0f;
        this.pD = launcher;
        this.pI = launcher.jq();
        this.zS = launcher.jC();
        final float width = (bitmap.getWidth() + f2) / bitmap.getWidth();
        setScaleX(f);
        setScaleY(f);
        this.We = ac.ofFloat(0.0f, 1.0f);
        this.We.setDuration(150L);
        this.We.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.dragndrop.DragView.1
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
                DragView.this.setScaleX(f + ((width - f) * floatValue));
                DragView.this.setScaleY(f + ((width - f) * floatValue));
                if (DragView.VS != 1.0f) {
                    DragView.this.setAlpha((DragView.VS * floatValue) + (1.0f - floatValue));
                }
                if (DragView.this.getParent() == null) {
                    valueAnimator.cancel();
                }
            }
        });
        this.We.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.dragndrop.DragView.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (DragView.this.Wd) {
                    return;
                }
                DragView.this.zS.pq();
            }
        });
        this.mBitmap = Bitmap.createBitmap(bitmap, 0, 0, bitmap.getWidth(), bitmap.getHeight());
        setDragRegion(new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()));
        this.VW = i;
        this.VX = i2;
        this.VY = f;
        int makeMeasureSpec = View.MeasureSpec.makeMeasureSpec(0, 0);
        measure(makeMeasureSpec, makeMeasureSpec);
        this.mPaint = new Paint(2);
        this.VV = getResources().getDimensionPixelSize(ba.g.blur_size_medium_outline);
        if (bf.Jv) {
            setElevation(getResources().getDimension(ba.g.drag_elevation));
        } else {
            ViewCompat.setElevation(this, getResources().getDimension(ba.g.drag_elevation));
        }
    }

    @TargetApi(26)
    public void setItemInfo(final aa aaVar) {
        if (bf.Jq) {
            if (aaVar.ze == 0 || aaVar.ze == 6 || aaVar.ze == 2) {
                new Handler(LauncherModel.lf()).postAtFrontOfQueue(new Runnable() { // from class: com.android.launcher3.dragndrop.DragView.3
                    @Override // java.lang.Runnable
                    public void run() {
                        ad T = ad.T(DragView.this.pD);
                        Object[] objArr = new Object[1];
                        final Drawable a2 = DragView.this.a(aaVar, T, objArr);
                        if (a2 instanceof AdaptiveIconDrawable) {
                            int width = DragView.this.mBitmap.getWidth();
                            int height = DragView.this.mBitmap.getHeight();
                            int dimension = ((int) DragView.this.pD.getResources().getDimension(ba.g.blur_size_medium_outline)) / 2;
                            Rect rect = new Rect(0, 0, width, height);
                            rect.inset(dimension, dimension);
                            Rect rect2 = new Rect(rect);
                            DragView.this.Wp = DragView.this.a(aaVar, T, objArr[0]);
                            DragView.this.Wp.setBounds(rect2);
                            bf.a(rect, IconNormalizer.getInstance(DragView.this.pD).getScale(a2, null, null, null));
                            AdaptiveIconDrawable adaptiveIconDrawable = (AdaptiveIconDrawable) a2;
                            Rect rect3 = new Rect(rect);
                            bf.a(rect3, 0.98f);
                            adaptiveIconDrawable.setBounds(rect3);
                            final Path iconMask = adaptiveIconDrawable.getIconMask();
                            DragView.this.Wm = new b(DragView.this, width * AdaptiveIconDrawable.getExtraInsetFraction());
                            DragView.this.Wn = new b(DragView.this, height * AdaptiveIconDrawable.getExtraInsetFraction());
                            rect.inset((int) ((-rect.width()) * AdaptiveIconDrawable.getExtraInsetFraction()), (int) ((-rect.height()) * AdaptiveIconDrawable.getExtraInsetFraction()));
                            DragView.this.Wk = adaptiveIconDrawable.getBackground();
                            if (DragView.this.Wk == null) {
                                DragView.this.Wk = new ColorDrawable(0);
                            }
                            DragView.this.Wk.setBounds(rect);
                            DragView.this.Wl = adaptiveIconDrawable.getForeground();
                            if (DragView.this.Wl == null) {
                                DragView.this.Wl = new ColorDrawable(0);
                            }
                            DragView.this.Wl.setBounds(rect);
                            new Handler(Looper.getMainLooper()).post(new Runnable() { // from class: com.android.launcher3.dragndrop.DragView.3.1
                                @Override // java.lang.Runnable
                                public void run() {
                                    DragView.this.Wo = iconMask;
                                    DragView.this.VT = !(a2 instanceof f);
                                    if (aaVar.gK()) {
                                        n nVar = new n(null);
                                        nVar.setIsDisabled(true);
                                        DragView.this.Wq = (ColorMatrixColorFilter) nVar.getColorFilter();
                                    }
                                    DragView.this.py();
                                }
                            });
                        }
                    }
                });
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    @TargetApi(26)
    public void py() {
        if (this.Wg == null) {
            this.mPaint.setColorFilter(null);
            if (this.Wo != null) {
                this.Wk.setColorFilter(this.Wq);
                this.Wk.setColorFilter(this.Wq);
                this.Wp.setColorFilter(this.Wq);
            }
        } else {
            ColorMatrixColorFilter colorMatrixColorFilter = new ColorMatrixColorFilter(this.Wg);
            this.mPaint.setColorFilter(colorMatrixColorFilter);
            if (this.Wo != null) {
                if (this.Wq != null) {
                    this.Wq.getColorMatrix(VO);
                    VP.set(this.Wg);
                    VO.postConcat(VP);
                    colorMatrixColorFilter = new ColorMatrixColorFilter(VO);
                }
                this.Wk.setColorFilter(colorMatrixColorFilter);
                this.Wl.setColorFilter(colorMatrixColorFilter);
                this.Wp.setColorFilter(colorMatrixColorFilter);
            }
        }
        invalidate();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Drawable a(aa aaVar, ad adVar, Object[] objArr) {
        if (aaVar.ze == 0) {
            com.android.launcher3.compat.f b2 = com.android.launcher3.compat.i.an(this.pD).b(aaVar.getIntent(), aaVar.yl);
            objArr[0] = b2;
            if (b2 != null) {
                return adVar.kw().a(b2, false);
            }
            return null;
        }
        if (aaVar.ze != 6) {
            return aaVar.ze == 2 ? null : null;
        }
        if (aaVar instanceof com.android.launcher3.widget.a) {
            q qVar = ((com.android.launcher3.widget.a) aaVar).afh;
            objArr[0] = qVar;
            return qVar.c(adVar.kw());
        }
        com.android.launcher3.shortcuts.f t = com.android.launcher3.shortcuts.f.t(aaVar);
        com.android.launcher3.shortcuts.a aM = com.android.launcher3.shortcuts.a.aM(this.pD);
        List<com.android.launcher3.shortcuts.e> b3 = aM.b(t.componentName.getPackageName(), Arrays.asList(t.getId()), t.yl);
        if (b3.isEmpty()) {
            return null;
        }
        objArr[0] = b3.get(0);
        return aM.a(b3.get(0), adVar.kA().yR);
    }

    /* JADX INFO: Access modifiers changed from: private */
    @TargetApi(26)
    public Drawable a(aa aaVar, ad adVar, Object obj) {
        int i = adVar.kA().yQ;
        if (aaVar.ze != 6) {
            if (aaVar.ze == 2) {
                return ((f) obj).pD();
            }
            return this.pD.getPackageManager().getUserBadgedIcon(new a(i), aaVar.yl);
        }
        if (aaVar.id == -1 || !(obj instanceof com.android.launcher3.shortcuts.e)) {
            return new a(i);
        }
        Bitmap shortcutInfoBadge = LauncherIcons.getShortcutInfoBadge((com.android.launcher3.shortcuts.e) obj, adVar.kw());
        float f = i;
        float dimension = (f - this.pD.getResources().getDimension(ba.g.profile_badge_size)) / f;
        return new InsetDrawable(new n(shortcutInfoBadge), dimension, dimension, 0.0f, 0.0f);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(this.mBitmap.getWidth(), this.mBitmap.getHeight());
    }

    public void setIntrinsicIconScaleFactor(float f) {
        this.Wf = f;
    }

    public float getIntrinsicIconScaleFactor() {
        return this.Wf;
    }

    public int getDragRegionLeft() {
        return this.Wa.left;
    }

    public int getDragRegionTop() {
        return this.Wa.top;
    }

    public int getDragRegionWidth() {
        return this.Wa.width();
    }

    public int getDragRegionHeight() {
        return this.Wa.height();
    }

    public void setDragVisualizeOffset(Point point) {
        this.VZ = point;
    }

    public Point getDragVisualizeOffset() {
        return this.VZ;
    }

    public void setDragRegion(Rect rect) {
        this.Wa = rect;
    }

    public Rect getDragRegion() {
        return this.Wa;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        this.Wb = true;
        if (this.VT) {
            boolean z = this.Wc > 0.0f && this.VU != null;
            if (z) {
                this.mPaint.setAlpha(z ? (int) ((1.0f - this.Wc) * 255.0f) : 255);
            }
            canvas.drawBitmap(this.mBitmap, 0.0f, 0.0f, this.mPaint);
            if (z) {
                this.mPaint.setAlpha((int) (this.Wc * 255.0f));
                if (bf.Jv) {
                    int save = canvas.save();
                    canvas.scale((this.mBitmap.getWidth() * 1.0f) / this.VU.getWidth(), (this.mBitmap.getHeight() * 1.0f) / this.VU.getHeight());
                    canvas.drawBitmap(this.VU, 0.0f, 0.0f, this.mPaint);
                    canvas.restoreToCount(save);
                } else {
                    canvas.save();
                    canvas.scale((this.mBitmap.getWidth() * 1.0f) / this.VU.getWidth(), (this.mBitmap.getHeight() * 1.0f) / this.VU.getHeight());
                    canvas.drawBitmap(this.VU, 0.0f, 0.0f, this.mPaint);
                    canvas.restore();
                }
            }
        }
        if (this.Wo != null) {
            int save2 = canvas.save();
            canvas.clipPath(this.Wo);
            this.Wk.draw(canvas);
            canvas.translate(this.Wm.mValue, this.Wn.mValue);
            this.Wl.draw(canvas);
            canvas.restoreToCount(save2);
            this.Wp.draw(canvas);
        }
    }

    public void setCrossFadeBitmap(Bitmap bitmap) {
        this.VU = bitmap;
    }

    public void ba(int i) {
        ValueAnimator ofFloat = ac.ofFloat(0.0f, 1.0f);
        ofFloat.setDuration(i);
        ofFloat.setInterpolator(new DecelerateInterpolator(1.5f));
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.dragndrop.DragView.4
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                DragView.this.Wc = valueAnimator.getAnimatedFraction();
                DragView.this.invalidate();
            }
        });
        ofFloat.start();
    }

    public void setColor(int i) {
        if (this.mPaint == null) {
            this.mPaint = new Paint(2);
        }
        if (i != 0) {
            ColorMatrix colorMatrix = new ColorMatrix();
            colorMatrix.setSaturation(0.0f);
            ColorMatrix colorMatrix2 = new ColorMatrix();
            com.android.launcher3.util.ac.a(i, colorMatrix2);
            colorMatrix.postConcat(colorMatrix2);
            if (bf.Jv) {
                b(colorMatrix.getArray());
                return;
            } else {
                this.mPaint.setColorFilter(new ColorMatrixColorFilter(colorMatrix));
                invalidate();
                return;
            }
        }
        if (!bf.Jv || this.Wg == null) {
            py();
        } else {
            b(new ColorMatrix().getArray());
        }
    }

    @TargetApi(21)
    private void b(float[] fArr) {
        float[] array = this.Wg == null ? new ColorMatrix().getArray() : this.Wg;
        this.Wg = Arrays.copyOf(array, array.length);
        if (this.Wh != null) {
            this.Wh.cancel();
        }
        this.Wh = ValueAnimator.ofObject(new FloatArrayEvaluator(this.Wg), array, fArr);
        this.Wh.setDuration(120L);
        this.Wh.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.dragndrop.DragView.5
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                DragView.this.py();
            }
        });
        this.Wh.start();
    }

    public boolean pz() {
        return this.Wb;
    }

    @Override // android.view.View
    public void setAlpha(float f) {
        super.setAlpha(f);
        this.mPaint.setAlpha((int) (f * 255.0f));
        invalidate();
    }

    public void show(int i, int i2) {
        this.pI.addView(this);
        DragLayer.LayoutParams layoutParams = new DragLayer.LayoutParams(0, 0);
        layoutParams.width = this.mBitmap.getWidth();
        layoutParams.height = this.mBitmap.getHeight();
        layoutParams.VK = true;
        setLayoutParams(layoutParams);
        F(i, i2);
        post(new Runnable() { // from class: com.android.launcher3.dragndrop.DragView.6
            @Override // java.lang.Runnable
            public void run() {
                DragView.this.We.start();
            }
        });
    }

    public void bh() {
        this.Wd = true;
        if (this.We == null || !this.We.isRunning()) {
            return;
        }
        this.We.cancel();
    }

    public void F(int i, int i2) {
        if (i > 0 && i2 > 0 && this.mLastTouchX > 0 && this.mLastTouchY > 0 && this.Wo != null) {
            this.Wm.R(this.mLastTouchX - i);
            this.Wn.R(this.mLastTouchY - i2);
        }
        this.mLastTouchX = i;
        this.mLastTouchY = i2;
        pA();
    }

    public void a(int i, int i2, Runnable runnable, int i3) {
        this.mTempLoc[0] = i - this.VW;
        this.mTempLoc[1] = i2 - this.VX;
        this.pI.a(this, this.mTempLoc, 1.0f, this.VY, this.VY, 0, runnable, i3);
    }

    public void G(final int i, final int i2) {
        if (this.We.isStarted()) {
            return;
        }
        this.Wi = i;
        this.Wj = i2;
        pA();
        this.We.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.android.launcher3.dragndrop.DragView.7
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                float animatedFraction = 1.0f - valueAnimator.getAnimatedFraction();
                DragView.this.Wi = (int) (i * animatedFraction);
                DragView.this.Wj = (int) (animatedFraction * i2);
                DragView.this.pA();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void pA() {
        setTranslationX((this.mLastTouchX - this.VW) + this.Wi);
        setTranslationY((this.mLastTouchY - this.VX) + this.Wj);
    }

    public void remove() {
        if (getParent() != null) {
            this.pI.removeView(this);
        }
    }

    public int getBlurSizeOutline() {
        return this.VV;
    }

    public float getInitialScale() {
        return this.VY;
    }

    private static class b {
        private static final FloatPropertyCompat<b> WA = new FloatPropertyCompat<b>("value") { // from class: com.android.launcher3.dragndrop.DragView.b.1
            @Override // android.support.animation.FloatPropertyCompat
            /* renamed from: c, reason: merged with bridge method [inline-methods] */
            public float getValue(b bVar) {
                return bVar.mValue;
            }

            @Override // android.support.animation.FloatPropertyCompat
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public void setValue(b bVar, float f) {
                bVar.mValue = f;
                bVar.mView.invalidate();
            }
        };
        private static final int WB = 4000;
        private static final float WC = 1.0f;
        private static final int WD = 8;
        private final SpringAnimation QI;
        private final float WE;
        private float mValue;
        private final View mView;

        public b(View view, float f) {
            this.mView = view;
            this.QI = new SpringAnimation(this, WA, 0.0f).setMinValue(-f).setMaxValue(f).setSpring(new SpringForce(0.0f).setDampingRatio(1.0f).setStiffness(4000.0f));
            this.WE = view.getResources().getDisplayMetrics().density * 8.0f;
        }

        public void R(float f) {
            this.QI.animateToFinalPosition(bf.b(f, -this.WE, this.WE));
        }
    }

    private static class a extends ColorDrawable {
        private final int mSize;

        public a(int i) {
            super(0);
            this.mSize = i;
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicHeight() {
            return this.mSize;
        }

        @Override // android.graphics.drawable.Drawable
        public int getIntrinsicWidth() {
            return this.mSize;
        }
    }

    public static void setColorScale(int i, ColorMatrix colorMatrix) {
        colorMatrix.setScale(Color.red(i) / 255.0f, Color.green(i) / 255.0f, Color.blue(i) / 255.0f, Color.alpha(i) / 255.0f);
    }
}
