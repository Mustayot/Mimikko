package org.mimikko.launcher.planner;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.content.Context;
import android.os.Bundle;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;

import com.android.launcher3.R;

import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Retains the live row and switch; the gesture exposes Delete but never performs it. */
final class RosterTaskRow extends FrameLayout {
    private final View front, content;
    private final ImageButton remove;
    private final int slop, minimumFling, maximumFling;
    private VelocityTracker velocity;
    private ValueAnimator settling;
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
        ViewConfiguration input = ViewConfiguration.get(context);
        slop = input.getScaledTouchSlop();
        minimumFling = input.getScaledMinimumFlingVelocity();
        maximumFling = input.getScaledMaximumFlingVelocity();

        remove = new ImageButton(context);
        remove.setImageResource(R.drawable.roster_delete_glyph);
        remove.setImageTintList(null);
        remove.setScaleType(ImageView.ScaleType.CENTER);
        remove.setContentDescription(context.getString(R.string.roster_delete_task, label));
        remove.setPadding(0, 0, 0, 0);
        remove.setBackgroundColor(0xfff7657c); // g9 → q3 → c_
        int rail = Math.round(48 * getResources().getDisplayMetrics().density);
        remove.setOnClickListener(v -> {
            if (!current() || !open || captured || settling != null) return;
            close();
            confirmRemove.run();
        });
        addView(remove, new LayoutParams(rail, LayoutParams.MATCH_PARENT, Gravity.RIGHT));
        addView(front, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));

        content.setOnClickListener(v -> {
            if (!current()) return;
            if (open || settling != null) close();
            else edit.run();
        });
        content.setOnLongClickListener(v -> {
            if (!current()) return false;
            swallowed |= tracking;
            tracking = false;
            clearVelocity();
            setOpen(!open);
            return true;
        });
        content.setOnKeyListener((view, code, event) -> {
            if (!current() || code != (open ? KeyEvent.KEYCODE_DPAD_RIGHT : KeyEvent.KEYCODE_DPAD_LEFT)) {
                return false;
            }
            if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) setOpen(!open);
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
        return open || captured || settling != null;
    }

    void close() {
        swallowed |= captured;
        if (captured) allowParentScroll(true);
        captured = tracking = false;
        gesture.cancel();
        clearVelocity();
        setOpen(false);
    }

    private void setOpen(boolean show) {
        settle(show, false);
    }

    private void settle(boolean show, boolean animate) {
        stopSettling();
        open = show;
        if (open) claim.accept(this);
        else if (remove.hasFocus() && current()) content.requestFocus();
        float target = open ? remove.getWidth() : 0f;
        float start = -front.getTranslationX();
        int duration = RosterRowGesture.settleMillis(target - start, remove.getWidth());
        if (!animate || !ValueAnimator.areAnimatorsEnabled() || duration == 0) {
            render(target);
            return;
        }
        ValueAnimator slide = ValueAnimator.ofFloat(start, target);
        settling = slide;
        render(start);
        slide.setDuration(duration);
        slide.setInterpolator(RosterRowGesture::settleProgress);
        slide.addUpdateListener(animation -> {
            if (settling == animation && current()) render((float) animation.getAnimatedValue());
        });
        slide.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                if (settling != animation) return;
                settling = null;
                if (current()) render(target);
            }
        });
        slide.start();
    }

    private void stopSettling() {
        ValueAnimator old = settling;
        settling = null;
        if (old != null) old.cancel();
    }

    private void clearVelocity() {
        if (velocity != null) velocity.recycle();
        velocity = null;
    }

    private void render(float offset) {
        front.setTranslationX(-offset);
        // PullOut, not LayDown: the 48dp tray travels alongside the foreground.
        remove.setTranslationX(remove.getWidth() - offset);
        remove.setVisibility(open || offset > 0 ? VISIBLE : INVISIBLE);
        boolean actionable = open && !captured && settling == null;
        remove.setEnabled(actionable);
        remove.setImportantForAccessibility(actionable
                ? IMPORTANT_FOR_ACCESSIBILITY_YES : IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            clearVelocity();
            if (settling != null) {
                // Do not retarget a tap when the tray changes position under this DOWN.
                stopSettling();
                render(open ? remove.getWidth() : 0f);
                swallowed = true;
                return true;
            }
            captured = swallowed = false;
            float x = event.getX() - front.getTranslationX();
            float y = event.getY();
            // Neither the expanded action nor the live switch belongs to the row's swipe.
            tracking = current() && x >= content.getLeft() && x < content.getRight()
                    && y >= content.getTop() && y < content.getBottom();
            if (tracking) {
                gesture.start(event.getX(), y, open);
                velocity = VelocityTracker.obtain();
                velocity.addMovement(event);
            }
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
            clearVelocity();
            swallowed = action != MotionEvent.ACTION_UP && action != MotionEvent.ACTION_CANCEL;
            render(open ? remove.getWidth() : 0f);
            allowParentScroll(true);
            return true;
        }
        if (velocity != null) velocity.addMovement(event);
        if (action == MotionEvent.ACTION_MOVE) {
            RosterRowGesture.Axis axis = gesture.move(event.getX(), event.getY(), slop);
            if (axis == RosterRowGesture.Axis.WAIT) return super.dispatchTouchEvent(event);
            if (!captured) cancelChild(event);
            if (axis == RosterRowGesture.Axis.OTHER) {
                tracking = false;
                clearVelocity();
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
            float release = 0f;
            if (captured && velocity != null) {
                velocity.computeCurrentVelocity(1000, maximumFling);
                release = velocity.getXVelocity();
            }
            clearVelocity();
            if (captured) {
                captured = false;
                render(gesture.offset(event.getX(), remove.getWidth()));
                settle(gesture.settle(event.getX(), remove.getWidth(), release, minimumFling), true);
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
        if (!captured && settling == null) render(open ? remove.getWidth() : 0f);
    }

    @Override protected void onDetachedFromWindow() {
        close();
        super.onDetachedFromWindow();
    }
}
