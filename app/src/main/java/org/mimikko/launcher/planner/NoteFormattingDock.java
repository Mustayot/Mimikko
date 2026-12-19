package org.mimikko.launcher.planner;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.animation.LinearInterpolator;

/** M252 formatting chrome belongs to one attached, writable native editor. */
final class NoteFormattingDock implements View.OnAttachStateChangeListener {
    private static final long MOTION_MS = 300;
    private final View root, field, dock;
    private final Runnable closeChooser;
    private ViewTreeObserver observer;
    private ViewTreeObserver.OnGlobalFocusChangeListener focusListener;
    private long observation;
    private ValueAnimator motion;
    private boolean live, requested;

    NoteFormattingDock(View root, View field, View dock, Runnable closeChooser) {
        this.root = root;
        this.field = field;
        this.dock = dock;
        this.closeChooser = closeChooser;
    }

    void start() {
        if (live) return;
        live = true;
        root.addOnAttachStateChangeListener(this);
        if (root.isAttachedToWindow()) onViewAttachedToWindow(root);
    }

    void stop() {
        if (!live) return;
        live = false;
        root.removeOnAttachStateChangeListener(this);
        unbind();
    }

    boolean actionable() {
        return live && observer != null && requested && root.isAttachedToWindow();
    }

    @Override public void onViewAttachedToWindow(View view) {
        if (!live || observer != null) return;
        observer = root.getViewTreeObserver();
        long owner = ++observation;
        focusListener = (previous, focused) -> {
            if (observation == owner) focus(focused);
        };
        observer.addOnGlobalFocusChangeListener(focusListener);
        focus(root.findFocus());
    }

    @Override public void onViewDetachedFromWindow(View view) {
        unbind();
    }

    private void focus(View focused) {
        if (!live || observer == null || !root.isAttachedToWindow()) return;
        // Buttons in the open dock are an intentional accessibility/keyboard exception to
        // field-only focus. A retired dock's child cannot make it actionable again.
        update(focused == field || (requested && insideDock(focused)));
    }

    private boolean insideDock(View child) {
        for (View cursor = child; cursor != null;) {
            if (cursor == dock) return true;
            ViewParent parent = cursor.getParent();
            cursor = parent instanceof View ? (View) parent : null;
        }
        return false;
    }

    private void unbind() {
        ViewTreeObserver previous = observer;
        observer = null;
        observation++;
        if (previous != null && previous.isAlive()) {
            previous.removeOnGlobalFocusChangeListener(focusListener);
        }
        focusListener = null;
        requested = false;
        cancelMotion();
        closeChooser.run();
        hide();
        dock.setTranslationY(0f);
    }

    private void cancelMotion() {
        ValueAnimator old = motion;
        motion = null;
        if (old != null) old.cancel();
    }

    private void update(boolean show) {
        if (requested == show) return;
        requested = show;
        cancelMotion();
        if (show) {
            dock.setVisibility(View.VISIBLE);
            dock.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_AUTO);
        } else {
            dock.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        }
        final float initialAlpha = dock.getAlpha();
        final float initialY = dock.getTranslationY();
        final float targetAlpha = show ? 1f : 0f;
        final float targetY = show ? 0f : dock.getHeight();
        if (!ValueAnimator.areAnimatorsEnabled()) {
            dock.setTranslationY(targetY);
            dock.setAlpha(targetAlpha);
            finish(show);
            return;
        }
        ValueAnimator animation = ValueAnimator.ofFloat(0f, 1f);
        motion = animation;
        animation.setDuration(MOTION_MS);
        animation.setInterpolator(new LinearInterpolator());
        animation.addUpdateListener(tick -> {
            if (motion != tick || !live || observer == null) return;
            float fraction = (float) tick.getAnimatedValue();
            dock.setAlpha(initialAlpha + (targetAlpha - initialAlpha) * fraction);
            dock.setTranslationY(initialY + (targetY - initialY) * fraction);
        });
        animation.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator ended) {
                if (motion != ended || !live || observer == null) return;
                motion = null;
                dock.setTranslationY(targetY);
                dock.setAlpha(targetAlpha);
                finish(show);
            }
        });
        animation.start();
    }

    private void finish(boolean show) {
        if (!show) {
            hide();
            closeChooser.run();
        }
    }

    private void hide() {
        dock.setAlpha(0f);
        dock.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        dock.setVisibility(View.GONE);
    }
}
