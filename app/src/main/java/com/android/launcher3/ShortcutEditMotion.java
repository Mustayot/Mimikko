package com.android.launcher3;

import android.animation.ValueAnimator;
import android.support.v7.widget.RecyclerView;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;

import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.function.BooleanSupplier;

/** New Quick Menu's mode-2 motion; targets never own a click, drag or preference write here. */
final class ShortcutEditMotion implements View.OnAttachStateChangeListener {
    private final RecyclerView grid;
    private final View hint;
    private final BooleanSupplier editing;
    private final Map<View, Animation> owned = new IdentityHashMap<>();
    private final ViewTreeObserver.OnPreDrawListener frame = this::draw;
    private final ViewTreeObserver.OnWindowFocusChangeListener focus = focused -> {
        if (!focused) suspend();
    };
    private ViewTreeObserver observer;
    private boolean closed;

    ShortcutEditMotion(RecyclerView grid, View hint, BooleanSupplier editing) {
        this.grid = grid;
        this.hint = hint;
        this.editing = editing;
        grid.addOnAttachStateChangeListener(this);
        if (grid.isAttachedToWindow()) onViewAttachedToWindow(grid);
    }

    private boolean draw() {
        if (closed || observer == null || !grid.isLaidOut() || !visible(grid)
                || !editing.getAsBoolean() || !ValueAnimator.areAnimatorsEnabled()) {
            suspend();
            return true;
        }
        Iterator<Map.Entry<View, Animation>> entries = owned.entrySet().iterator();
        while (entries.hasNext()) {
            Map.Entry<View, Animation> entry = entries.next();
            View target = entry.getKey();
            Animation animation = entry.getValue();
            if (target.getAnimation() != animation || !eligible(target)) {
                entries.remove();
                clear(target, animation);
            }
        }
        start(hint);
        for (int i = 0; i < grid.getChildCount(); i++) start(grid.getChildAt(i));
        return true;
    }

    private static boolean visible(View target) {
        return target.isAttachedToWindow() && target.isShown() && target.hasWindowFocus();
    }

    private boolean eligible(View target) {
        return visible(target) && (target == hint || (target instanceof ShortcutTileView
                && target.getParent() == grid
                && grid.getChildAdapterPosition(target) != RecyclerView.NO_POSITION));
    }

    private void start(View target) {
        if (owned.containsKey(target) || target.getAnimation() != null || !eligible(target)) return;
        Animation animation = AnimationUtils.loadAnimation(target.getContext(), R.anim.shortcut_edit_shake);
        owned.put(target, animation);
        target.startAnimation(animation);
    }

    private static void clear(View target, Animation animation) {
        if (target.getAnimation() == animation) target.clearAnimation();
    }

    void suspend() {
        owned.forEach(ShortcutEditMotion::clear);
        owned.clear();
    }

    void close() {
        if (closed) return;
        closed = true;
        grid.removeOnAttachStateChangeListener(this);
        onViewDetachedFromWindow(grid);
    }

    @Override public void onViewAttachedToWindow(View view) {
        if (closed || observer != null) return;
        observer = view.getViewTreeObserver();
        observer.addOnPreDrawListener(frame);
        observer.addOnWindowFocusChangeListener(focus);
    }

    @Override public void onViewDetachedFromWindow(View view) {
        if (observer != null && observer.isAlive()) {
            observer.removeOnPreDrawListener(frame);
            observer.removeOnWindowFocusChangeListener(focus);
        }
        observer = null;
        suspend();
    }
}
