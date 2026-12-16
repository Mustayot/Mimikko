package org.mimikko.launcher;

import android.view.LayoutInflater;
import android.view.View;
import android.view.animation.AlphaAnimation;
import android.view.animation.Animation;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.RotateAnimation;
import android.view.animation.ScaleAnimation;
import android.widget.FrameLayout;

import com.android.launcher3.R;

/** L3 StarLayout.adJ/adK and a(ImageView,float,long); coordinates in the original pixel space. */
final class GuideSky {
    private static final int X = 3277;
    private static final int Y = 5185;
    private static final float[] RADIUS = {
            3708.5f, 3850.5f, 4094.5f, 4390.5f, 4443f, 4578f, 4825.5f,
            4974.5f, 5178f, 5258f, 5303.5f, 5480f, 5687f
    };
    private static final int[] SECONDS = {8, 12, 10, 10, 8, 8, 14, 14, 12, 12, 14, 10, 10};
    private static final int DELAYED = (1 << 1) | (1 << 3) | (1 << 5) | (1 << 7) | (1 << 8) | (1 << 11);

    private final View scene;
    private final View background;
    private final FrameLayout trails;
    private final Runnable secondWave = () -> startWave(true);
    private final Runnable hide = this::clear;
    private boolean running;

    GuideSky(FrameLayout parent) {
        FrameLayout sky = (FrameLayout) LayoutInflater.from(parent.getContext())
                .inflate(R.layout.shell_stars, parent, false);
        scene = sky;
        scene.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        parent.addView(scene);
        background = sky.getChildAt(0);
        trails = (FrameLayout) sky.getChildAt(1);
        clear();
        fade(background, true);
    }

    void page(GuidePresenter.Page page) {
        boolean zoom = page != GuidePresenter.Page.WELCOME && page != GuidePresenter.Page.LAST;
        if (running == zoom) return;
        running = zoom;
        trails.removeCallbacks(secondWave);
        trails.removeCallbacks(hide);
        float from = zoom ? 1f : 2f;
        float to = zoom ? 2f : 1f;
        ScaleAnimation scale = new ScaleAnimation(from, to, from, to,
                Animation.RELATIVE_TO_SELF, .5f, Animation.RELATIVE_TO_SELF, .5f);
        scale.setDuration(GuideWelcome.FADE_MS);
        scale.setInterpolator(new DecelerateInterpolator());
        scale.setFillAfter(true);
        background.startAnimation(scale);
        if (zoom) {
            clear();
            trails.setVisibility(View.VISIBLE);
            startWave(false);
            trails.postDelayed(secondWave, 5000);
        } else {
            trails.postDelayed(hide, GuideWelcome.FADE_MS);
        }
        fade(trails, zoom);
    }

    private static void fade(View view, boolean show) {
        AlphaAnimation alpha = new AlphaAnimation(show ? 0f : 1f, show ? 1f : 0f);
        alpha.setDuration(GuideWelcome.FADE_MS);
        view.startAnimation(alpha);
    }

    private void startWave(boolean delayed) {
        for (int i = 0; i < RADIUS.length; i++) {
            if (((DELAYED & (1 << i)) != 0) != delayed) continue;
            View star = trails.getChildAt(i);
            star.setVisibility(View.VISIBLE);
            // Width/height are fixed px in layout/is, even before a restored first layout.
            star.setX(X - star.getLayoutParams().width / 2);
            star.setY(Y - RADIUS[i] - star.getLayoutParams().height / 2);
            RotateAnimation spin = new RotateAnimation(300f, 360f, X, Y);
            spin.setInterpolator(new LinearInterpolator());
            spin.setFillAfter(true);
            spin.setRepeatCount(Animation.INFINITE);
            spin.setDuration(1000L * SECONDS[i]);
            star.startAnimation(spin);
        }
    }

    private void clear() {
        trails.clearAnimation();
        trails.setVisibility(View.INVISIBLE);
        for (int i = 0; i < trails.getChildCount(); i++) {
            View star = trails.getChildAt(i);
            star.clearAnimation();
            star.setVisibility(View.INVISIBLE);
        }
    }

    void close() {
        trails.removeCallbacks(secondWave);
        trails.removeCallbacks(hide);
        clear();
        background.clearAnimation();
        scene.setVisibility(View.GONE);
    }
}
