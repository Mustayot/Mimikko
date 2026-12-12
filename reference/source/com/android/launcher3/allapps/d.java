package com.android.launcher3.allapps;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ArgbEvaluator;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.graphics.Color;
import android.support.animation.SpringAnimation;
import android.support.v4.app.NotificationCompat;
import android.support.v4.view.animation.FastOutSlowInInterpolator;
import android.view.MotionEvent;
import android.view.animation.AccelerateInterpolator;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import com.android.launcher3.AbstractFloatingView;
import com.android.launcher3.Hotseat;
import com.android.launcher3.Launcher;
import com.android.launcher3.Workspace;
import com.android.launcher3.allapps.g;
import com.android.launcher3.ba;
import com.android.launcher3.bf;
import com.android.launcher3.graphics.GradientView;
import com.android.launcher3.touch.SwipeDetector;
import com.android.launcher3.util.ac;
import com.android.launcher3.util.ae;
import def.gr;

/* compiled from: AllAppsTransitionController.java */
/* loaded from: classes.dex */
public class d implements g.a, SwipeDetector.b, ae {
    private static final boolean DBG = false;
    private static final float PM = 10.0f;
    private static final float PN = 0.0875f;
    private static final float Px = 0.125f;
    private static final int Py = 16;
    private static final String TAG = "AllAppsTrans";
    private AnimatorSet Fg;
    private gr Of;
    private int PA;
    private int PB;
    private b PC;
    private float PD;
    private final SwipeDetector PE;
    private final boolean PH;
    private float PJ;
    private float PL;
    private long PO;
    private boolean PP;
    private boolean PQ;
    private Animator PS;
    private GradientView PT;
    private SpringAnimation PU;
    private AllAppsContainerView Pz;
    private final Launcher pD;
    private Workspace zQ;
    private Hotseat zX;
    private final Interpolator Ps = new AccelerateInterpolator(2.0f);
    private final Interpolator Pt = new AccelerateInterpolator(1.5f);
    private final Interpolator Pu = new DecelerateInterpolator(3.0f);
    private final Interpolator Pv = new FastOutSlowInInterpolator();
    private final SwipeDetector.c Pw = new SwipeDetector.c();
    private boolean PR = false;
    private float PK = 10.0f;
    private float mProgress = 1.0f;
    private final ArgbEvaluator PG = new ArgbEvaluator();

    public d(Launcher launcher) {
        this.pD = launcher;
        this.PE = new SwipeDetector(launcher, this, SwipeDetector.ako);
        this.PA = ac.aU(this.pD);
        this.PH = ac.i(this.pD, ba.d.isMainColorDark);
    }

    /* JADX WARN: Code restructure failed: missing block: B:19:0x005a, code lost:
    
        if (r4.pD.jL() != false) goto L21;
     */
    @Override // com.android.launcher3.util.ae
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean e(MotionEvent motionEvent) {
        boolean z;
        if (motionEvent.getAction() == 0) {
            this.PP = false;
            this.PQ = this.pD.jq().q(motionEvent);
            int i = 1;
            if (!this.pD.jL() && this.pD.jt().nm()) {
                this.PP = true;
            } else if (this.pD.jL() && !this.Pz.o(motionEvent)) {
                this.PP = true;
            } else if (AbstractFloatingView.b(this.pD) != null) {
                this.PP = true;
            } else {
                if (!this.PE.sx()) {
                    if (!nV()) {
                        if (!nU()) {
                            z = true;
                            i = 3;
                        }
                        z = false;
                        i = 2;
                    }
                    z = false;
                }
                this.PE.d(i, z);
            }
        }
        if (this.PP) {
            return false;
        }
        this.PE.onTouchEvent(motionEvent);
        if (this.PE.sy() && (nV() || nU())) {
            return false;
        }
        return this.PE.sw();
    }

    @Override // com.android.launcher3.util.ae
    public boolean d(MotionEvent motionEvent) {
        if (oc()) {
            this.Of.addMovement(motionEvent);
        }
        return this.PE.onTouchEvent(motionEvent);
    }

    private boolean nU() {
        return this.mProgress < PN;
    }

    private boolean nV() {
        return this.mProgress > 0.9125f;
    }

    @Override // com.android.launcher3.touch.SwipeDetector.b
    public void aD(boolean z) {
        this.PC.nM();
        bh();
        this.Fg = com.android.launcher3.ac.kt();
        this.PJ = this.Pz.getTranslationY();
        aF(z);
        if (oc()) {
            this.Of.skipToEnd();
        }
    }

    @Override // com.android.launcher3.touch.SwipeDetector.b
    public boolean j(float f, float f2) {
        if (this.Pz == null) {
            return false;
        }
        this.PL = f2;
        setProgress(Math.min(Math.max(0.0f, this.PJ + f), this.PK) / this.PK);
        return true;
    }

    @Override // com.android.launcher3.touch.SwipeDetector.b
    public void b(float f, boolean z) {
        if (this.Pz == null) {
            return;
        }
        int i = this.PQ ? 2 : 1;
        if (!z) {
            if (this.Pz.getTranslationY() > this.PK / 2.0f) {
                k(f, Math.abs(this.PK - this.Pz.getTranslationY()));
                this.pD.ac(true);
                return;
            } else {
                k(f, Math.abs(this.Pz.getTranslationY()));
                if (!this.pD.jL()) {
                    this.pD.gV().g(3, 1, i);
                }
                this.pD.f(true, false);
                return;
            }
        }
        if (f < 0.0f) {
            k(f, this.Pz.getTranslationY());
            if (!this.pD.jL()) {
                this.pD.gV().g(4, 1, i);
            }
            this.pD.f(true, false);
            if (oc()) {
                this.Of.a(this.PU, true);
                this.Of.h(0.0f, 1);
                return;
            }
            return;
        }
        k(f, Math.abs(this.PK - this.Pz.getTranslationY()));
        this.pD.ac(true);
    }

    public boolean nW() {
        return this.PE.sw();
    }

    public void aF(boolean z) {
        if (z) {
            this.PD = this.pD.jq().getInsets().top;
            this.zX.setVisibility(0);
            this.PB = this.zX.getBackgroundDrawableColor();
            this.zX.setBackgroundTransparent(true);
            if (this.pD.jL()) {
                return;
            }
            this.pD.jS();
            this.Pz.setVisibility(0);
        }
    }

    private void J(float f) {
        if (f <= this.PK / 4.0f) {
            this.pD.gX().e(1, !this.PH);
        } else {
            this.pD.gX().X(1, 0);
        }
    }

    private void K(float f) {
        if (this.PT == null) {
            this.PT = (GradientView) this.pD.findViewById(ba.j.gradient_bg);
            this.PT.setVisibility(0);
        }
        this.PT.setProgress(f);
    }

    public void setProgress(float f) {
        float f2 = this.mProgress * this.PK;
        this.mProgress = f;
        float f3 = this.PK * f;
        float b = bf.b(f, 0.0f, 1.0f);
        float f4 = 1.0f - b;
        float interpolation = this.Ps.getInterpolation(b);
        float interpolation2 = this.Pt.getInterpolation(b);
        ((Integer) this.PG.evaluate(this.Pu.getInterpolation(f4), Integer.valueOf(this.PB), Integer.valueOf(this.PA))).intValue();
        Color.alpha(((Integer) this.PG.evaluate(f4, Integer.valueOf(this.PB), Integer.valueOf(this.PA))).intValue());
        K(f4);
        this.Pz.getContentView().setAlpha(f4);
        this.Pz.setTranslationY(f3);
        if (!this.pD.gT().ih()) {
            this.zQ.setHotseatTranslationAndAlpha(Workspace.Direction.Y, (-this.PK) + f3, interpolation2);
        } else {
            this.zQ.setHotseatTranslationAndAlpha(Workspace.Direction.Y, ((-this.PK) + f3) * 0.125f, interpolation2);
        }
        if (this.PR) {
            return;
        }
        this.zQ.setWorkspaceYTranslationAndAlpha(((-this.PK) + f3) * 0.125f, interpolation);
        if (!this.PE.sz()) {
            this.PL = this.PE.a(f3 - f2, System.currentTimeMillis());
        }
        this.PC.a(f, this.PL, this.PE.sz());
        J(f3);
    }

    public float getProgress() {
        return this.mProgress;
    }

    private void k(float f, float f2) {
        this.PO = SwipeDetector.p(f, f2 / this.PK);
    }

    public boolean a(AnimatorSet animatorSet, long j) {
        TimeInterpolator timeInterpolator;
        boolean z;
        if (animatorSet == null) {
            return true;
        }
        if (this.PE.sx()) {
            aF(true);
            this.PO = j;
            this.PJ = this.Pz.getTranslationY();
            timeInterpolator = this.Pv;
            z = true;
        } else {
            this.Pw.Y(Math.abs(this.PL));
            timeInterpolator = this.Pw;
            float f = this.mProgress + ((this.PL * 16.0f) / this.PK);
            if (f >= 0.0f) {
                this.mProgress = f;
            }
            z = false;
        }
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(this, NotificationCompat.CATEGORY_PROGRESS, this.mProgress, 0.0f);
        ofFloat.setDuration(this.PO);
        ofFloat.setInterpolator(timeInterpolator);
        animatorSet.play(ofFloat);
        animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.allapps.d.1
            boolean canceled = false;

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                this.canceled = true;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (this.canceled) {
                    return;
                }
                d.this.nY();
                d.this.ob();
                d.this.PE.sA();
            }
        });
        this.Fg = animatorSet;
        return z;
    }

    public void nX() {
        oa();
        this.PS = AnimatorInflater.loadAnimator(this.pD, ba.b.discovery_bounce);
        this.PS.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.allapps.d.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                d.this.PR = true;
                d.this.aF(true);
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                d.this.nZ();
                d.this.PS = null;
                d.this.PR = false;
            }
        });
        this.PS.setTarget(this);
        this.Pz.post(new Runnable() { // from class: com.android.launcher3.allapps.d.3
            @Override // java.lang.Runnable
            public void run() {
                if (d.this.PS == null) {
                    return;
                }
                d.this.PS.start();
            }
        });
    }

    public boolean b(AnimatorSet animatorSet, long j) {
        TimeInterpolator timeInterpolator;
        boolean z;
        if (animatorSet == null) {
            return true;
        }
        if (this.PE.sx()) {
            aF(true);
            this.PO = j;
            this.PJ = this.Pz.getTranslationY();
            timeInterpolator = this.Pv;
            z = true;
        } else {
            this.Pw.Y(Math.abs(this.PL));
            timeInterpolator = this.Pw;
            float f = this.mProgress + ((this.PL * 16.0f) / this.PK);
            if (f <= 1.0f) {
                this.mProgress = f;
            }
            z = false;
        }
        ObjectAnimator ofFloat = ObjectAnimator.ofFloat(this, NotificationCompat.CATEGORY_PROGRESS, this.mProgress, 1.0f);
        ofFloat.setDuration(this.PO);
        ofFloat.setInterpolator(timeInterpolator);
        animatorSet.play(ofFloat);
        animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.allapps.d.4
            boolean canceled = false;

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
                this.canceled = true;
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                if (this.canceled) {
                    return;
                }
                d.this.nZ();
                d.this.ob();
                d.this.PE.sA();
            }
        });
        this.Fg = animatorSet;
        return z;
    }

    public void nY() {
        this.zX.setVisibility(4);
        if (oc()) {
            this.Of.b(this.PU);
            this.Of.reset();
        }
        setProgress(0.0f);
    }

    public void nZ() {
        this.Pz.setVisibility(4);
        this.zX.setBackgroundTransparent(false);
        this.zX.setVisibility(0);
        this.Pz.reset();
        if (oc()) {
            this.Of.reset();
        }
        setProgress(1.0f);
    }

    private void bh() {
        if (this.Fg != null) {
            this.Fg.cancel();
            this.Fg = null;
        }
        oa();
    }

    public void oa() {
        if (this.PS == null) {
            return;
        }
        this.PS.cancel();
        this.PS = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void ob() {
        this.Fg = null;
    }

    public void a(AllAppsContainerView allAppsContainerView, Hotseat hotseat, Workspace workspace) {
        this.Pz = allAppsContainerView;
        this.zX = hotseat;
        this.zQ = workspace;
        this.zX.bringToFront();
        this.PC = new b(this.zQ.getPageIndicator().getCaretDrawable(), this.pD);
        this.Pz.getSearchUiManager().a(this);
        this.Of = this.Pz.getSpringAnimationHandler();
        this.PU = this.Pz.getSearchUiManager().getSpringForFling();
    }

    private boolean oc() {
        return this.Of != null;
    }

    @Override // com.android.launcher3.allapps.g.a
    public void aM(int i) {
        this.PK = i;
        setProgress(this.mProgress);
    }
}
