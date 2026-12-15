package org.mimikko.launcher.planner;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Color;
import android.os.Bundle;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.FrameLayout;

import com.android.launcher3.R;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Retains the live row and switch; the gesture exposes Delete but never performs it. */
final class RosterTaskRow extends FrameLayout {
    private final View front, content;
    private final Button remove;
    private final int slop;
    private final RosterRowGesture gesture = new RosterRowGesture();
    private final BooleanSupplier owned;
    private final Consumer<RosterTaskRow> claim;
    private boolean open, tracking, captured, swallowed;

    @SuppressLint("RtlHardcoded") // g9 has no drag-edge override; the L3 widget defaults to physical Right.
    RosterTaskRow(Context context, View front, CharSequence label, BooleanSupplier owned,
            Consumer<RosterTaskRow> claim, Runnable edit, Runnable confirmRemove) {
        super(context);
        this.front = front;
        this.owned = owned;
        this.claim = claim;
        content = front.findViewById(R.id.roster_content);
        slop = ViewConfiguration.get(context).getScaledTouchSlop();

        remove = new Button(context);
        remove.setText(R.string.plan_delete);
        remove.setContentDescription(context.getString(R.string.roster_delete_task, label));
        remove.setTextColor(Color.WHITE);
        remove.setAllCaps(false);
        int inset = Math.round(8 * getResources().getDisplayMetrics().density);
        remove.setPadding(inset, 0, inset, 0);
        remove.setMinWidth(Math.round(48 * getResources().getDisplayMetrics().density));
        remove.setBackgroundColor(0xffb52b36);
        remove.setOnClickListener(v -> {
            if (!current() || !open || captured) return;
            close();
            confirmRemove.run();
        });
        addView(remove, new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.MATCH_PARENT, Gravity.RIGHT));
        addView(front, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

        content.setOnClickListener(v -> {
            if (!current()) return;
            if (open) close();
            else edit.run();
        });
        content.setOnLongClickListener(v -> {
            if (!current()) return false;
            swallowed |= tracking;
            tracking = false;
            setOpen(!open);
            return true;
        });
        content.setOnKeyListener((view, code, event) -> {
            if (code != KeyEvent.KEYCODE_DPAD_LEFT || open || !current()) return false;
            if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) setOpen(true);
            return true;
        });
        content.setAccessibilityDelegate(new AccessibilityDelegate() {
            @Override public void onInitializeAccessibilityNodeInfo(View host, AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(host, info);
                info.setClassName(Button.class.getName());
                info.addAction(new AccessibilityNodeInfo.AccessibilityAction(open
                        ? AccessibilityNodeInfo.ACTION_COLLAPSE : AccessibilityNodeInfo.ACTION_EXPAND,
                        context.getText(open ? R.string.roster_hide_actions : R.string.roster_show_actions)));
            }

            @Override public boolean performAccessibilityAction(View host, int id, Bundle args) {
                if (current() && id == (open ? AccessibilityNodeInfo.ACTION_COLLAPSE
                        : AccessibilityNodeInfo.ACTION_EXPAND)) {
                    setOpen(!open);
                    return true;
                }
                return super.performAccessibilityAction(host, id, args);
            }
        });
        render(0f);
    }

    private boolean current() {
        return owned.getAsBoolean() && isAttachedToWindow();
    }

    boolean hasActions() {
        return open || captured;
    }

    void close() {
        swallowed |= captured;
        if (captured) allowParentScroll(true);
        captured = tracking = false;
        gesture.cancel();
        setOpen(false);
    }

    private void setOpen(boolean show) {
        open = show;
        if (open) claim.accept(this);
        else if (remove.hasFocus() && current()) content.requestFocus();
        render(open ? remove.getWidth() : 0f);
    }

    private void render(float offset) {
        front.setTranslationX(-offset);
        remove.setVisibility(open || offset > 0 ? VISIBLE : INVISIBLE);
        remove.setEnabled(open && !captured);
        remove.setImportantForAccessibility(open && !captured
                ? IMPORTANT_FOR_ACCESSIBILITY_YES : IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            captured = swallowed = false;
            float x = event.getX() - front.getTranslationX();
            float y = event.getY();
            // Neither the expanded action nor the live switch belongs to the row's swipe.
            tracking = current() && x >= content.getLeft() && x < content.getRight()
                    && y >= content.getTop() && y < content.getBottom();
            if (tracking) gesture.start(event.getX(), y, open);
            return super.dispatchTouchEvent(event);
        }
        if (swallowed) {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) swallowed = false;
            return true;
        }
        if (!tracking) return super.dispatchTouchEvent(event);
        if (action == MotionEvent.ACTION_CANCEL || event.getPointerCount() != 1
                || action == MotionEvent.ACTION_POINTER_DOWN || !current()) {
            if (!captured) cancelChild(event);
            captured = tracking = false;
            gesture.cancel();
            swallowed = action != MotionEvent.ACTION_UP && action != MotionEvent.ACTION_CANCEL;
            render(open ? remove.getWidth() : 0f);
            allowParentScroll(true);
            return true;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            RosterRowGesture.Axis axis = gesture.move(event.getX(), event.getY(), slop);
            if (axis == RosterRowGesture.Axis.WAIT) return super.dispatchTouchEvent(event);
            if (!captured) cancelChild(event);
            if (axis == RosterRowGesture.Axis.OTHER) {
                tracking = false;
                swallowed = true;
                allowParentScroll(true);
                return true;
            }
            if (!captured) claim.accept(this);
            captured = true;
            allowParentScroll(false);
            render(gesture.offset(event.getX(), remove.getWidth()));
            return true;
        }
        if (action == MotionEvent.ACTION_UP) {
            tracking = false;
            if (captured) {
                captured = false;
                setOpen(gesture.settle(event.getX(), remove.getWidth()));
                allowParentScroll(true);
                return true;
            }
            if (!gesture.tap(event.getX(), event.getY(), slop)) {
                cancelChild(event);
                return true;
            }
        }
        return super.dispatchTouchEvent(event);
    }

    private void allowParentScroll(boolean allow) {
        ViewParent parent = getParent();
        if (parent != null) parent.requestDisallowInterceptTouchEvent(!allow);
    }

    private void cancelChild(MotionEvent from) {
        MotionEvent cancel = MotionEvent.obtain(from);
        try {
            cancel.setAction(MotionEvent.ACTION_CANCEL);
            super.dispatchTouchEvent(cancel);
        } finally {
            cancel.recycle();
        }
    }

    @Override protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
        super.onLayout(changed, left, top, right, bottom);
        if (!captured) render(open ? remove.getWidth() : 0f);
    }

    @Override protected void onDetachedFromWindow() {
        close();
        super.onDetachedFromWindow();
    }
}
