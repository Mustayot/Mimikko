package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.view.View;

/* compiled from: InterruptibleInOutAnimator.java */
/* loaded from: classes.dex */
public class x {
    private static final int IN = 1;
    private static final int OUT = 2;
    private static final int STOPPED = 0;
    private long yv;
    private float yw;
    private float yx;
    private ValueAnimator yy;
    private boolean yz = true;
    private Object mTag = null;
    int mDirection = 0;

    public x(View view, long j, float f, float f2) {
        this.yy = ac.ofFloat(f, f2).setDuration(j);
        this.yv = j;
        this.yw = f;
        this.yx = f2;
        this.yy.addListener(new AnimatorListenerAdapter() { // from class: com.android.launcher3.x.1
            @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                x.this.mDirection = 0;
            }
        });
    }

    private void X(int i) {
        long currentPlayTime = this.yy.getCurrentPlayTime();
        float f = i == 1 ? this.yx : this.yw;
        float floatValue = this.yz ? this.yw : ((Float) this.yy.getAnimatedValue()).floatValue();
        cancel();
        this.mDirection = i;
        this.yy.setDuration(Math.max(0L, Math.min(this.yv - currentPlayTime, this.yv)));
        this.yy.setFloatValues(floatValue, f);
        this.yy.start();
        this.yz = false;
    }

    public void cancel() {
        this.yy.cancel();
        this.mDirection = 0;
    }

    public void end() {
        this.yy.end();
        this.mDirection = 0;
    }

    public boolean isStopped() {
        return this.mDirection == 0;
    }

    public void iM() {
        X(1);
    }

    public void iN() {
        X(2);
    }

    public void setTag(Object obj) {
        this.mTag = obj;
    }

    public Object getTag() {
        return this.mTag;
    }

    public ValueAnimator iO() {
        return this.yy;
    }
}
