package com.android.launcher3.folder;

import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.Transformation;

import com.android.launcher3.R;

import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.function.BooleanSupplier;
import java.util.function.Predicate;
import java.util.function.Supplier;

/**
 * Hides the ordinary Home underlay while a Classic folder owns the scene.
 * The draw transformation does not change native visibility, alpha or focus.
 */
final class ClassicFolderUnderlay implements ViewTreeObserver.OnPreDrawListener {
    // bi: NORMAL_REALLY_HIDDEN -> NORMAL uses config_overlayTransitionTime (legacy y).
    private static final long RETURN_DURATION_MS = 300L;
    private final IdentityHashMap<View, Animation> masks = new IdentityHashMap<>(4);
    private ViewTreeObserver observer;
    private View scene;
    private final View.OnAttachStateChangeListener sceneAttachment = new View.OnAttachStateChangeListener() {
        @Override public void onViewAttachedToWindow(View view) {}
        @Override public void onViewDetachedFromWindow(View view) {
            if (scene == view) stop();
        }
    };
    private Supplier<List<View>> currentTargets;

    private ValueAnimator opening, returning;
    private BooleanSupplier returnOwner;
    private Predicate<View> isDockOrIndicator;
    private float fraction;

    void start(View owner, View layer, Supplier<List<View>> targets,
            Predicate<View> dockOrIndicator, int duration) {
        stop();
        Object previous = layer.getTag(R.id.classic_folder_underlay_owner);
        if (previous instanceof ClassicFolderUnderlay) ((ClassicFolderUnderlay) previous).stop();
        scene = layer;
        scene.setTag(R.id.classic_folder_underlay_owner, this);
        scene.addOnAttachStateChangeListener(sceneAttachment);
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

    boolean isReturning() {
        return returning != null;
    }

    void reveal(BooleanSupplier owner) {
        if (masks.isEmpty() || !ValueAnimator.areAnimatorsEnabled() || !owner.getAsBoolean()) {
            stop();
            return;
        }
        ValueAnimator interrupted = opening;
        float openingFraction = interrupted == null ? 1f : fraction;
        opening = null;
        if (interrupted != null) interrupted.cancel();
        currentTargets = null;
        returnOwner = owner;
        fraction = 0f;

        // Keep only the exact still-owned targets and start from their last drawn alpha.
        Iterator<Map.Entry<View, Animation>> it = masks.entrySet().iterator();
        while (it.hasNext()) {
            Map.Entry<View, Animation> entry = it.next();
            View target = entry.getKey();
            if (!isVisibleTarget(target) || target.getAnimation() != entry.getValue()) {
                clearOwnMask(target, entry.getValue());
                it.remove();
                continue;
            }
            boolean dock = isDockOrIndicator.test(target);
            Animation mask = new ReturnMask(dock, remainingAlpha(openingFraction, dock));
            mask.setDuration(0L);
            mask.setFillAfter(true);
            target.startAnimation(mask);
            entry.setValue(mask);
        }
        if (masks.isEmpty()) {
            stop();
            return;
        }

        ValueAnimator clock = ValueAnimator.ofFloat(0f, 1f);
        returning = clock;
        clock.setDuration(RETURN_DURATION_MS);
        clock.setInterpolator(null);
        clock.addUpdateListener(frame -> {
            if (returning != frame) return;
            fraction = (float) frame.getAnimatedValue();
            if (fraction >= 1f) {
                returning = null;
                stop();
            } else {
                refresh();
                for (View target : masks.keySet()) target.invalidate();
            }
        });
        clock.start();
    }

    // bi/bk/z/bj: shortcuts use reverse perspective (focal length .35) then deceleration (3).
    // Workspace's hotseat/indicator ValueAnimator uses Android's default accelerate/decelerate.
    private static float remainingAlpha(float t, boolean dock) {
        if (dock) return (float) ((1 + Math.cos(Math.PI * t)) / 2);
        float f = .35f;
        float z = (1f - f / (f + 1f - t)) / (1f - f / (f + 1f));
        return (float) Math.pow(z, 6);
    }

    private final class OpeningMask extends AlphaAnimation {
        final boolean dock;
        OpeningMask(boolean dock) { super(1f, 0f); this.dock = dock; }

        @Override
        protected void applyTransformation(float ignored, Transformation transform) {
            transform.setAlpha(remainingAlpha(fraction, dock));
        }
    }

    private final class ReturnMask extends AlphaAnimation {
        final boolean dock;
        final float start;
        ReturnMask(boolean dock, float start) {
            super(start, 1f);
            this.dock = dock;
            this.start = start;
        }

        @Override
        protected void applyTransformation(float ignored, Transformation transform) {
            transform.setAlpha(1f - (1f - start) * remainingAlpha(fraction, dock));
        }
    }

    @Override
    public boolean onPreDraw() {
        refresh();
        return true;
    }

    void refresh() {
        if (isReturning()) {
            if (!returnOwner.getAsBoolean()) {
                stop();
                return;
            }
            // A return releases old masks but never claims a rebound or rival view.
            Iterator<Map.Entry<View, Animation>> it = masks.entrySet().iterator();
            while (it.hasNext()) {
                Map.Entry<View, Animation> entry = it.next();
                if (!isVisibleTarget(entry.getKey()) || entry.getKey().getAnimation() != entry.getValue()) {
                    clearOwnMask(entry.getKey(), entry.getValue());
                    it.remove();
                }
            }
            if (masks.isEmpty()) stop();
            return;
        }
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
        ValueAnimator openClock = opening, returnClock = returning;
        opening = null;
        returning = null;
        returnOwner = null;
        if (openClock != null) openClock.cancel();
        if (returnClock != null) returnClock.cancel();
        if (scene != null) {
            scene.removeOnAttachStateChangeListener(sceneAttachment);
            if (scene.getTag(R.id.classic_folder_underlay_owner) == this) {
                scene.setTag(R.id.classic_folder_underlay_owner, null);
            }
            scene = null;
        }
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
