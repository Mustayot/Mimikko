package com.android.launcher3;

import android.content.SharedPreferences;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;

import com.android.launcher3.util.TouchController;

import java.util.function.Supplier;

/** P5 arbitration adapter. It has no reference to the notebook or its contents. */
final class NotesDrawerTouch implements TouchController, View.OnAttachStateChangeListener {
    interface Preview {
        void show(float offset, boolean rtl);
        void clear();
    }

    private final View anchor;
    private final Supplier<View> eligiblePage;
    private final Preview preview;
    private final SecureNotesDrawer drawer;
    private final NotesEdgeSession stream = new NotesEdgeSession();
    private final SharedPreferences edgeSettings;
    private final SharedPreferences.OnSharedPreferenceChangeListener preferenceListener =
            this::edgePreferenceChanged;
    private boolean observingEdgeSetting;
    private VelocityTracker velocity;
    private Runnable peek;
    private boolean rtl;
    private int width;
    private View pageAtDown;
    private long downAt;
    private boolean background;

    NotesDrawerTouch(View anchor, Supplier<View> eligiblePage, Preview preview, SecureNotesDrawer drawer) {
        this.anchor = anchor;
        this.eligiblePage = eligiblePage;
        this.preview = preview;
        this.drawer = drawer;
        edgeSettings = NotesEdgeSettings.preferences(anchor.getContext());
        anchor.addOnAttachStateChangeListener(this);
        if (anchor.isAttachedToWindow()) onViewAttachedToWindow(anchor);
    }

    @Override public void onViewAttachedToWindow(View owner) {
        if (owner != anchor || observingEdgeSetting) return;
        observingEdgeSetting = true;
        edgeSettings.registerOnSharedPreferenceChangeListener(preferenceListener);
    }

    @Override public void onViewDetachedFromWindow(View owner) {
        if (owner != anchor) return;
        if (observingEdgeSetting) {
            observingEdgeSetting = false;
            edgeSettings.unregisterOnSharedPreferenceChangeListener(preferenceListener);
        }
        cancel();
    }

    private void edgePreferenceChanged(SharedPreferences changed, String key) {
        if (observingEdgeSetting && changed == edgeSettings
                && (key == null || NotesEdgeSettings.KEY.equals(key))
                && !NotesEdgeSettings.enabled(edgeSettings)) cancel();
    }

    @Override public boolean onControllerInterceptTouchEvent(MotionEvent event) {
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                begin(event);
                return false;
            case MotionEvent.ACTION_MOVE:
                return move(event);
            default:
                cancel();
                return false;
        }
    }

    @Override public boolean onControllerTouchEvent(MotionEvent event) {
        if (event.getActionMasked() == MotionEvent.ACTION_MOVE) {
            move(event);
        } else if (event.getActionMasked() == MotionEvent.ACTION_UP && isFinger(event) && velocity != null) {
            velocity.addMovement(event);
            velocity.computeCurrentVelocity(1000, ViewConfiguration.get(anchor.getContext())
                    .getScaledMaximumFlingVelocity());
            boolean open = stream.release(event.getPointerId(0), event.getX(), event.getY(),
                    velocity.getXVelocity(event.getPointerId(0)), ownsBackground());
            View releasedPage = pageAtDown;
            int drawerWidth = width;
            boolean drawerRtl = rtl;
            cancel();
            if (open && NotesEdgeSettings.enabled(edgeSettings)
                    && releasedPage != null && releasedPage == eligiblePage.get()
                    && drawerWidth == anchor.getWidth()
                    && drawerRtl == (anchor.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL)) {
                drawer.openCommitted(drawerWidth, drawerRtl);
            }
        } else {
            cancel();
        }
        return true;
    }

    boolean waitingForBackground(View page, long eventTime) {
        return page != null && page == pageAtDown && eventTime == downAt
                && stream.isWatching() && !background;
    }

    /** CellLayout confirms the same down reached a genuinely blank cell after child refusal. */
    void confirmBackground(View page, long eventTime) {
        if (waitingForBackground(page, eventTime)) background = true;
    }

    /** Call when an existing Home action claims the stream or Home loses eligibility. */
    void cancel() {
        stopPeek();
        stream.cancel();
        pageAtDown = null;
        background = false;
        preview.clear();
        if (velocity != null) {
            velocity.recycle();
            velocity = null;
        }
    }

    /** Alternative to an edge gesture: use exactly the same secured pane and eligibility. */
    boolean openFromMenu() {
        cancel();
        return eligiblePage.get() != null && drawer.openCommitted(anchor.getWidth(),
                anchor.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL);
    }

    boolean hasHomeIntentOverlay() {
        // A neutral edge peek belongs to the existing touch stream, not to the saved-page return.
        return drawer.isOpen();
    }

    void close() {
        cancel();
        drawer.close();
    }

    private void begin(MotionEvent event) {
        cancel();
        if (!NotesEdgeSettings.enabled(edgeSettings) || !isFinger(event) || drawer.isOpen()) return;
        rtl = anchor.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL;
        width = anchor.getWidth();
        int slop = ViewConfiguration.get(anchor.getContext()).getScaledTouchSlop();
        float density = anchor.getResources().getDisplayMetrics().density;
        View page = eligiblePage.get();
        long ticket = stream.start(event.getPointerId(0), event.getX(), event.getY(), width,
                slop, density, rtl, event.getEventTime(), page != null);
        if (ticket < 0) return;
        pageAtDown = page;
        downAt = event.getEventTime();
        velocity = VelocityTracker.obtain();
        velocity.addMovement(event);
        peek = () -> {
            if (stream.peek(ticket, SystemClock.uptimeMillis(), ownsBackground())) {
                preview.show(stream.offset(), rtl);
            } else if (!stream.isWatching()) {
                cancel();
            }
        };
        anchor.postDelayed(peek, NotesEdgeGesture.PEEK_DELAY_MS);
    }

    private boolean ownsBackground() {
        return NotesEdgeSettings.enabled(edgeSettings) && background
                && pageAtDown != null && pageAtDown == eligiblePage.get()
                && width == anchor.getWidth()
                && rtl == (anchor.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL);
    }

    private boolean move(MotionEvent event) {
        if (!isFinger(event) || !ownsBackground()) {
            cancel();
            return false;
        }
        if (velocity == null) return false;
        velocity.addMovement(event);
        if (!stream.move(event.getPointerId(0), event.getX(), event.getY(), true)) {
            if (stream.offset() == 0) preview.clear();
            if (!stream.isWatching()) cancel();
            return false;
        }
        stopPeek();
        preview.show(stream.offset(), rtl);
        return true;
    }

    private void stopPeek() {
        if (peek != null) {
            anchor.removeCallbacks(peek);
            peek = null;
        }
    }

    private static boolean isFinger(MotionEvent event) {
        return event.getPointerCount() == 1 && event.getToolType(0) == MotionEvent.TOOL_TYPE_FINGER;
    }
}
