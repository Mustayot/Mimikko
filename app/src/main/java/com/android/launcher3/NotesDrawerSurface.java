package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.content.Context;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.FrameLayout;

import java.util.function.BooleanSupplier;

/** Outward drag on a mounted, already secure drawer. Vertical list scrolling keeps priority. */
final class NotesDrawerSurface extends FrameLayout {
    private final View content;
    private final BooleanSupplier ownsSecureWindow;
    private final Runnable close;
    private final boolean rtl;
    private final int slop;
    private final int maxVelocity;
    private final float density;
    private VelocityTracker velocity;
    private int pointer;
    private float downX;
    private float downY;
    private int width;
    private boolean dragging;
    private boolean swallowedStream;
    private ValueAnimator settling;

    NotesDrawerSurface(Context context, View content, boolean rtl,
            BooleanSupplier ownsSecureWindow, Runnable close) {
        super(context);
        this.content = content;
        this.rtl = rtl;
        this.ownsSecureWindow = ownsSecureWindow;
        this.close = close;
        ViewConfiguration configuration = ViewConfiguration.get(context);
        slop = configuration.getScaledTouchSlop();
        maxVelocity = configuration.getScaledMaximumFlingVelocity();
        density = context.getResources().getDisplayMetrics().density;
        addView(content, new LayoutParams(-1, -1));
    }

    @Override public void requestDisallowInterceptTouchEvent(boolean disallowIntercept) {
        if (disallowIntercept && !dragging) retirePointer();
        super.requestDisallowInterceptTouchEvent(disallowIntercept);
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) swallowedStream = settling != null;
        if (swallowedStream) return true;
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                begin(event);
                return false;
            case MotionEvent.ACTION_MOVE:
                return move(event);
            default:
                if (dragging) return true;
                reset();
                return false;
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) swallowedStream = settling != null;
        if (swallowedStream) {
            if (endsStream(action)) swallowedStream = false;
            return true;
        }
        switch (action) {
            case MotionEvent.ACTION_DOWN:
                if (velocity == null) begin(event);
                return velocity != null;
            case MotionEvent.ACTION_MOVE:
                move(event);
                return true;
            case MotionEvent.ACTION_UP:
                if (dragging && matches(event)) {
                    velocity.addMovement(event);
                    velocity.computeCurrentVelocity(1000, maxVelocity);
                    float xVelocity = velocity.getXVelocity(pointer);
                    // The terminal sample contributes velocity, not an undrawn distance.
                    float remaining = 1f - Math.abs(content.getTranslationX()) / width;
                    settle(NotesEdgeGesture.settleOpen(remaining, xVelocity, density, rtl), xVelocity);
                } else {
                    cancelPointer(false);
                }
                return true;
            default:
                cancelPointer(!endsStream(action));
                return true;
        }
    }

    private void begin(MotionEvent event) {
        reset();
        if (!finger(event) || getWidth() <= 0) return;
        pointer = event.getPointerId(0);
        downX = event.getX();
        downY = event.getY();
        width = getWidth();
        if (!Float.isFinite(downX) || !Float.isFinite(downY)) return;
        velocity = VelocityTracker.obtain();
        velocity.addMovement(event);
    }

    private boolean move(MotionEvent event) {
        if (!matches(event)) {
            boolean captured = dragging;
            cancelPointer(true);
            return captured;
        }
        float dx = event.getX() - downX;
        float dy = event.getY() - downY;
        if (!dragging) {
            if (Math.max(Math.abs(dx), Math.abs(dy)) <= slop) return false;
            if (!NotesEdgeGesture.mayTakeUnclaimedMove(dx, dy, slop, !rtl)) {
                // The first qualifying movement is not outward. Never steal the later stream.
                reset();
                return false;
            }
            dragging = true;
        }
        velocity.addMovement(event);
        content.setTranslationX((rtl ? 1 : -1) * closedFraction(event.getX()) * width);
        return true;
    }

    private float closedFraction(float x) {
        return NotesEdgeGesture.offset(x - downX, width, !rtl);
    }

    private boolean matches(MotionEvent event) {
        return velocity != null && width == getWidth() && finger(event)
                && pointer == event.getPointerId(0)
                && Float.isFinite(event.getX()) && Float.isFinite(event.getY());
    }

    private static boolean finger(MotionEvent event) {
        return event.getPointerCount() == 1 && event.getToolType(0) == MotionEvent.TOOL_TYPE_FINGER;
    }

    private static boolean endsStream(int action) {
        return action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL;
    }

    private void cancelPointer(boolean streamContinues) {
        // A second pointer abandons our drag, but the captured stream is still live.
        // Consume its remaining samples even after the return animation ends or retires.
        if (dragging) swallowedStream = streamContinues;
        if (dragging && width == getWidth()) settle(true, 0f);
        else reset();
    }

    private boolean canSettle(int ownerWidth) {
        return ownerWidth > 0 && ownerWidth == getWidth() && isAttachedToWindow()
                && isShown() && hasWindowFocus() && ownsSecureWindow.getAsBoolean();
    }

    private void settle(boolean keepOpen, float xVelocity) {
        int ownerWidth = width;
        retirePointer();
        if (!canSettle(ownerWidth)) {
            reset();
            return;
        }
        float start = content.getTranslationX();
        float target = keepOpen ? 0f : rtl ? ownerWidth : -ownerWidth;
        int duration = NotesEdgeGesture.settleDuration(Math.abs(target - start),
                ownerWidth, xVelocity, density);
        if (duration == 0 || !ValueAnimator.areAnimatorsEnabled()) {
            finishSettle(keepOpen, target);
            return;
        }
        ValueAnimator run = ValueAnimator.ofFloat(start, target);
        settling = run;
        run.setDuration(duration);
        run.setInterpolator(NotesEdgeGesture::settleProgress);
        run.addUpdateListener(animation -> {
            if (settling != animation) return;
            if (!canSettle(ownerWidth)) {
                reset();
                return;
            }
            float position = (Float) animation.getAnimatedValue();
            content.setTranslationX(position);
            if (position == target) {
                // The donor's tension overshoots. Retire at the first arrival rather
                // than leaving a fully displaced, empty secure window until animation end.
                settling = null;
                animation.cancel();
                if (canSettle(ownerWidth)) finishSettle(keepOpen, target);
            }
        });
        run.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                if (settling != animation) return;
                settling = null;
                if (canSettle(ownerWidth)) finishSettle(keepOpen, target);
                else reset();
            }
        });
        run.start();
    }

    private void finishSettle(boolean keepOpen, float target) {
        content.setTranslationX(target);
        if (!keepOpen) close.run();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (!focused) reset();
    }

    @Override protected void onDetachedFromWindow() {
        reset();
        super.onDetachedFromWindow();
    }

    @Override protected void onSizeChanged(int w, int h, int oldW, int oldH) {
        super.onSizeChanged(w, h, oldW, oldH);
        if ((w != oldW || h != oldH) && (velocity != null || settling != null)) reset();
    }

    void reset() {
        ValueAnimator previous = settling;
        settling = null;
        if (previous != null) previous.cancel();
        content.setTranslationX(0f);
        retirePointer();
    }

    private void retirePointer() {
        dragging = false;
        if (velocity != null) {
            velocity.recycle();
            velocity = null;
        }
    }
}
