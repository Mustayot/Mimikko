package com.android.launcher3;

import android.view.MotionEvent;
import android.view.View;
import android.widget.AbsListView;
import android.widget.ListView;

import java.util.function.BooleanSupplier;
import java.util.function.IntConsumer;

/** Old pool visits the same exact candidates in both directions, without copying the catalog. */
final class OldQuickMenuWheel {
    private final int choices;
    final boolean loops;

    OldQuickMenuWheel(int choices, boolean touchWheel) {
        this.choices = choices;
        loops = touchWheel && choices > 1;
    }

    // Bounded native adapter rather than the donor's MAX_VALUE item count. After settling
    // we silently move to the identical middle copy, leaving room for the next fling.
    int count() { return loops ? 33 * choices : choices; }

    int index(int position) {
        return position >= 0 && position < count() ? position % choices : -1;
    }

    private int middle(int index) { return 16 * choices + index; }

    @SuppressWarnings("ClickableViewAccessibility") // Observe cancellation without consuming touch.
    void attach(ListView list, View anchor, BooleanSupplier owns, IntConsumer settled) {
        if (!loops) return;
        list.setVerticalScrollBarEnabled(false);
        final class Scroll implements AbsListView.OnScrollListener {
            int line, height;
            boolean initialized, moved;
            boolean snapping, userScroll;

            boolean live() { return owns.getAsBoolean() && list.isAttachedToWindow(); }

            void position() {
                if (!live() || list.getChildCount() == 0 || list.getHeight() <= 0) return;
                int[] a = new int[2], b = new int[2];
                anchor.getLocationOnScreen(a);
                list.getLocationOnScreen(b);
                int row = Math.max(1, list.getChildAt(0).getHeight());
                int next = Math.max(list.getPaddingTop(), Math.min(a[1] - b[1],
                        list.getHeight() - list.getPaddingBottom() - row));
                // The saved slot is excluded from the pool. The donor starts at its
                // middle cycle plus indexOf(saved), i.e. the previous (last) choice.
                int keep = initialized ? index(nearest()) : choices - 1;
                initialized = true;
                height = list.getHeight();
                line = next;
                list.setSelectionFromTop(middle(Math.max(0, keep)), line - list.getPaddingTop());
            }

            int nearest() {
                int best = -1;
                float distance = Float.MAX_VALUE;
                for (int i = 0; i < list.getChildCount(); i++) {
                    View v = list.getChildAt(i);
                    float d = Math.abs(v.getTop() - line) / (float) Math.max(1, v.getHeight());
                    if (d < distance) {
                        distance = d;
                        best = list.getFirstVisiblePosition() + i;
                    }
                }
                return best;
            }

            @Override public void onScroll(AbsListView view, int first, int visible, int total) {
                if (!live()) return;
                if (!initialized || height != list.getHeight()) {
                    userScroll = false;
                    list.post(() -> {
                        if (!initialized || height != list.getHeight()) position();
                    });
                    return;
                }
                for (int i = 0; i < list.getChildCount(); i++) {
                    View v = list.getChildAt(i);
                    float d = Math.abs(v.getTop() - line) / (float) Math.max(1, v.getHeight());
                    v.setAlpha(1f - .8f * Math.min(1f, d));
                }
            }

            @Override public void onScrollStateChanged(AbsListView view, int next) {
                if (next != SCROLL_STATE_IDLE) {
                    if (next == SCROLL_STATE_TOUCH_SCROLL) {
                        snapping = false;
                        userScroll = initialized && height == list.getHeight() && live()
                                && list.hasWindowFocus();
                    }
                    moved = true;
                    return;
                }
                boolean pick = userScroll;
                userScroll = false;
                if (!moved || !live() || !initialized || height != list.getHeight()) return;
                moved = false;
                int at = nearest();
                if (index(at) < 0) return;
                View row = list.getChildAt(at - list.getFirstVisiblePosition());
                int delta = row.getTop() - line;
                if (!snapping && delta != 0 && at != 0 && at != count() - 1) {
                    snapping = true;
                    list.smoothScrollBy(delta, 120);
                } else {
                    // A clipped edge or a rounded smooth-scroll must not start a retry loop.
                    snapping = false;
                    if (delta != 0 || at != middle(index(at))) {
                        list.setSelectionFromTop(middle(index(at)), line - list.getPaddingTop());
                    }
                }
                // The donor applies only an off-line settled choice, after requesting
                // its snap, without waiting for the animation or closing the editor.
                if (pick && delta != 0 && live() && height == list.getHeight()
                        && list.hasWindowFocus()) settled.accept(index(at));
            }
        }
        Scroll scroll = new Scroll();
        list.setOnScrollListener(scroll);
        list.setOnTouchListener((view, event) -> {
            if (event.getActionMasked() == MotionEvent.ACTION_CANCEL) scroll.userScroll = false;
            return false;
        });
    }
}
