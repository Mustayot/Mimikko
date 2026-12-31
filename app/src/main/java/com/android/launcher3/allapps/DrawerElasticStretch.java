package com.android.launcher3.allapps;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.view.View;
import android.view.animation.LinearInterpolator;

/** L3 draw-only drag and fling elasticity for a pull already admitted by the native drawer. */
final class DrawerElasticStretch {
    private static final long RETURN_MILLIS = 250;
    private static final float MAX_SCALE = 1.1f;
    private final View owner;
    private boolean input;
    private int flingDirection, absorbingDirection;
    private boolean hasOrigin;
    private float origin, offset;
    private ValueAnimator returning;

    DrawerElasticStretch(View owner) {
        this.owner = owner;
    }

    void beginInput() {
        finishFling();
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
        finishFling();
        clearPose();
    }

    void flung(int direction) {
        if (direction == 0) {
            cancelFling();
            return;
        }
        if (returning != null && absorbingDirection == 0) {
            // SwipeDetector ends the admitted edge drag before RecyclerView
            // handles the very same UP. Its native fling may still be accepted,
            // but it cannot replace the existing cosine return. A subsequent
            // touch starts with beginInput(), retiring this visual receipt.
            finishFling();
            return;
        }
        clearPose();
        flingDirection = foreground() ? direction : 0;
    }

    void finishFling() {
        // ViewFlinger stops in the very frame that delivers the impact. Its pulse
        // must continue to completion after native scrolling is already idle.
        flingDirection = 0;
    }

    void cancelFling() {
        finishFling();
        if (absorbingDirection != 0) clearPose();
    }

    boolean ownsFling(int direction) {
        return flingDirection == direction;
    }

    void absorb(int direction, int magnitude, int maximumVelocity) {
        if (direction != flingDirection || absorbingDirection != 0 || !foreground()
                || !ValueAnimator.areAnimatorsEnabled()) return;
        int height = owner.getHeight();
        int signed = direction * magnitude;
        float from = maximumVelocity > 0 ? (float) ((-(long) height * signed) / maximumVelocity)
                : Math.max(-height, Math.min(height, -signed * .025f));
        clearPose();
        if (from == 0) return;
        absorbingDirection = direction;
        animateOffset(from, true);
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
        animateOffset(offset, false);
    }

    private void animateOffset(float from, boolean impact) {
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
            setOffset(from * (float) (impact ? Math.sin(elapsed * Math.PI)
                    : Math.cos(elapsed * Math.PI / 2)));
        });
        clock.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                if (returning != clock) return;
                returning = null;
                absorbingDirection = 0;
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
        absorbingDirection = 0;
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
