package com.mimikko.mimikkoui.photo_process.durban.loading;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.animation.LinearInterpolator;

/* compiled from: LoadingRenderer.java */
/* loaded from: classes2.dex */
public abstract class d {
    private static final long ANIMATION_DURATION = 1333;
    private ValueAnimator cII;
    protected float cIJ;
    protected float cIK;
    private Drawable.Callback mCallback;
    protected long mDuration;
    private final ValueAnimator.AnimatorUpdateListener cIH = new ValueAnimator.AnimatorUpdateListener() { // from class: com.mimikko.mimikkoui.photo_process.durban.loading.d.1
        @Override // android.animation.ValueAnimator.AnimatorUpdateListener
        public void onAnimationUpdate(ValueAnimator valueAnimator) {
            d.this.bm(((Float) valueAnimator.getAnimatedValue()).floatValue());
            d.this.invalidateSelf();
        }
    };
    protected final Rect mBounds = new Rect();

    protected abstract void bm(float f);

    @Deprecated
    protected void draw(Canvas canvas, Rect rect) {
    }

    protected abstract void reset();

    protected abstract void setAlpha(int i);

    protected abstract void setColorFilter(ColorFilter colorFilter);

    public d(Context context) {
        float f = e.f(context, 56.0f);
        this.cIK = f;
        this.cIJ = f;
        this.mDuration = ANIMATION_DURATION;
        setupAnimators();
    }

    protected void draw(Canvas canvas) {
        draw(canvas, this.mBounds);
    }

    protected void c(Animator.AnimatorListener animatorListener) {
        this.cII.addListener(animatorListener);
    }

    void start() {
        reset();
        this.cII.addUpdateListener(this.cIH);
        this.cII.setRepeatCount(-1);
        this.cII.setDuration(this.mDuration);
        this.cII.start();
    }

    void stop() {
        this.cII.removeUpdateListener(this.cIH);
        this.cII.setRepeatCount(0);
        this.cII.setDuration(0L);
        this.cII.end();
    }

    boolean isRunning() {
        return this.cII.isRunning();
    }

    void setCallback(Drawable.Callback callback) {
        this.mCallback = callback;
    }

    void setBounds(Rect rect) {
        this.mBounds.set(rect);
    }

    private void setupAnimators() {
        this.cII = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.cII.setRepeatCount(-1);
        this.cII.setRepeatMode(1);
        this.cII.setDuration(this.mDuration);
        this.cII.setInterpolator(new LinearInterpolator());
        this.cII.addUpdateListener(this.cIH);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void invalidateSelf() {
        this.mCallback.invalidateDrawable(null);
    }
}
