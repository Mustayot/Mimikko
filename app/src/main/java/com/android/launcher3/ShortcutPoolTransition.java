package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;

/** L3 mode 2/3: the departing pane moves for 200 ms, then the next arrives over 400 ms. */
final class ShortcutPoolTransition {
    private Visit active;

    boolean running() { return active != null; }

    void swap(ViewGroup from, ViewGroup to, boolean enterPool, Runnable settled) {
        cancel();
        if (!ValueAnimator.areAnimatorsEnabled() || !from.isAttachedToWindow()
                || !to.isAttachedToWindow()) {
            rest(from, View.GONE);
            rest(to, View.VISIBLE);
            settled.run();
            return;
        }

        float density = from.getResources().getDisplayMetrics().density;
        int direction = enterPool ? -1 : 1;
        float exit = direction * Math.round(50 * density);
        float entry = direction * -Math.round(80 * density);
        Visit visit = new Visit(from, to);
        active = visit;
        from.clearFocus();
        rest(from, View.VISIBLE);
        to.setTranslationY(entry);
        to.setAlpha(0);
        to.setVisibility(View.INVISIBLE);

        AnimatorSet depart = track(from, 0, exit, 1, 0, 200, true);
        AnimatorSet arrive = track(to, entry, 0, 0, 1, 400, false);
        arrive.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationStart(Animator animation) {
                if (active != visit) return;
                rest(from, View.GONE);
                to.setVisibility(View.VISIBLE);
            }
        });
        visit.motion.playSequentially(depart, arrive);
        visit.motion.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animation) {
                if (active != visit) return;
                active = null;
                visit.restoreAccessibility();
                rest(from, View.GONE);
                rest(to, View.VISIBLE);
                settled.run();
            }
        });
        visit.motion.start();
    }

    void cancel() {
        Visit prior = active;
        active = null;
        if (prior == null) return;
        prior.motion.cancel();
        prior.restoreAccessibility();
        rest(prior.from, View.VISIBLE);
        rest(prior.to, View.GONE);
    }

    private static AnimatorSet track(View view, float y1, float y2, float a1, float a2,
            long duration, boolean depart) {
        AnimatorSet result = new AnimatorSet();
        result.playTogether(ObjectAnimator.ofFloat(view, View.TRANSLATION_Y, y1, y2),
                ObjectAnimator.ofFloat(view, View.ALPHA, a1, a2));
        result.setDuration(duration);
        result.setInterpolator(depart ? new PathInterpolator(.4f, 0f, 1f, 1f)
                : new PathInterpolator(0f, 0f, .2f, 1f));
        return result;
    }

    private static void rest(View view, int visibility) {
        view.setTranslationY(0);
        view.setAlpha(1);
        view.setVisibility(visibility);
    }

    private static final class Visit {
        final ViewGroup from, to;
        final int fromAccessibility, toAccessibility, fromFocusability, toFocusability;
        final AnimatorSet motion = new AnimatorSet();

        Visit(ViewGroup from, ViewGroup to) {
            this.from = from;
            this.to = to;
            fromAccessibility = from.getImportantForAccessibility();
            toAccessibility = to.getImportantForAccessibility();
            fromFocusability = from.getDescendantFocusability();
            toFocusability = to.getDescendantFocusability();
            block(from);
            block(to);
        }

        private static void block(ViewGroup view) {
            view.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
            view.setDescendantFocusability(ViewGroup.FOCUS_BLOCK_DESCENDANTS);
        }

        void restoreAccessibility() {
            from.setImportantForAccessibility(fromAccessibility);
            to.setImportantForAccessibility(toAccessibility);
            from.setDescendantFocusability(fromFocusability);
            to.setDescendantFocusability(toFocusability);
        }
    }
}
