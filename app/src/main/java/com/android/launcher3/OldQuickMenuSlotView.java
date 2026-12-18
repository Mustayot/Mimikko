package com.android.launcher3;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Color;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.ViewConfiguration;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.TextView;

import java.util.function.Consumer;

/** One physical-right Old quick-menu action; releasing a swipe never invokes it. */
final class OldQuickMenuSlotView extends FrameLayout {
    private final OldQuickMenuReveal swipe = new OldQuickMenuReveal();
    private final TextView entry;
    private final Button replace;
    private final Consumer<OldQuickMenuSlotView> onRevealed;
    private final int revealWidth, slop;
    private boolean grabbed, revealed, canReveal, dropTouch;

    @SuppressLint("RtlHardcoded") // The donor opens on the physical right in both layouts.
    OldQuickMenuSlotView(Context context, TextView entry, Button replace,
            Consumer<OldQuickMenuSlotView> onRevealed) {
        super(context);
        this.entry = entry;
        this.replace = replace;
        this.onRevealed = onRevealed;
        slop = ViewConfiguration.get(context).getScaledTouchSlop();
        revealWidth = dp(context.getResources().getConfiguration().fontScale > 1.2f ? 72 : 48);
        setClipChildren(true);
        setMinimumHeight(dp(72));

        LayoutParams item = new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.WRAP_CONTENT);
        // A reserved physical-right gutter leaves the same explicit action available without swiping.
        item.rightMargin = revealWidth;
        addView(entry, item);
        replace.setAllCaps(false);
        replace.setTextSize(12);
        replace.setTextColor(Color.WHITE);
        replace.setMinWidth(0);
        replace.setMinimumWidth(0);
        replace.setMinHeight(revealWidth);
        replace.setPadding(0, 0, 0, 0);
        addView(replace, new LayoutParams(revealWidth, LayoutParams.MATCH_PARENT, Gravity.RIGHT));
    }

    @Override protected void onMeasure(int width, int height) {
        int available = MeasureSpec.getMode(width) == MeasureSpec.UNSPECIFIED
                ? dp(248) : MeasureSpec.getSize(width);
        super.onMeasure(MeasureSpec.makeMeasureSpec(Math.min(available, dp(248)), MeasureSpec.EXACTLY),
                height);
    }

    void resetReveal() {
        swipe.cancel();
        grabbed = false;
        revealed = false;
        entry.setTranslationX(0);
        replace.setSelected(false);
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            dropTouch = false;
            canReveal = !revealed && event.getX() < getWidth() - revealWidth;
            swipe.down(event.getPointerId(0), event.getX(), event.getY());
        } else if (dropTouch) {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                dropTouch = false;
            }
            return true;
        } else if (action != MotionEvent.ACTION_CANCEL) {
            int owner = event.findPointerIndex(swipe.pointer());
            // The last sample can pass slop even if no MOVE did. Only a MOVE
            // can acquire a reveal; an uncaptured UP can only retire the child press.
            boolean mayCapture = action == MotionEvent.ACTION_MOVE && canReveal;
            boolean rejectedDrag = (action == MotionEvent.ACTION_MOVE || action == MotionEvent.ACTION_UP)
                    && !grabbed && owner >= 0
                    && swipe.rejectsTap(event.getX(owner), event.getY(owner), slop, mayCapture);
            if (event.getPointerCount() > 1 || rejectedDrag) {
                // Retire the real child press before discarding the tail. Merely
                // cancelling the reveal recognizer would leave the Button's tap alive.
                MotionEvent cancel = MotionEvent.obtain(event);
                cancel.setAction(MotionEvent.ACTION_CANCEL);
                try {
                    super.dispatchTouchEvent(cancel);
                } finally {
                    cancel.recycle();
                    resetReveal();
                    dropTouch = action != MotionEvent.ACTION_UP;
                }
                return true;
            }
        }
        try {
            return super.dispatchTouchEvent(event);
        } finally {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) swipe.cancel();
        }
    }

    @Override public boolean onInterceptTouchEvent(MotionEvent event) {
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_MOVE:
                int index = event.findPointerIndex(swipe.pointer());
                if (canReveal && index >= 0 && swipe.move(event.getX(index), event.getY(index), slop)) {
                    grabbed = true;
                    getParent().requestDisallowInterceptTouchEvent(true);
                    entry.setTranslationX(-swipe.distance(event.getX(index), revealWidth));
                    return true;
                }
                return false;
            case MotionEvent.ACTION_CANCEL:
                swipe.cancel();
                return false;
            default:
                return false;
        }
    }

    @Override public boolean onTouchEvent(MotionEvent event) {
        if (!grabbed) return super.onTouchEvent(event);
        int index = event.findPointerIndex(swipe.pointer());
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_CANCEL || action == MotionEvent.ACTION_POINTER_DOWN
                || index < 0 || !isAttachedToWindow()) {
            resetReveal();
            return true;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            entry.setTranslationX(-swipe.distance(event.getX(index), revealWidth));
        } else if (action == MotionEvent.ACTION_UP) {
            boolean open = swipe.release(event.getX(index), event.getY(index),
                    Math.max(slop, revealWidth * .5f));
            grabbed = false;
            if (open) {
                revealed = true;
                entry.setTranslationX(-revealWidth);
                replace.setSelected(true);
                onRevealed.accept(this);
            } else {
                resetReveal();
            }
        }
        return true;
    }

    @Override protected void onDetachedFromWindow() {
        resetReveal();
        super.onDetachedFromWindow();
    }

    private int dp(int amount) {
        return Math.round(amount * getResources().getDisplayMetrics().density);
    }
}
