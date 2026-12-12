/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gy
 * 原始类名 : FocusIndicatorHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.RectEvaluator;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.Property;
import android.view.View;
import com.android.launcher3.ba;

/* compiled from: FocusIndicatorHelper.java */
/* loaded from: classes3.dex */
public abstract class FocusIndicatorHelper implements ValueAnimator.AnimatorUpdateListener, View.OnFocusChangeListener {
    private static final float abM = 0.2f;
    private static final long abN = 150;
    private static final RectEvaluator abP;
    private static final Rect abQ;
    private static final Rect abR;
    private final View abS;
    private final int abT;
    private View abW;
    private View abX;
    private float abY;
    private ObjectAnimator abZ;
    private float mAlpha;
    private View mTargetView;
    public static final Property<gy, Float> ALPHA = new Property<gy, Float>(Float.TYPE, "alpha") { // from class: def.gy.1
        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(gy gyVar, Float f) {
            gyVar.setAlpha(f.floatValue());
        }

        @Override // android.util.Property
        /* renamed from: c, reason: merged with bridge method [inline-methods] */
        public Float get(gy gyVar) {
            return Float.valueOf(gyVar.mAlpha);
        }
    };
    public static final Property<gy, Float> abO = new Property<gy, Float>(Float.TYPE, "shift") { // from class: def.gy.2
        @Override // android.util.Property
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public void set(gy gyVar, Float f) {
            gyVar.abY = f.floatValue();
        }

        @Override // android.util.Property
        /* renamed from: c, reason: merged with bridge method [inline-methods] */
        public Float get(gy gyVar) {
            return Float.valueOf(gyVar.abY);
        }
    };
    private final Rect abU = new Rect();
    private boolean abV = false;
    private final Paint mPaint = new Paint(1);

    public abstract void c(View view, Rect rect);

    static {
        abP = !com.android.launcher3.bf.Jv ? new RectEvaluator() : new RectEvaluator(new Rect());
        abQ = new Rect();
        abR = new Rect();
    }

    public gy(View view) {
        this.abS = view;
        int color = view.getResources().getColor(ba.f.focused_background);
        this.abT = Color.alpha(color);
        this.mPaint.setColor(color | (-16777216));
        setAlpha(0.0f);
        this.abY = 0.0f;
    }

    protected void setAlpha(float f) {
        this.mAlpha = f;
        this.mPaint.setAlpha((int) (this.mAlpha * this.abT));
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public void onAnimationUpdate(ValueAnimator valueAnimator) {
        qV();
    }

    protected void qV() {
        if (this.abV) {
            this.abS.invalidate(this.abU);
            this.abV = false;
        }
        Rect qW = qW();
        if (qW != null) {
            this.abS.invalidate(qW);
        }
    }

    public void draw(Canvas canvas) {
        Rect qW;
        if (this.mAlpha <= 0.0f || (qW = qW()) == null) {
            return;
        }
        this.abU.set(qW);
        canvas.drawRect(this.abU, this.mPaint);
        this.abV = true;
    }

    private Rect qW() {
        if (this.abX == null || !this.abX.isAttachedToWindow()) {
            return null;
        }
        c(this.abX, abQ);
        if (this.abY > 0.0f && this.mTargetView != null) {
            c(this.mTargetView, abR);
            return abP.evaluate(this.abY, abQ, abR);
        }
        return abQ;
    }

    @Override // android.view.View.OnFocusChangeListener
    public void onFocusChange(View view, boolean z) {
        if (z) {
            qX();
            if (this.mAlpha > 0.2f) {
                this.mTargetView = view;
                this.abZ = ObjectAnimator.ofPropertyValuesHolder(this, PropertyValuesHolder.ofFloat(ALPHA, 1.0f), PropertyValuesHolder.ofFloat(abO, 1.0f));
                this.abZ.addListener(new R(view, true));
            } else {
                N(view);
                this.abZ = ObjectAnimator.ofPropertyValuesHolder(this, PropertyValuesHolder.ofFloat(ALPHA, 1.0f));
            }
            this.abW = view;
        } else if (this.abW == view) {
            this.abW = null;
            qX();
            this.abZ = ObjectAnimator.ofPropertyValuesHolder(this, PropertyValuesHolder.ofFloat(ALPHA, 0.0f));
            this.abZ.addListener(new R(null, false));
        }
        qV();
        if (!z) {
            view = null;
        }
        this.abW = view;
        if (this.abZ != null) {
            this.abZ.addUpdateListener(this);
            this.abZ.setDuration(150L).start();
        }
    }

    protected void qX() {
        if (this.abZ != null) {
            this.abZ.cancel();
            this.abZ = null;
        }
    }

    protected void N(View view) {
        this.abX = view;
        this.abY = 0.0f;
        this.mTargetView = null;
    }

    /* compiled from: FocusIndicatorHelper.java */
    private class R extends AnimatorListenerAdapter {
        private final View aca;
        private final boolean acb;
        private boolean mCalled = false;

        public a(View view, boolean z) {
            this.aca = view;
            this.acb = z;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationCancel(Animator animator) {
            if (this.acb) {
                return;
            }
            this.mCalled = true;
        }

        @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
        public void onAnimationEnd(Animator animator) {
            if (this.mCalled) {
                return;
            }
            gy.this.N(this.aca);
            this.mCalled = true;
        }
    }
}
