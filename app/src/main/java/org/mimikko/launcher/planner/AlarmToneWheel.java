package org.mimikko.launcher.planner;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.os.Bundle;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Scroller;

import java.util.function.BiConsumer;

final class AlarmToneWheel extends View {
    private static final int VISIBLE_ROWS = 5;
    private static final int NO_POINTER = -1;
    private static final int SNAP_MS = 240;
    private final String[] labels;
    private final TextPaint ink = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private final BiConsumer<Integer, Boolean> change;
    private final Scroller scroller;
    private final int slop, minVelocity, maxVelocity;
    private VelocityTracker velocity;
    private int selection, pointer = NO_POINTER, snapRows;
    private float down, offset;
    private boolean dragging, snapping;

    AlarmToneWheel(Context context, String[] labels, int initial, BiConsumer<Integer, Boolean> change) {
        super(context);
        this.labels = labels.clone();
        selection = initial;
        this.change = change;
        scroller = new Scroller(context);
        ViewConfiguration configuration = ViewConfiguration.get(context);
        slop = configuration.getScaledTouchSlop();
        minVelocity = configuration.getScaledMinimumFlingVelocity();
        maxVelocity = configuration.getScaledMaximumFlingVelocity();
        setFocusable(true);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_YES);
        ink.setTextAlign(Paint.Align.CENTER);
    }

    int selection() { return selection; }
    boolean settled() { return pointer == NO_POINTER && !snapping; }
    void updateAction() { change.accept(selection(), settled()); }

    private int anchor() { return Math.max(selection, 0); }
    private float rowHeight() { return getHeight() / (float) VISIBLE_ROWS; }
    private int wrap(int row) { return AlarmToneWheelState.wrap(row, labels.length); }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float row = rowHeight();
        float width = getWidth() - 2f * getResources().getDisplayMetrics().density * 16f;
        if (row <= 0 || width <= 0) return;
        ink.setTextSize(Math.min(15f * getResources().getDisplayMetrics().scaledDensity, row * .76f));
        float center = getHeight() / 2f;
        int near = Math.round(-offset / row);
        float baseline = -(ink.ascent() + ink.descent()) / 2f;
        for (int i = near - 3; i <= near + 3; i++) {
            float y = center + i * row + offset;
            if (y + row / 2f <= 0 || y - row / 2f >= getHeight()) continue;
            float emphasis = 1f - Math.min(1f, Math.abs(y - center) / center);
            ink.setColor(Math.abs(y - center) < row / 2f ? 0xff536d8a : Color.DKGRAY);
            ink.setAlpha(Math.round(255f * emphasis));
            CharSequence label = TextUtils.ellipsize(labels[wrap(anchor() + i)], ink, width, TextUtils.TruncateAt.END);
            canvas.drawText(label, 0, label.length(), getWidth() / 2f, y + baseline, ink);
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                if (!isEnabled() || rowHeight() <= 0 || !Float.isFinite(event.getY())) return false;
                stopMotion();
                pointer = event.getPointerId(0);
                down = event.getY();
                velocity = VelocityTracker.obtain();
                velocity.addMovement(event);
                if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                updateAction();
                return true;
            case MotionEvent.ACTION_MOVE:
                if (pointer == NO_POINTER) return true;
                int index = event.findPointerIndex(pointer);
                if (index < 0 || !Float.isFinite(event.getY(index))) {
                    stopMotion();
                    return true;
                }
                float delta = event.getY(index) - down;
                if (dragging || Math.abs(delta) > slop) {
                    dragging = true;
                    float limit = rowHeight() * labels.length;
                    offset = Math.max(-limit, Math.min(limit, delta));
                    velocity.addMovement(event);
                    invalidate();
                }
                return true;
            case MotionEvent.ACTION_UP:
                if (pointer != NO_POINTER && event.getPointerId(event.getActionIndex()) == pointer) {
                    release(event);
                } else stopMotion();
                return true;
            case MotionEvent.ACTION_POINTER_DOWN:
            case MotionEvent.ACTION_CANCEL:
                stopMotion();
                return true;
            default:
                return true;
        }
    }

    private void release(MotionEvent event) {
        float row = rowHeight();
        float y = event.getY();
        if (!Float.isFinite(y) || (!dragging && (y < 0 || y >= getHeight()))) {
            stopMotion();
            return;
        }
        int rows;
        if (dragging) {
            velocity.addMovement(event);
            velocity.computeCurrentVelocity(1000, maxVelocity);
            int speed = (int) velocity.getYVelocity(pointer);
            float ending = offset;
            if (Math.abs(speed) > minVelocity) {
                int limit = Math.round(row * labels.length);
                scroller.fling(0, Math.round(offset), 0, speed, 0, 0, -limit, limit);
                ending = scroller.getFinalY();
                scroller.forceFinished(true);
            }
            rows = -AlarmToneWheelState.roundRows(ending, row, labels.length);
        } else {
            rows = AlarmToneWheelState.roundRows(y - getHeight() / 2f, row, VISIBLE_ROWS / 2);
            performClick();
        }
        endPointer();
        int start = Math.round(offset);
        int end = Math.round(-rows * row);
        if (start == end) {
            select(rows);
            return;
        }
        snapping = true;
        snapRows = rows;
        scroller.startScroll(0, start, 0, end - start, SNAP_MS);
        updateAction();
        postInvalidateOnAnimation();
    }

    @Override public void computeScroll() {
        if (!snapping || !isAttachedToWindow()) return;
        if (scroller.computeScrollOffset() && !scroller.isFinished()) {
            offset = scroller.getCurrY();
            postInvalidateOnAnimation();
        } else {
            snapping = false;
            select(snapRows);
        }
    }

    @Override public boolean performClick() {
        super.performClick();
        return true;
    }

    private void select(int rows) {
        int old = selection;
        selection = wrap(anchor() + rows);
        offset = 0;
        updateAction();
        invalidate();
        if (selection != old) sendAccessibilityEvent(AccessibilityEvent.TYPE_VIEW_SELECTED);
    }

    private void endPointer() {
        pointer = NO_POINTER;
        dragging = false;
        if (velocity != null) {
            velocity.recycle();
            velocity = null;
        }
        if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
    }

    private void stopMotion() {
        endPointer();
        scroller.forceFinished(true);
        snapping = false;
        offset = 0;
        updateAction();
        invalidate();
    }

    @Override protected void onDetachedFromWindow() {
        stopMotion();
        super.onDetachedFromWindow();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (!focused) stopMotion();
    }

    @Override protected void onSizeChanged(int w, int h, int oldw, int oldh) {
        super.onSizeChanged(w, h, oldw, oldh);
        stopMotion();
    }

    private boolean step(int direction) {
        if (!isEnabled() || !isAttachedToWindow()) return false;
        stopMotion();
        select(direction);
        return true;
    }

    @Override public boolean onKeyDown(int key, KeyEvent event) {
        if (key == KeyEvent.KEYCODE_DPAD_UP) return step(-1);
        if (key == KeyEvent.KEYCODE_DPAD_DOWN) return step(1);
        return super.onKeyDown(key, event);
    }

    @Override public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo node) {
        super.onInitializeAccessibilityNodeInfo(node);
        node.setClassName(android.widget.NumberPicker.class.getName());
        if (selection >= 0) node.setText(labels[selection]);
        else node.setContentDescription(getResources().getText(com.android.launcher3.R.string.schedule_tone_unavailable));
        node.setScrollable(true);
        node.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
        node.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
    }

    @Override public boolean performAccessibilityAction(int action, Bundle arguments) {
        if (action == AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD.getId()) return step(1);
        if (action == AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD.getId()) return step(-1);
        return super.performAccessibilityAction(action, arguments);
    }
}
