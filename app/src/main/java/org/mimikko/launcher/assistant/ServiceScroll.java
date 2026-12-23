package org.mimikko.launcher.assistant;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.animation.DecelerateInterpolator;
import android.widget.ScrollView;

/** P9: only an outward vertical pull at the current edge moves the service content. */
public final class ServiceScroll extends ScrollView {
    private static final DecelerateInterpolator RETURN = new DecelerateInterpolator(2.5f);
    private final int slop;
    private float downX, downY, lastY, approach;
    private int edge;
    private boolean tracking, captured, interruptedSettle;

    public ServiceScroll(Context context, AttributeSet attrs) {
        super(context, attrs);
        slop = ViewConfiguration.get(context).getScaledTouchSlop();
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        View content = getChildAt(0);
        if (content == null) return super.dispatchTouchEvent(event);
        if (action == MotionEvent.ACTION_DOWN) {
            // The row under the finger can change when the content snaps back. This first
            // stream only stops the settle; do not hit-test it in the new geometry.
            interruptedSettle = content.getTranslationY() != 0f;
            resetOffset();
            captured = false;
            tracking = false;
        }
        if (interruptedSettle) {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                interruptedSettle = false;
            }
            return true; // No synthetic DOWN or orphan UP reaches a card.
        }
        if (action == MotionEvent.ACTION_DOWN) {
            tracking = true;
            approach = 0;
            downX = event.getX();
            downY = lastY = event.getY();
        } else if (action == MotionEvent.ACTION_POINTER_DOWN) {
            // Leave multi-touch with its original owner; never synthesize a new DOWN.
            tracking = false;
            resetOffset();
        } else if (action == MotionEvent.ACTION_MOVE && tracking) {
            float y = event.getY(), dy = y - lastY;
            lastY = y;
            if (!captured) {
                float xTravel = Math.abs(event.getX() - downX);
                float yTravel = Math.abs(y - downY);
                if (xTravel > slop && xTravel >= yTravel) {
                    tracking = false; // Horizontal workspace navigation keeps this stream.
                } else if (dy != 0f) {
                    int side = dy > 0 ? 1 : -1;
                    if (canScrollVertically(-side)) {
                        approach = 0;
                    } else {
                        if (approach * side < 0) approach = 0;
                        approach += dy;
                        if (Math.abs(approach) > slop && yTravel > xTravel) {
                            // Cancel the row/native scroll exactly once before moving its view.
                            MotionEvent cancel = MotionEvent.obtain(event);
                            cancel.setAction(MotionEvent.ACTION_CANCEL);
                            try {
                                super.dispatchTouchEvent(cancel);
                            } finally {
                                cancel.recycle();
                            }
                            captured = true;
                            edge = side;
                            if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                            dy = approach - side * slop;
                        }
                    }
                }
            }
            if (captured) {
                float offset = content.getTranslationY() + ((int) dy) / 2;
                content.setTranslationY(edge * Math.max(0f, edge * offset));
            }
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            tracking = false;
            if (captured) {
                captured = false;
                if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                float distance = Math.abs(content.getTranslationY());
                if (distance != 0f) {
                    // The donor settles vertically with zero velocity, then doubles its duration.
                    int axis = (int) (256f * (1f + distance / Math.max(1, getHeight())));
                    content.animate().translationY(0f).setInterpolator(RETURN)
                            .setDuration(2L * Math.min(600, axis)).start();
                }
                return true;
            }
        }
        return captured || super.dispatchTouchEvent(event);
    }

    private void resetOffset() {
        View content = getChildAt(0);
        if (content != null) {
            content.animate().cancel();
            content.setTranslationY(0f);
        }
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (!focused) {
            tracking = false;
            resetOffset();
            // If a row was canceled, keep consuming the old stream until its terminal event.
        }
    }

    @Override protected void onDetachedFromWindow() {
        if (captured && getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
        tracking = false;
        captured = false;
        interruptedSettle = false;
        resetOffset();
        super.onDetachedFromWindow();
    }
}
