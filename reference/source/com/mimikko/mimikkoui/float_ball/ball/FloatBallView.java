package com.mimikko.mimikkoui.float_ball.ball;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Point;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.ContextCompat;
import android.support.v4.graphics.drawable.DrawableCompat;
import android.support.v4.view.animation.FastOutSlowInInterpolator;
import android.util.AttributeSet;
import android.util.Property;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.view.animation.Interpolator;
import android.widget.FrameLayout;
import com.mimikko.mimikkoui.float_ball.d;
import com.mimikko.mimikkoui.float_ball.e;
import com.mimikko.mimikkoui.float_ball.f;
import com.mimikko.mimikkoui.float_ball.g;
import def.axx;
import def.bgl;
import def.bgp;
import def.bgr;
import def.bha;
import def.bhk;
import def.bhm;
import def.bhp;

/* loaded from: classes2.dex */
public class FloatBallView extends FrameLayout implements View.OnClickListener, View.OnLongClickListener {
    private static final String TAG = "FloatBallView";
    public static final float cfT = 0.4f;
    public static final float cfU = 1.0f;
    public static final float cfV = 0.6f;
    public static final long cfW = 2000;
    public static final int cfX = 1;
    public static final int cfY = 2;
    public static final int cfZ = 3;
    public static final int cga = 13;
    public static final int lK = 0;
    private float akt;
    private WindowManager.LayoutParams bVP;
    private boolean bVS;
    private int bVT;
    private WindowManager bVu;
    private int btl;
    private int cfA;
    private int cgb;
    private float cgc;
    private float cgd;
    private float cge;
    private float cgf;
    private float cgg;
    private float cgh;
    private int cgi;
    private boolean cgj;
    private Point cgk;
    private ValueAnimator cgl;
    private Interpolator cgm;
    private FrameLayout cgn;
    private FrameLayout cgo;
    private int cgp;
    private boolean cgq;
    private axx cgr;
    e cgs;
    private Property<View, Float> cgt;
    private final Runnable cgu;
    private int mState;

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void afE() {
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(this, (Property<FloatBallView, Float>) this.cgt, getBallAlpha(), 0.6f);
        ofFloat.setDuration(200L);
        ofFloat.start();
    }

    public FloatBallView(@NonNull Context context) {
        super(context);
        this.mState = 0;
        this.cfA = 0;
        this.cgk = new Point();
        this.cgt = new Property<View, Float>(Float.class, "ballAlpha") { // from class: com.mimikko.mimikkoui.float_ball.ball.FloatBallView.1
            @Override // android.util.Property
            public void set(View view, Float f) {
                FloatBallView.this.setBallAlpha(f.floatValue());
            }

            @Override // android.util.Property
            public Float get(View view) {
                return Float.valueOf(FloatBallView.this.getBallAlpha());
            }
        };
        this.cgu = new Runnable() { // from class: com.mimikko.mimikkoui.float_ball.ball.-$$Lambda$FloatBallView$02Fk05mSk2YwKLSDvB7Q0VlpMDk
            @Override // java.lang.Runnable
            public final void run() {
                FloatBallView.this.afE();
            }
        };
        init(context);
    }

    public FloatBallView(@NonNull Context context, @Nullable AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mState = 0;
        this.cfA = 0;
        this.cgk = new Point();
        this.cgt = new Property<View, Float>(Float.class, "ballAlpha") { // from class: com.mimikko.mimikkoui.float_ball.ball.FloatBallView.1
            @Override // android.util.Property
            public void set(View view, Float f) {
                FloatBallView.this.setBallAlpha(f.floatValue());
            }

            @Override // android.util.Property
            public Float get(View view) {
                return Float.valueOf(FloatBallView.this.getBallAlpha());
            }
        };
        this.cgu = new Runnable() { // from class: com.mimikko.mimikkoui.float_ball.ball.-$$Lambda$FloatBallView$02Fk05mSk2YwKLSDvB7Q0VlpMDk
            @Override // java.lang.Runnable
            public final void run() {
                FloatBallView.this.afE();
            }
        };
        init(context);
    }

    public FloatBallView(@NonNull Context context, @Nullable AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mState = 0;
        this.cfA = 0;
        this.cgk = new Point();
        this.cgt = new Property<View, Float>(Float.class, "ballAlpha") { // from class: com.mimikko.mimikkoui.float_ball.ball.FloatBallView.1
            @Override // android.util.Property
            public void set(View view, Float f) {
                FloatBallView.this.setBallAlpha(f.floatValue());
            }

            @Override // android.util.Property
            public Float get(View view) {
                return Float.valueOf(FloatBallView.this.getBallAlpha());
            }
        };
        this.cgu = new Runnable() { // from class: com.mimikko.mimikkoui.float_ball.ball.-$$Lambda$FloatBallView$02Fk05mSk2YwKLSDvB7Q0VlpMDk
            @Override // java.lang.Runnable
            public final void run() {
                FloatBallView.this.afE();
            }
        };
        init(context);
    }

    private void init(Context context) {
        Resources resources = getResources();
        this.akt = ViewConfiguration.get(getContext()).getScaledTouchSlop() / 2;
        this.bVT = bhm.fn(context);
        this.cgb = bhm.gs(context);
        this.bVu = d.agP().dA(context);
        Point gj = bhk.gj(context);
        this.cgk.set(gj.x, gj.y);
        this.bVS = bgp.fW(context);
        this.cgi = resources.getDimensionPixelOffset(f.g.float_ball_offset_x);
        this.cgp = resources.getDimensionPixelOffset(f.g.float_ball_size);
        this.cgn = eb(context);
        this.cgn.setBackground(w(ContextCompat.getDrawable(getContext(), f.h.bg_float_ball)));
        this.cgo = eb(context);
        this.cgo.setBackground(DrawableCompat.wrap(ContextCompat.getDrawable(context, f.h.bg_float_ball_shadow)));
        int dimensionPixelSize = resources.getDimensionPixelSize(f.g.float_ball_padding_in);
        this.cgn.setPadding(dimensionPixelSize, dimensionPixelSize, dimensionPixelSize, dimensionPixelSize);
        addView(this.cgo);
        addView(this.cgn);
        this.cgr = new axx(this, this);
    }

    public View getShadowView() {
        return this.cgo;
    }

    public View getBallView() {
        return this.cgn;
    }

    public int getBallSize() {
        return this.cgp;
    }

    private FrameLayout eb(Context context) {
        FrameLayout frameLayout = new FrameLayout(context);
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(this.cgp, this.cgp);
        layoutParams.gravity = 48;
        frameLayout.setLayoutParams(layoutParams);
        return frameLayout;
    }

    private Drawable w(Drawable drawable) {
        LayerDrawable layerDrawable = (LayerDrawable) drawable;
        int numberOfLayers = layerDrawable.getNumberOfLayers();
        for (int i = 0; i < numberOfLayers; i++) {
            layerDrawable.setDrawableByLayerId(layerDrawable.getId(i), DrawableCompat.wrap(layerDrawable.getDrawable(i)));
        }
        return layerDrawable;
    }

    public void setLayoutParams(@NonNull WindowManager.LayoutParams layoutParams) {
        this.bVP = layoutParams;
        agX();
    }

    public WindowManager.LayoutParams getWindowParams() {
        return this.bVP;
    }

    public void setTintColor(int i) {
        if (this.btl == i) {
            return;
        }
        bgl.d(TAG, "setTintColor tintColor=#" + Integer.toHexString(i));
        this.btl = i;
        if (this.cgs != null) {
            this.cgs.kO(i);
        }
        LayerDrawable layerDrawable = (LayerDrawable) this.cgn.getBackground();
        DrawableCompat.setTint(layerDrawable.findDrawableByLayerId(f.i.bg), i);
        Drawable findDrawableByLayerId = layerDrawable.findDrawableByLayerId(f.i.circle);
        int nV = bgr.nV(i);
        bgl.d(TAG, "setTintColor subColor=#" + Integer.toHexString(nV));
        DrawableCompat.setTint(findDrawableByLayerId, nV);
        DrawableCompat.setTint(this.cgo.getBackground(), this.btl);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0083  */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (this.mState == 3 || this.mState == 2) {
            return false;
        }
        switch (motionEvent.getAction()) {
            case 0:
                this.cgg = motionEvent.getX();
                this.cgh = motionEvent.getY();
                this.cge = motionEvent.getRawX();
                this.cgf = motionEvent.getRawY();
                this.cgc = this.cge;
                this.cgd = this.cgf;
                this.cgr.hO();
                setState(1);
                setPressed(true);
                break;
            case 1:
                this.cgc = motionEvent.getRawX();
                this.cgd = motionEvent.getRawY();
                if (!this.cgj && !this.cgr.hP()) {
                    onClick(this);
                }
                if (this.cgj) {
                    agW();
                }
                this.cgg = 0.0f;
                this.cgh = 0.0f;
                this.cge = 0.0f;
                this.cgf = 0.0f;
                this.cgc = 0.0f;
                this.cgd = 0.0f;
                this.cgj = false;
                this.cgr.cancelLongPress();
                setPressed(false);
                break;
            case 2:
                this.cgc = motionEvent.getRawX();
                this.cgd = motionEvent.getRawY();
                if (!this.cgj && !this.cgr.hP()) {
                    float f = this.cgc - this.cge;
                    float f2 = this.cgd - this.cgf;
                    if (Math.abs(f) > this.akt || Math.abs(f2) > this.akt) {
                        this.cgj = true;
                    }
                }
                if (this.cgj && !this.cgr.hP()) {
                    this.cgr.cancelLongPress();
                    agV();
                    break;
                }
                break;
            case 3:
                if (this.cgj) {
                }
                this.cgg = 0.0f;
                this.cgh = 0.0f;
                this.cge = 0.0f;
                this.cgf = 0.0f;
                this.cgc = 0.0f;
                this.cgd = 0.0f;
                this.cgj = false;
                this.cgr.cancelLongPress();
                setPressed(false);
                break;
        }
        return this.cgj;
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        bgl.d(TAG, "onClick");
        setState(0);
        if (this.cgs != null) {
            this.cgs.onClick();
        }
    }

    @Override // android.view.View.OnLongClickListener
    public boolean onLongClick(View view) {
        bgl.d(TAG, "onLongClick");
        setState(0);
        d.agP().dT(getContext());
        return true;
    }

    @Override // android.view.View
    public void setPressed(boolean z) {
        super.setPressed(z);
        bgl.d(TAG, "setPressed pressed=" + z);
        setBallAlpha(z ? 0.4f : 1.0f);
    }

    @Override // android.view.View
    public void cancelLongPress() {
        super.cancelLongPress();
        this.cgr.cancelLongPress();
    }

    @Override // android.view.View
    public boolean getFitsSystemWindows() {
        bgl.d(TAG, "getFitsSystemWindows ");
        return super.getFitsSystemWindows();
    }

    @Override // android.view.View
    protected void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        bgl.d(TAG, "onConfigurationChanged newConfig.orientation=" + configuration.orientation);
        boolean a = bgp.a(configuration);
        if (this.bVS != a) {
            this.bVS = a;
            this.cgb = this.bVS ? bhm.gs(getContext()) : 0;
            int locationGravity = getLocationGravity();
            Point gk = bhk.gk(getContext());
            this.cgk.x = this.bVS ? gk.x : gk.y;
            this.cgk.y = this.bVS ? gk.y : gk.x;
            bgl.d(TAG, "onConfigurationChanged newConfig mScreenSize=" + this.cgk);
            kS(locationGravity);
        }
    }

    public int getLocationGravity() {
        return bm(this.bVP.x, this.bVP.y);
    }

    public int bm(int i, int i2) {
        return (i > this.cgk.x / 2 ? 4 : 2) | (i2 > this.cgk.y / 2 ? 64 : 8);
    }

    private int kQ(int i) {
        return bha.c(i, this.cgi, (this.cgk.x - getWidth()) - this.cgi);
    }

    private int kR(int i) {
        return bha.c(i, 0, ((this.cgk.y - getHeight()) - this.bVT) - this.cgb);
    }

    private void agV() {
        if (this.bVP == null) {
            return;
        }
        int kQ = kQ((int) (this.cgc - this.cgg));
        int kR = kR(((int) (this.cgd - this.cgh)) - this.bVT);
        bgl.d(TAG, "updateViewPosition x=" + kQ + ", y=" + kR);
        bn(kQ, kR);
    }

    private void agW() {
        kS(getLocationGravity());
    }

    public void bn(int i, int i2) {
        this.bVP.x = i;
        this.bVP.y = i2;
        this.bVu.updateViewLayout(this, this.bVP);
    }

    private void kS(int i) {
        final int i2 = this.bVP.x;
        final int i3 = this.bVP.y;
        final int width = a.kW(i) ? this.cgi : (this.cgk.x - getWidth()) - this.cgi;
        final int kR = kR(this.bVP.y);
        this.cgl = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.cgl.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.float_ball.ball.-$$Lambda$FloatBallView$MVhO1VUadpwGFs7qFJX8iVVMp-4
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                FloatBallView.this.a(i2, width, i3, kR, valueAnimator);
            }
        });
        this.cgl.setDuration(250L);
        this.cgl.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.float_ball.ball.FloatBallView.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                g.a(FloatBallView.this.getContext(), FloatBallView.this.bVP.x, FloatBallView.this.bVP.y);
                FloatBallView.this.setState(0);
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                FloatBallView.this.setState(3);
            }
        });
        if (this.cgm == null) {
            this.cgm = new FastOutSlowInInterpolator();
        }
        this.cgl.setInterpolator(this.cgm);
        this.cgl.start();
        kT(i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i, int i2, int i3, int i4, ValueAnimator valueAnimator) {
        float animatedFraction = valueAnimator.getAnimatedFraction();
        bn((int) (i + ((i2 - i) * animatedFraction)), (int) (i3 + ((i4 - i3) * animatedFraction)));
    }

    private void agX() {
        kT(getLocationGravity());
    }

    private void kT(int i) {
        if (this.cfA == i) {
            return;
        }
        if (a.kU(this.cfA) == a.kU(i)) {
            this.cfA = i;
            return;
        }
        this.cfA = i;
        int i2 = a.kW(i) ? 13 : -13;
        float f = a.kW(i) ? 0.0f : this.cgp;
        int i3 = this.cgp;
        this.cgo.setPivotX(f);
        this.cgo.setPivotY(i3);
        this.cgo.setRotation(i2);
        float dimensionPixelOffset = a.kW(i) ? 0 : getResources().getDimensionPixelOffset(f.g.float_ball_parent_size) - this.cgp;
        this.cgn.setTranslationX(dimensionPixelOffset);
        this.cgo.setTranslationX(dimensionPixelOffset);
    }

    public void setFloatBallProxy(@Nullable e eVar) {
        if (this.cgs != null) {
            this.cgs.agU();
        }
        this.cgs = eVar;
        if (this.cgs != null) {
            View i = this.cgs.i(this);
            this.cgn.removeAllViews();
            this.cgs.kO(this.btl);
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            layoutParams.gravity = 17;
            this.cgn.addView(i, layoutParams);
            this.cgs.agT();
        }
    }

    public e getFloatBallProxy() {
        return this.cgs;
    }

    public void setTempReorder(boolean z) {
        this.cgq = z;
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        bgl.d(TAG, "onAttachedToWindow...");
        if (this.cgq) {
            return;
        }
        agY();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        bgl.d(TAG, "onDetachedFromWindow...");
        if (this.cgq) {
            return;
        }
        setFloatBallProxy(null);
        agZ();
    }

    private void agY() {
        agZ();
        bhp.d(this.cgu, cfW);
    }

    private void agZ() {
        bhp.G(this.cgu);
    }

    public void setState(int i) {
        if (this.mState != i) {
            bgl.d(TAG, "setState oldState=" + this.mState + ", newSate=" + i);
            this.mState = i;
            switch (this.mState) {
                case 1:
                case 2:
                case 3:
                    agZ();
                    break;
                default:
                    agY();
                    break;
            }
        }
    }

    public int a(@NonNull Point point) {
        point.set(this.bVP.x, this.bVP.y);
        return getLocationGravity();
    }

    public void setBallAlpha(float f) {
        this.cgn.setAlpha(f);
        this.cgo.setAlpha(f);
    }

    public float getBallAlpha() {
        return this.cgn.getAlpha();
    }
}
