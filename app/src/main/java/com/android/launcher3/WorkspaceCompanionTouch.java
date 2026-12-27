package com.android.launcher3;

import android.view.MotionEvent;
import android.view.View;

/**
 * Passive counterpart to L3 MimikkoWorkspace.dispatchTouchEvent → ayt.b.
 * Native dispatch remains authoritative; only a handled blank-cell stream can be observed.
 */
public final class WorkspaceCompanionTouch {
    /** UI-thread callbacks. Borrowed event copies are valid only for the call. */
    public interface Observer {
        void observe(MotionEvent homeLocal);
        /** Only a current, qualified renderer with movable Home placement may observe a pair. */
        default boolean permitsPlacement() { return false; }
        /** True only if the role accepted this exact first POINTER_DOWN. */
        default boolean beginPlacement(MotionEvent homeLocal) { return false; }
        /** Also revoke any delayed tap from an already released stream. */
        void cancel();
    }

    private final int[] location = new int[2];
    private View owner;
    private Observer observer;
    private MotionEvent dispatching;
    private CellLayout handledCell;
    private CellLayout activeCell;
    private long downTime, sampleTime;
    private int finger;
    private int secondFinger = -1;
    private boolean placement, placementMoved;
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

    /** The native pager keeps its first opportunity; only an already delivered role MOVE owns this tail. */
    boolean keepsPlacement(MotionEvent event, CellLayout settledCell) {
        if (!placementMoved || activeCell == null || activeCell != settledCell || owner == null
                || !activeCell.ownsUnderlay(owner) || dispatching == null
                || event.getActionMasked() != MotionEvent.ACTION_MOVE
                || event.getDownTime() != downTime || event.getEventTime() < sampleTime
                || (event.getFlags() & MotionEvent.FLAG_CANCELED) != 0
                || !sameFingerSample(dispatching, event) || !finiteMove(event)) return false;
        return continues(event, MotionEvent.ACTION_MOVE);
    }

    void recordCellTouch(CellLayout cell, MotionEvent event) {
        if (dispatching == null || owner == null || !cell.ownsUnderlay(owner)
                || !sameFingerSample(dispatching, event)) return;
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN && !isBlank(cell, event, 0)) return;
        // Check *both* points in native cell coordinates, including a regrip. Movement
        // may pass above different cells; it must never turn their children into owners.
        if (action == MotionEvent.ACTION_POINTER_DOWN && (event.getPointerCount() != 2
                || !isBlank(cell, event, 0) || !isBlank(cell, event, 1))) return;
        handledCell = cell;
    }

    void afterDispatch(MotionEvent event, boolean handled, CellLayout settledCell) {
        if (dispatching != event) return;
        dispatching = null;
        CellLayout cell = handledCell;
        handledCell = null;

        int action = event.getActionMasked();
        // Keep the epoch after UP while the role may still be awaiting tap confirmation.
        // A delayed raw event cannot revoke a newer stream; native owners still cancel explicitly.
        if (needsCancel && (event.getDownTime() < downTime
                || (event.getDownTime() == downTime && event.getEventTime() < sampleTime))) return;
        if (!handled || cell == null || cell != settledCell || owner == null
                || !cell.ownsUnderlay(owner) || (event.getFlags() & MotionEvent.FLAG_CANCELED) != 0) {
            cancel();
            return;
        }

        boolean firstPair = action == MotionEvent.ACTION_POINTER_DOWN && !placement;
        if (action == MotionEvent.ACTION_DOWN && event.getPointerCount() == 1) {
            // A verified consecutive blank tap may be part of the same double-tap decision.
            if (activeCell != null) {
                Observer previous = observer;
                cancel();
                if (observer != previous || owner == null || !cell.ownsUnderlay(owner)) return;
            }
            activeCell = cell;
            downTime = event.getDownTime();
            finger = event.getPointerId(0);
            secondFinger = -1;
            placement = placementMoved = false;
        } else if (activeCell != cell || downTime != event.getDownTime()
                || !continues(event, action)) {
            cancel();
            return;
        }
        sampleTime = event.getEventTime();
        owner.getLocationOnScreen(location);
        MotionEvent local = MotionEvent.obtain(event);
        local.offsetLocation(event.getRawX() - event.getX() - location[0],
                event.getRawY() - event.getY() - location[1]);
        needsCancel = true;
        try {
            if (placement && action == MotionEvent.ACTION_MOVE && !finiteMove(local)) {
                cancel();
                return;
            }
            if (firstPair) {
                Observer exact = observer;
                View exactOwner = owner;
                boolean accepted = exact.beginPlacement(local);
                // A synchronous role callback may retire/rebind this native owner.
                if (observer != exact || owner != exactOwner || activeCell != cell || !placement
                        || downTime != event.getDownTime() || sampleTime != event.getEventTime()
                        || !cell.ownsUnderlay(exactOwner)) return;
                if (accepted && exact.permitsPlacement()) {
                    cell.cancelOwnCompanionPlacementLongPress(exactOwner);
                } else {
                    // Leave the native timer alone when the renderer did not take the pair.
                    cancel();
                }
            } else {
                Observer exact = observer;
                View exactOwner = owner;
                exact.observe(local);
                if (placement && !placementMoved && secondFinger != -1 && action == MotionEvent.ACTION_MOVE
                        && observer == exact && owner == exactOwner && activeCell == cell
                        && downTime == event.getDownTime() && sampleTime == event.getEventTime()
                        && cell.ownsUnderlay(exactOwner) && exact.permitsPlacement()) {
                    // The original locks the overlay on its first paired MOVE, not POINTER_DOWN.
                    placementMoved = true;
                }
            }
        } finally {
            local.recycle();
        }
    }

    private boolean continues(MotionEvent event, int action) {
        int count = event.getPointerCount();
        if (placement && !observer.permitsPlacement()) return false;
        if (action == MotionEvent.ACTION_POINTER_DOWN) {
            int added = event.getActionIndex();
            if (secondFinger != -1 || count != 2 || added < 0 || added > 1
                    || event.getPointerId(1 - added) != finger
                    || (!placement && !observer.permitsPlacement())) return false;
            secondFinger = event.getPointerId(added);
            placement = true;
            return true;
        }
        if (secondFinger != -1) {
            if (count != 2) return false;
            int first = event.getPointerId(0) == finger ? 0 : 1;
            if (event.getPointerId(first) != finger || event.getPointerId(1 - first) != secondFinger) {
                return false;
            }
            if (action == MotionEvent.ACTION_MOVE) return true;
            int lifted = event.getActionIndex();
            if (action != MotionEvent.ACTION_POINTER_UP || lifted < 0 || lifted > 1) return false;
            finger = event.getPointerId(1 - lifted);
            secondFinger = -1;
            return true;
        }
        if (count != 1 || event.getPointerId(0) != finger) return false;
        if (action == MotionEvent.ACTION_MOVE) return true;
        if (action != MotionEvent.ACTION_UP) return false;
        activeCell = null;
        placement = placementMoved = false;
        return true;
    }

    void cancel() {
        dispatching = null;
        handledCell = null;
        activeCell = null;
        secondFinger = -1;
        placement = placementMoved = false;
        if (needsCancel) {
            needsCancel = false;
            observer.cancel();
        }
    }

    private static boolean finiteMove(MotionEvent event) {
        int count = event.getPointerCount();
        for (int i = 0; i < count; i++) {
            if (!Float.isFinite(event.getX(i)) || !Float.isFinite(event.getY(i))) return false;
        }
        return count == 1 || count == 2 && Float.isFinite((float) Math.hypot(
                event.getX(0) - event.getX(1), event.getY(0) - event.getY(1)));
    }

    private static boolean sameFingerSample(MotionEvent original, MotionEvent cell) {
        int count = cell.getPointerCount();
        if (count < 1 || count > 2 || count != original.getPointerCount()
                || cell.getActionMasked() != original.getActionMasked()
                || cell.getActionIndex() != original.getActionIndex()
                || cell.getEventTime() != original.getEventTime()
                || cell.getDownTime() != original.getDownTime()) return false;
        for (int i = 0; i < count; i++) {
            if (cell.getToolType(i) != MotionEvent.TOOL_TYPE_FINGER
                    || original.getToolType(i) != MotionEvent.TOOL_TYPE_FINGER
                    || cell.getPointerId(i) != original.getPointerId(i)) return false;
        }
        return count == 1 || cell.getPointerId(0) != cell.getPointerId(1);
    }

    private boolean isBlank(CellLayout cell, MotionEvent event, int index) {
        float x = event.getX(index);
        float y = event.getY(index);
        if (!(x >= 0 && x < cell.getWidth() && y >= 0 && y < cell.getHeight())) return false;
        cell.pointToCellExact((int) x, (int) y, location);
        if (cell.getShortcutsAndWidgets().invertLayoutHorizontally()) {
            location[0] = cell.getCountX() - 1 - location[0];
        }
        // A widget or icon declining DOWN does not give away its occupied cell.
        return cell.getChildAt(location[0], location[1]) == null;
    }
}
