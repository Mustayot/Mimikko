package com.android.launcher3.folder;

import android.view.View;
import android.view.ViewTreeObserver;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;

import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.function.Supplier;

/**
 * Hides the ordinary Home underlay while a Classic folder owns the scene.
 * The draw transformation does not change native visibility, alpha or focus.
 */
final class ClassicFolderUnderlay implements ViewTreeObserver.OnPreDrawListener {
    private final IdentityHashMap<View, Animation> masks = new IdentityHashMap<>(4);
    private ViewTreeObserver observer;
    private Supplier<List<View>> currentTargets;

    void start(View owner, Supplier<List<View>> targets) {
        stop();
        observer = owner.getViewTreeObserver();
        currentTargets = targets;
        observer.addOnPreDrawListener(this);
        refresh();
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
                    || view.getAnimation() != entry.getValue()) {
                clearOwnMask(view, entry.getValue());
                it.remove();
            }
        }
        for (View view : targets) {
            // No nulls or rival view animations are owned by the folder.
            if (!isVisibleTarget(view) || view.getAnimation() != null) continue;
            AlphaAnimation mask = new AlphaAnimation(0f, 0f);
            mask.setDuration(0);
            mask.setFillAfter(true);
            view.startAnimation(mask);
            masks.put(view, mask);
        }
    }

    void stop() {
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
