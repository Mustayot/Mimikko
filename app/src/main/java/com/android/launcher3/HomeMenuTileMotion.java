package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.content.Context;
import android.os.Build;
import android.provider.Settings;
import android.view.View;
import android.view.animation.PathInterpolator;
import android.support.v7.widget.GridLayoutManager;

import java.util.ArrayList;
import java.util.List;

/** Owns only the temporary alpha/Y of the currently attached new-menu tile views. */
final class HomeMenuTileMotion {
    private final ShortcutSpanGrid grid;
    private AnimatorSet active;
    private int firstTile;
    private int tileCount;
    private final List<View> animatedViews = new ArrayList<>();

    HomeMenuTileMotion(ShortcutSpanGrid grid) {
        this.grid = grid;
    }

    static boolean animationsEnabled(Context context) {
        if (Build.VERSION.SDK_INT >= 26) return ValueAnimator.areAnimatorsEnabled();
        return Settings.Global.getFloat(context.getContentResolver(), "animator_duration_scale", 1f) > 0;
    }

    boolean start(boolean opening, boolean up, int speed, Runnable finished) {
        int visible = grid.getChildCount();
        if (visible == 0 || !animationsEnabled(grid.getContext())) {
            cancel();
            return false;
        }
        // An exit can interrupt an entrance. Continue from its current pose, not alpha 1/Y 0.
        if (opening) cancel();
        else stopAnimator();
        AnimatorSet animation = new AnimatorSet();
        List<Animator> tiles = new ArrayList<>();
        int duration = HomeMenuTiming.duration(opening, speed);
        int offset = HomeMenuTiming.offset(opening, up, grid.getResources().getDisplayMetrics().density);
        firstTile = grid.firstVisible();
        tileCount = visible;
        int columns = ShortcutSelection.COLUMNS;
        PathInterpolator curve = opening ? new PathInterpolator(0, 0, .2f, 1)
                : new PathInterpolator(.4f, 0, 1, 1);
        HomeMenuTiming.Stagger stagger = new HomeMenuTiming.Stagger(duration, columns, up);
        for (int step = 0; step < visible; step++) {
            int i = up ? step : visible - 1 - step;
            View child = grid.getChildAt(i);
            float startAlpha = opening ? 0 : child.getAlpha();
            float startY = opening ? offset : child.getTranslationY();
            child.setAlpha(startAlpha);
            child.setTranslationY(startY);
            if (!animatedViews.contains(child)) animatedViews.add(child);
            ObjectAnimator tile = ObjectAnimator.ofPropertyValuesHolder(child,
                    PropertyValuesHolder.ofFloat(View.ALPHA, startAlpha, opening ? 1 : 0),
                    PropertyValuesHolder.ofFloat(View.TRANSLATION_Y, startY, opening ? 0 : offset));
            GridLayoutManager.LayoutParams slot = (GridLayoutManager.LayoutParams) child.getLayoutParams();
            tile.setStartDelay(stagger.next(slot.getSpanIndex(), slot.getSpanSize()));
            tile.setDuration(duration);
            tile.setInterpolator(curve);
            tiles.add(tile);
        }
        animation.playTogether(tiles);
        animation.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator animator) {
                if (active != animator) return;
                active = null;
                // Hide the exiting window before returning its tiles to their reusable pose.
                try {
                    finished.run();
                } finally {
                    resetViews();
                }
            }
        });
        active = animation;
        animation.start();
        return true;
    }

    boolean layoutChanged(int first, int visible) {
        return active != null && (firstTile != first || tileCount != visible);
    }

    void cancel() {
        stopAnimator();
        resetViews();
    }

    private void stopAnimator() {
        AnimatorSet previous = active;
        active = null; // Animator.cancel() also calls onAnimationEnd; invalidate first.
        if (previous != null) previous.cancel();
    }

    private void resetViews() {
        for (View child : animatedViews) {
            child.setAlpha(1);
            child.setTranslationY(0);
        }
        animatedViews.clear();
    }
}
