package com.android.launcher3;

import android.content.Context;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.FrameLayout;

/** Outward drag on a mounted, already secure drawer. Vertical list scrolling keeps priority. */
final class NotesDrawerSurface extends FrameLayout {
    private final View content;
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

    NotesDrawerSurface(Context context, View content, boolean rtl, Runnable close) {
        super(context);
        this.content = content;
        this.rtl = rtl;
        this.close = close;
        ViewConfiguration configuration = ViewConfiguration.get(context);
        slop = configuration.getScaledTouchSlop();
        maxVelocity = configuration.getScaledMaximumFlingVelocity();
        density = context.getResources().getDisplayMetrics().density;
        addView(content, new LayoutParams(-1, -1));
    }

    @Override public void requestDisallowInterceptTouchEvent(boolean disallowIntercept) {
        if (disallowIntercept && !dragging) reset();
        super.requestDisallowInterceptTouchEvent(disallowIntercept);
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                begin(event);
                return false;
            case MotionEvent.ACTION_MOVE:
                return move(event);
            default:
                reset();
                return false;
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        switch (event.getActionMasked()) {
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
                    float remaining = 1 - closedFraction(event.getX());
                    boolean keepOpen = NotesEdgeGesture.settleOpen(remaining,
                            velocity.getXVelocity(pointer), density, rtl);
                    reset();
                    if (!keepOpen) close.run();
                } else {
                    reset();
                }
                return true;
            default:
                reset();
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
            reset();
            return false;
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

    void reset() {
        if (dragging) content.setTranslationX(0);
        dragging = false;
        if (velocity != null) {
            velocity.recycle();
            velocity = null;
        }
    }
}
