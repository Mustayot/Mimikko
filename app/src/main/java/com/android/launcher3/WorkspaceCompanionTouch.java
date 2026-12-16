package com.android.launcher3;

import android.view.MotionEvent;
import android.view.View;

/**
 * Passive counterpart to L3 MimikkoWorkspace.dispatchTouchEvent → ayt.b.
 * Native dispatch remains authoritative; only a handled blank-cell stream can be observed.
 */
public final class WorkspaceCompanionTouch {
    /** UI-thread callbacks. The event copy is valid only until observe returns. */
    public interface Observer {
        void observe(MotionEvent homeLocal);
        /** Also revoke any delayed tap from an already released stream. */
        void cancel();
    }

    private final int[] location = new int[2];
    private View owner;
    private Observer observer;
    private MotionEvent dispatching;
    private CellLayout handledCell;
    private CellLayout activeCell;
    private long downTime;
    private int finger;
    private boolean needsCancel;

    boolean hasObserver() {
        return observer != null;
    }

    void setObserver(View nextOwner, Observer next) {
        if (owner == nextOwner && observer == next) return;
        cancel();
        owner = nextOwner;
        observer = next;
    }

    void beforeDispatch(MotionEvent event) {
        if (observer == null) return;
        dispatching = event;
        handledCell = null;
    }

    void recordCellTouch(CellLayout cell, MotionEvent event) {
        if (dispatching == null || !isFinger(event) || !isFinger(dispatching)
                || owner.getParent() != cell || event.getPointerId(0) != dispatching.getPointerId(0)
                || event.getActionMasked() != dispatching.getActionMasked()
                || event.getEventTime() != dispatching.getEventTime()
                || event.getDownTime() != dispatching.getDownTime()) return;
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN && !isBlank(cell, event)) return;
        handledCell = cell;
    }

    void afterDispatch(MotionEvent event, boolean handled, CellLayout settledCell) {
        if (dispatching != event) return;
        dispatching = null;
        CellLayout cell = handledCell;
        handledCell = null;

        int action = event.getActionMasked();
        // Retain the observed epoch after UP until a new DOWN or explicit revocation.
        // A late terminal from an older stream cannot revoke the current/deferred tap.
        if (action != MotionEvent.ACTION_DOWN && needsCancel
                && event.getDownTime() < downTime) return;
        if (!handled || cell == null || cell != settledCell || !isFinger(event)
                || (action != MotionEvent.ACTION_DOWN && action != MotionEvent.ACTION_MOVE
                        && action != MotionEvent.ACTION_UP)) {
            cancel();
            return;
        }

        if (action == MotionEvent.ACTION_DOWN) {
            // A verified consecutive blank tap may be part of the same double-tap decision.
            if (activeCell != null) {
                Observer previous = observer;
                cancel();
                if (observer != previous || owner == null || owner.getParent() != cell) return;
            }
            activeCell = cell;
            downTime = event.getDownTime();
            finger = event.getPointerId(0);
        } else if (activeCell != cell || downTime != event.getDownTime()
                || finger != event.getPointerId(0)) {
            cancel();
            return;
        }
        if (action == MotionEvent.ACTION_UP) activeCell = null;

        owner.getLocationOnScreen(location);
        MotionEvent local = MotionEvent.obtain(event);
        local.offsetLocation(event.getRawX() - event.getX() - location[0],
                event.getRawY() - event.getY() - location[1]);
        needsCancel = true;
        try {
            observer.observe(local);
        } finally {
            local.recycle();
        }
    }

    void cancel() {
        dispatching = null;
        handledCell = null;
        activeCell = null;
        if (needsCancel) {
            needsCancel = false;
            observer.cancel();
        }
    }

    private static boolean isFinger(MotionEvent event) {
        return event.getPointerCount() == 1 && event.getToolType(0) == MotionEvent.TOOL_TYPE_FINGER;
    }

    private boolean isBlank(CellLayout cell, MotionEvent event) {
        float x = event.getX();
        float y = event.getY();
        if (!(x >= 0 && x < cell.getWidth() && y >= 0 && y < cell.getHeight())) return false;
        cell.pointToCellExact((int) x, (int) y, location);
        if (cell.getShortcutsAndWidgets().invertLayoutHorizontally()) {
            location[0] = cell.getCountX() - 1 - location[0];
        }
        // A widget or icon declining DOWN does not give away its occupied cell.
        return cell.getChildAt(location[0], location[1]) == null;
    }
}
