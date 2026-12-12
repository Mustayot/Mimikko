package com.mimikko.mimikkoui.float_ball;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.graphics.Point;
import android.support.annotation.NonNull;
import android.support.v4.view.animation.PathInterpolatorCompat;
import android.util.Property;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.AccelerateInterpolator;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.float_ball.menu.FloatMenuView;
import com.umeng.socialize.bean.StatusCode;
import def.bgl;
import def.bgt;
import def.bhr;
import java.util.Iterator;

/* compiled from: FloatAnimationManager.java */
/* loaded from: classes2.dex */
public class c {
    private static final String TAG = "FloatAnimationManager";
    private boolean Zi;
    private TimeInterpolator alW;
    private int cfA;
    private int cfB;
    private int cfC;
    private int cfD;
    private boolean cfE;
    private boolean cfF;
    private TimeInterpolator cfG;
    private TimeInterpolator cfH;
    private FloatBallView cfx;
    private FloatMenuView cfy;
    private Point cfz = new Point();
    private int mDuration = 350;

    public c(@NonNull FloatBallView floatBallView, @NonNull FloatMenuView floatMenuView, boolean z) {
        this.cfx = floatBallView;
        this.cfy = floatMenuView;
        this.Zi = z;
        this.cfD = this.Zi ? 300 : this.mDuration;
        this.cfB = this.Zi ? 200 : 150;
        this.cfC = this.Zi ? 280 : 0;
        this.cfG = PathInterpolatorCompat.create(0.0f, 0.0f, 0.58f, 1.0f);
        this.cfH = this.cfG;
        this.alW = new AccelerateInterpolator();
    }

    public void q(int i, int i2, int i3) {
        this.cfz.set(i, i2);
        this.cfA = i3;
        this.cfE = com.mimikko.mimikkoui.float_ball.ball.a.kW(this.cfA);
        this.cfF = com.mimikko.mimikkoui.float_ball.ball.a.kX(this.cfA);
    }

    public Animator getAnimator() {
        AnimatorSet animatorSet = new AnimatorSet();
        c(animatorSet);
        b(animatorSet);
        animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.float_ball.c.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
                super.onAnimationStart(animator);
                c.this.cfx.setState(3);
                c.this.cfy.setIsAnim(true);
                bgl.d(c.TAG, "onAnimationStart");
                bhr.ix("FloatAnimationManager#Anim");
            }

            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                super.onAnimationEnd(animator);
                c.this.cfx.setState(c.this.Zi ? 2 : 0);
                c.this.cfy.setIsAnim(false);
                if (c.this.Zi) {
                    d.agP().dS(c.this.cfx.getContext());
                }
                bgl.d(c.TAG, "onAnimationEnd");
                bhr.end("FloatAnimationManager#Anim");
            }
        });
        bgl.d(TAG, "getAnimator...");
        return animatorSet;
    }

    private void b(@NonNull AnimatorSet animatorSet) {
        this.cfx.getShadowView().setVisibility(8);
        this.cfx.setVisibility(0);
        int dip2px = bgt.dip2px(this.cfx.getContext(), 20.0f);
        final int i = this.cfz.x;
        final int i2 = this.cfz.y;
        int i3 = this.cfz.y;
        if (com.mimikko.mimikkoui.float_ball.ball.a.kX(this.cfA)) {
            dip2px = -dip2px;
        }
        final int i4 = i3 + dip2px;
        ValueAnimator ofFloat = ValueAnimator.ofFloat(this.Zi ? new float[]{0.0f, 1.0f} : new float[]{1.0f, 0.0f});
        ofFloat.setDuration(this.cfD);
        ofFloat.setInterpolator(this.cfH);
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.float_ball.-$$Lambda$c$sSStszcfosgTLgklE1ebAFK4MxM
            @Override // android.animation.ValueAnimator.AnimatorUpdateListener
            public final void onAnimationUpdate(ValueAnimator valueAnimator) {
                c.this.a(i2, i4, i, valueAnimator);
            }
        });
        a(animatorSet, ofFloat);
        animatorSet.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.float_ball.c.2
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                super.onAnimationEnd(animator);
                if (!c.this.Zi) {
                    c.this.cfx.getShadowView().setVisibility(0);
                    c.this.cfx.setBallAlpha(1.0f);
                    c.this.cfx.setVisibility(0);
                } else {
                    c.this.cfx.setBallAlpha(0.0f);
                    c.this.cfx.setVisibility(8);
                }
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void a(int i, int i2, int i3, ValueAnimator valueAnimator) {
        float floatValue = ((Float) valueAnimator.getAnimatedValue()).floatValue();
        this.cfx.setBallAlpha(1.0f - floatValue);
        this.cfx.bn(i3, (int) (i + ((i2 - i) * floatValue)));
    }

    private void c(@NonNull AnimatorSet animatorSet) {
        int i;
        View backgroundView = this.cfy.getBackgroundView();
        ViewGroup content = this.cfy.getContent();
        int contentSize = this.cfy.getContentSize();
        int ballSize = this.cfx.getBallSize();
        backgroundView.setAlpha(0.0f);
        this.cfy.setAlpha(1.0f);
        float f = contentSize;
        float f2 = f * 0.5f;
        content.setPivotX(f2);
        content.setPivotY(f2);
        float f3 = ballSize / f;
        Point contentLocation = this.cfy.getContentLocation();
        int i2 = (int) ((f - (f * f3)) / 2.0f);
        int i3 = contentLocation.x + i2;
        int i4 = contentLocation.y + i2;
        int width = (this.cfz.x - i3) + (this.cfE ? 0 : this.cfx.getWidth() - ballSize);
        int i5 = this.cfz.y - i4;
        Point kP = g.kP(ballSize);
        int i6 = width + (this.cfE ? kP.x : -kP.x);
        int i7 = i5 + kP.y;
        if (this.cfA == 10) {
            i = -77;
        } else if (this.cfA == 66) {
            i = 103;
        } else {
            i = this.cfA == 12 ? 77 : StatusCode.ST_CODE_SDK_NORESPONSE;
        }
        float f4 = i;
        content.setRotation(f4);
        a(animatorSet, a(content, View.SCALE_X, f3, 1.0f));
        a(animatorSet, a(content, View.SCALE_Y, f3, 1.0f));
        float f5 = i6;
        a(animatorSet, a(content, View.TRANSLATION_X, f5, 0.0f));
        float f6 = i7;
        a(animatorSet, a(content, View.TRANSLATION_Y, f6, 0.0f));
        float f7 = 0;
        a(animatorSet, a(content, View.ROTATION, f4, f7));
        a(animatorSet, a(content, View.ALPHA, 0.5f, 1.0f));
        if (!this.Zi) {
            a(animatorSet, a(backgroundView, View.SCALE_X, f3, 1.0f));
            a(animatorSet, a(backgroundView, View.SCALE_Y, f3, 1.0f));
            a(animatorSet, a(backgroundView, View.TRANSLATION_X, f5, 0.0f));
            a(animatorSet, a(backgroundView, View.TRANSLATION_Y, f6, 0.0f));
            a(animatorSet, a(backgroundView, View.ROTATION, f4, f7));
        }
        Iterator<Animator> it = animatorSet.getChildAnimations().iterator();
        while (it.hasNext()) {
            it.next().setInterpolator(this.cfG);
        }
        Animator a = a(backgroundView, View.ALPHA, 0.0f, 1.0f);
        a.setInterpolator(this.alW);
        a(animatorSet, a, this.cfC, this.cfB);
        int childCount = content.getChildCount();
        for (int i8 = 0; i8 < childCount; i8++) {
            Animator a2 = a(content.getChildAt(i8), View.ALPHA, 0.0f, 1.0f);
            a2.setInterpolator(this.alW);
            a(animatorSet, a2, this.cfC, this.cfB);
        }
        animatorSet.start();
    }

    private Animator a(@NonNull View view, @NonNull Property<View, Float> property, float f, float f2) {
        property.set(view, Float.valueOf(this.Zi ? f : f2));
        if (this.Zi) {
            return ObjectAnimator.ofFloat(view, property, f, f2);
        }
        return ObjectAnimator.ofFloat(view, property, f2, f);
    }

    private void a(AnimatorSet animatorSet, Animator animator) {
        a(animatorSet, animator, animator.getStartDelay(), this.mDuration);
    }

    private void a(AnimatorSet animatorSet, Animator animator, long j, int i) {
        animator.setStartDelay(j);
        animator.setDuration(i);
        animatorSet.play(animator);
    }
}
