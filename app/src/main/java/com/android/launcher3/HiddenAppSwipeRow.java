package com.android.launcher3;

import android.animation.ValueAnimator;
import android.annotation.SuppressLint;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Bundle;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.FrameLayout;

import java.util.function.Consumer;

/** M76's physical-right action. Restoring is a separate click, never a swipe completion. */
final class HiddenAppSwipeRow extends FrameLayout {
    private final HiddenAppRowGesture gesture = new HiddenAppRowGesture();
    private final Button target;
    private final Button action;
    private final ViewConfiguration configuration;
    private final int actionWidth;
    private final Consumer<HiddenAppSwipeRow> claim;
    private boolean open;
    private boolean captured;
    private boolean rejectedTouch;
    private float offset;
    private VelocityTracker velocity;
    private ValueAnimator settle;

    @SuppressLint("RtlHardcoded") // The L3 wrapper attaches this action on the physical right.
    HiddenAppSwipeRow(Context context, CharSequence title, CharSequence description, Drawable icon,
            Consumer<HiddenAppSwipeRow> claim, Runnable activate,
            Consumer<HiddenAppSwipeRow> restore) {
        super(context);
        this.claim = claim;
        configuration = ViewConfiguration.get(context);
        actionWidth = getResources().getDimensionPixelSize(R.dimen.hidden_app_action_width);
        target = new Button(context, null, android.R.attr.borderlessButtonStyle);
        target.setText(title);
        target.setContentDescription(description);
        target.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        target.setAllCaps(false);
        target.setTextColor(0xff666666);
        target.setTextSize(14);
        float density = getResources().getDisplayMetrics().density;
        int inset = Math.round(12 * density);
        int vertical = Math.round(13 * density);
        target.setPaddingRelative(inset, vertical, inset, vertical);
        target.setMinHeight(Math.round(72 * density));
        if (icon != null) {
            int size = Math.round(46 * density);
            icon.setBounds(0, 0, size, size);
            target.setCompoundDrawablesRelative(icon, null, null, null);
            target.setCompoundDrawablePadding(Math.round(16 * density));
        }
        target.setBackground(new RippleDrawable(ColorStateList.valueOf(0x22000000),
                new ColorDrawable(Color.WHITE), null));
        target.setOnClickListener(v -> {
            if (open) close();
            else activate.run();
        });
        target.setAccessibilityDelegate(new AccessibilityDelegate() {
            @Override public void onInitializeAccessibilityNodeInfo(View host,
                    AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(host, info);
                if (!open) {
                    info.addAction(new AccessibilityNodeInfo.AccessibilityAction(
                            R.id.hidden_app_show_actions, context.getText(R.string.hidden_app_show_actions)));
                }
            }

            @Override public boolean performAccessibilityAction(View host, int id, Bundle args) {
                if (id != R.id.hidden_app_show_actions) {
                    return super.performAccessibilityAction(host, id, args);
                }
                if (open || !isAttachedToWindow()) return false;
                reveal(true);
                return true;
            }
        });
        target.setOnKeyListener((v, code, event) -> {
            if (code != KeyEvent.KEYCODE_DPAD_LEFT) return false;
            if (!open && event.getAction() == KeyEvent.ACTION_DOWN
                    && event.getRepeatCount() == 0) {
                reveal(true);
            }
            return true;
        });

        action = new Button(context);
        action.setId(View.generateViewId());
        action.setText(R.string.hidden_app_remove);
        action.setContentDescription(context.getText(R.string.hider_restore));
        action.setAllCaps(false);
        action.setPadding(0, 0, 0, 0);
        action.setTextSize(13);
        action.setTextColor(Color.WHITE);
        action.setBackgroundTintList(null);
        action.setBackground(new RippleDrawable(ColorStateList.valueOf(0x33ffffff),
                new ColorDrawable(0xffff4444), null));
        action.setOnClickListener(v -> {
            if (open && !captured && isAttachedToWindow()) restore.accept(this);
        });
        addView(action, new LayoutParams(actionWidth, LayoutParams.MATCH_PARENT, Gravity.RIGHT));
        addView(target, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT));
        target.setNextFocusRightId(action.getId());
        render(0);
    }

    boolean hasAction() {
        return open || captured;
    }

    void close() {
        captured = false;
        gesture.cancel();
        releaseVelocity();
        reveal(false);
    }

    private void reveal(boolean expose) {
        if (expose) claim.accept(this);
        open = expose;
        stopAnimation();
        float end = open ? actionWidth : 0f;
        action.setEnabled(open);
        action.setImportantForAccessibility(open
                ? IMPORTANT_FOR_ACCESSIBILITY_YES : IMPORTANT_FOR_ACCESSIBILITY_NO);
        if (offset == end) {
            render(end);
        } else {
            settle = ValueAnimator.ofFloat(offset, end);
            settle.setDuration(200);
            settle.addUpdateListener(value -> render((float) value.getAnimatedValue()));
            settle.start();
        }
    }

    private void render(float amount) {
        offset = amount;
        target.setTranslationX(-amount);
        action.setTranslationX(actionWidth - amount);
        action.setVisibility(amount > 0 ? VISIBLE : INVISIBLE);
    }

    private void stopAnimation() {
        if (settle == null) return;
        settle.cancel();
        settle = null;
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        int eventAction = event.getActionMasked();
        if (eventAction == MotionEvent.ACTION_DOWN) {
            rejectedTouch = false;
        } else if (rejectedTouch) {
            // The Button already got CANCEL; the ancestor can still take later vertical moves.
            if (eventAction == MotionEvent.ACTION_UP || eventAction == MotionEvent.ACTION_CANCEL) {
                rejectedTouch = false;
            }
            return true;
        } else if (!captured && velocity != null && event.getPointerCount() == 1) {
            int slop = configuration.getScaledTouchSlop();
            float x = event.getX();
            float y = event.getY();
            if (eventAction == MotionEvent.ACTION_MOVE) {
                if (!gesture.move(x, y, slop) && !gesture.waitingForAxis()) {
                    cancelChildTouch(event);
                    getParent().requestDisallowInterceptTouchEvent(false);
                    return true;
                }
            } else if (eventAction == MotionEvent.ACTION_UP && !gesture.allowsTap(x, y, slop)) {
                // There need not be a MOVE before an out-of-slop UP.
                cancelChildTouch(event);
                return true;
            }
        }
        return super.dispatchTouchEvent(event);
    }

    private void cancelChildTouch(MotionEvent source) {
        rejectedTouch = source.getActionMasked() != MotionEvent.ACTION_UP;
        MotionEvent cancel = MotionEvent.obtain(source);
        try {
            cancel.setAction(MotionEvent.ACTION_CANCEL);
            super.dispatchTouchEvent(cancel);
        } finally {
            cancel.recycle();
        }
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                stopAnimation();
                render(open ? actionWidth : 0);
                captured = false;
                gesture.down(event.getX(), event.getY(), open);
                releaseVelocity();
                velocity = VelocityTracker.obtain();
                velocity.addMovement(event);
                // ScrollView otherwise sees dy before this row can compare both axes.
                getParent().requestDisallowInterceptTouchEvent(true);
                return false;
            case MotionEvent.ACTION_MOVE:
                if (velocity == null || event.getPointerCount() != 1) return false;
                velocity.addMovement(event);
                if (!gesture.isDragging()) return false;
                captured = true;
                claim.accept(this);
                getParent().requestDisallowInterceptTouchEvent(true);
                render(gesture.offset(event.getX(), actionWidth));
                return true;
            case MotionEvent.ACTION_POINTER_DOWN:
                gesture.cancel();
                releaseVelocity();
                captured = true;
                return true;
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                releaseVelocity();
                gesture.cancel();
                return false;
            default:
                return false;
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (!captured) return super.onTouchEvent(event);
        if (velocity != null) velocity.addMovement(event);
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_MOVE:
                if (gesture.isDragging()) render(gesture.offset(event.getX(), actionWidth));
                break;
            case MotionEvent.ACTION_UP:
                float speed = 0f;
                if (velocity != null) {
                    velocity.computeCurrentVelocity(1000, configuration.getScaledMaximumFlingVelocity());
                    speed = velocity.getXVelocity();
                }
                boolean show = gesture.isDragging() ? gesture.release(event.getX(), speed,
                        actionWidth, configuration.getScaledMinimumFlingVelocity()) : open;
                finish(show);
                break;
            case MotionEvent.ACTION_POINTER_DOWN:
                gesture.cancel();
                releaseVelocity();
                render(open ? actionWidth : 0);
                break;
            case MotionEvent.ACTION_CANCEL:
                finish(open);
                break;
            default:
                break;
        }
        return true;
    }

    private void finish(boolean show) {
        captured = false;
        gesture.cancel();
        releaseVelocity();
        reveal(show);
    }

    private void releaseVelocity() {
        if (velocity == null) return;
        velocity.recycle();
        velocity = null;
    }

    @Override protected void onDetachedFromWindow() {
        stopAnimation();
        releaseVelocity();
        gesture.cancel();
        captured = false;
        rejectedTouch = false;
        super.onDetachedFromWindow();
    }
}
