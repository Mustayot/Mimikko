package com.android.launcher3.folder;

import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.Transformation;

import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.function.Predicate;
import java.util.function.Supplier;

/**
 * Hides the ordinary Home underlay while a Classic folder owns the scene.
 * The draw transformation does not change native visibility, alpha or focus.
 */
final class ClassicFolderUnderlay implements ViewTreeObserver.OnPreDrawListener {
    private final IdentityHashMap<View, Animation> masks = new IdentityHashMap<>(4);
    private ViewTreeObserver observer;
    private Supplier<List<View>> currentTargets;

    private ValueAnimator opening;
    private Predicate<View> isDockOrIndicator;
    private float fraction;

    void start(View owner, Supplier<List<View>> targets, Predicate<View> dockOrIndicator, int duration) {
        stop();
        isDockOrIndicator = dockOrIndicator;
        fraction = 0f;
        final ValueAnimator clock = ValueAnimator.ofFloat(0f, 1f);
        opening = clock;
        clock.setDuration(duration);
        clock.setInterpolator(null); // Linear clock; each drawing channel has its own source curve.
        clock.addUpdateListener(frame -> {
            if (opening != frame) return;
            fraction = (float) frame.getAnimatedValue();
            if (fraction >= 1f) {
                opening = null;
                refresh(); // Swap only this owner's moving masks for the existing settled mask.
            } else {
                for (View target : masks.keySet()) target.invalidate();
            }
        });
        observer = owner.getViewTreeObserver();
        currentTargets = targets;
        observer.addOnPreDrawListener(this);
        refresh();
        clock.start();
    }

    // bi/bk/z/bj: shortcuts use reverse perspective (focal length .35) then deceleration (3).
    // Workspace's hotseat/indicator ValueAnimator uses Android's default accelerate/decelerate.
    private final class OpeningMask extends AlphaAnimation {
        final boolean dock;
        OpeningMask(boolean dock) { super(1f, 0f); this.dock = dock; }

        @Override
        protected void applyTransformation(float ignored, Transformation transform) {
            float t = fraction;
            float f = .35f;
            float z = (1f - f / (f + 1f - t)) / (1f - f / (f + 1f));
            transform.setAlpha(dock ? (float) ((1 + Math.cos(Math.PI * t)) / 2)
                    : (float) Math.pow(z, 6));
        }
    }

    @Override
    public boolean onPreDraw() {
        refresh();
        return true;
    }

    void refresh() {
        if (currentTargets == null) return;
        List<View> targets = currentTargets.get();
        Iterator<Map.Entry<View, Animation>> it = masks.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry<View, Animation> entry = it.next();
            View view = entry.getKey();
            if (!targets.contains(view) || !isVisibleTarget(view)
                    || view.getAnimation() != entry.getValue()
                    || (opening == null && entry.getValue() instanceof OpeningMask)) {
                clearOwnMask(view, entry.getValue());
                it.remove();
            }
        }
        for (View view : targets) {
            // No nulls or rival view animations are owned by the folder.
            if (!isVisibleTarget(view) || view.getAnimation() != null) continue;
            Animation mask = opening == null ? new AlphaAnimation(0f, 0f)
                    : new OpeningMask(isDockOrIndicator.test(view));
            mask.setDuration(0);
            mask.setFillAfter(true);
            view.startAnimation(mask);
            masks.put(view, mask);
        }
    }

    void stop() {
        ValueAnimator clock = opening;
        opening = null;
        if (clock != null) clock.cancel();
        isDockOrIndicator = null;
        if (observer != null && observer.isAlive()) observer.removeOnPreDrawListener(this);
        observer = null;
        currentTargets = null;
        for (Map.Entry<View, Animation> entry : masks.entrySet()) {
            clearOwnMask(entry.getKey(), entry.getValue());
        }
        masks.clear();
    }

    private static boolean isVisibleTarget(View view) {
        return view != null && view.isAttachedToWindow() && view.getVisibility() == View.VISIBLE;
    }

    private static void clearOwnMask(View view, Animation mask) {
        if (view.getAnimation() == mask) {
            view.clearAnimation();
            view.invalidate();
        }
    }
}
