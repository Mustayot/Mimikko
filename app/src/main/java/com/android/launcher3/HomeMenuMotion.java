package com.android.launcher3;

import android.content.Context;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.ViewConfiguration;

import com.android.launcher3.HomeMenuGesture.Decision;

/** Tracks one pointer in a single coordinate space; never infer a fling from UP alone. */
final class HomeMenuMotion {
    private final HomeMenuGesture gesture;
    private VelocityTracker tracker;
    private int pointer;

    HomeMenuMotion(Context context) {
        this(context, false);
    }

    static HomeMenuMotion forShowingMenu(Context context) {
        return new HomeMenuMotion(context, true);
    }

    private HomeMenuMotion(Context context, boolean showingMenu) {
        gesture = new HomeMenuGesture(context.getResources().getDisplayMetrics().density,
                ViewConfiguration.get(context).getScaledTouchSlop(), showingMenu);
    }

    void cancel() {
        if (tracker != null) tracker.recycle();
        tracker = null;
        gesture.cancel();
    }

    void start(MotionEvent event) {
        cancel();
        if (event.getPointerCount() != 1 || event.getToolType(0) != MotionEvent.TOOL_TYPE_FINGER) return;
        pointer = event.getPointerId(0);
        tracker = VelocityTracker.obtain();
        tracker.addMovement(event);
        gesture.start(event.getX(), event.getY());
    }

    Decision next(MotionEvent event) {
        int action = event.getActionMasked();
        if (tracker == null || event.getPointerCount() != 1 || event.getPointerId(0) != pointer
                || (action != MotionEvent.ACTION_MOVE && action != MotionEvent.ACTION_UP)) {
            cancel();
            return Decision.PASS;
        }
        if (action == MotionEvent.ACTION_UP) {
            // The L3 terminal check uses the last MOVE velocity, not a new UP sample.
            Decision result = gesture.release(event.getX(), event.getY(), tracker.getYVelocity(pointer));
            cancel();
            return result;
        }
        tracker.addMovement(event);
        tracker.computeCurrentVelocity(1000);
        Decision result = gesture.move(event.getX(), event.getY(), tracker.getYVelocity(pointer));
        if (result == Decision.PASS) cancel();
        return result;
    }
}
