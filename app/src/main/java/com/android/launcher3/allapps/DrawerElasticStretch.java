package com.android.launcher3.allapps;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.view.View;
import android.view.animation.LinearInterpolator;

/** L3 draw-only drag elasticity for a pull already admitted by the native drawer. */
final class DrawerElasticStretch {
    private static final long RETURN_MILLIS = 250;
    private static final float MAX_SCALE = 1.1f;
    private final View owner;
    private boolean input;
    private boolean hasOrigin;
    private float origin, offset;
    private ValueAnimator returning;

    DrawerElasticStretch(View owner) {
        this.owner = owner;
    }

    void beginInput() {
        clearPose();
        input = foreground();
    }

    private boolean ownsInput() {
        return input && foreground();
    }

    void endInput() {
        input = false;
        if (returning == null) clearPose();
    }

    void retire() {
        input = false;
        clearPose();
    }

    private boolean foreground() {
        return owner.isAttachedToWindow() && owner.isShown() && owner.hasWindowFocus()
                && owner.getHeight() > 0;
    }

    void pull(float raw, boolean towardTop) {
        if (!ownsInput() || !Float.isFinite(raw)) {
            clearPose();
            return;
        }
        stopReturn();
        // A fresh paint stream starts from its own first admitted native sample.
        // The native helper may still be tracking an earlier displacement; never
        // change that ownership just to neutralize our presentation.
        if (!hasOrigin) {
            origin = raw;
            hasOrigin = true;
        }
        float delta = raw - origin;
        float height = owner.getHeight();
        // Do not draw the opposite edge from a reversing but still admitted native pull.
        setOffset(towardTop ? Math.max(0, Math.min(height, delta))
                : Math.min(0, Math.max(-height, delta)));
    }

    void release() {
        if (!ownsInput() || offset == 0 || !ValueAnimator.areAnimatorsEnabled()) {
            clearPose();
            return;
        }
        stopReturn();
        float from = offset;
        ValueAnimator clock = ValueAnimator.ofFloat(0f, 1f);
        returning = clock;
        clock.setDuration(RETURN_MILLIS);
        clock.setInterpolator(new LinearInterpolator());
        clock.addUpdateListener(value -> {
            if (returning != clock) return;
            if (!foreground()) {
                retire();
                return;
            }
            float elapsed = (float) value.getAnimatedValue();
            setOffset(from * (float) Math.cos(elapsed * Math.PI / 2));
        });
        clock.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                if (returning != clock) return;
                returning = null;
                setOffset(0);
            }
        });
        clock.start();
    }

    void clearPose() {
        hasOrigin = false;
        stopReturn();
        setOffset(0);
    }

    private void stopReturn() {
        ValueAnimator clock = returning;
        returning = null;
        if (clock != null) clock.cancel();
    }

    private void setOffset(float value) {
        if (offset == value) return;
        offset = value;
        owner.invalidate();
    }

    /** Canvas-only stretch: do not scale layout, child hit targets, rail, or header. */
    int saveAndScale(Canvas canvas) {
        if (offset == 0 || !foreground()) return -1;
        float p = Math.min(1, Math.abs(offset) / owner.getHeight());
        float remaining = 1 - p;
        float scale = 1 + (MAX_SCALE - 1) * (1 - remaining * remaining);
        float pivot = offset >= 0 ? 0 : owner.getHeight() + owner.getScrollY();
        int save = canvas.save();
        canvas.scale(1, scale, 0, pivot);
        return save;
    }
}
