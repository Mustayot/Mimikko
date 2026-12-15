package com.android.launcher3.folder;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.View;
import android.widget.TextView;

import com.android.launcher3.R;
import com.android.launcher3.pageindicators.PageIndicatorDots;

/** Shared visual endpoints for either of Launcher3's Workspace folder layouts. */
final class ClassicFolderAppearance {
    private final View folder;
    private final GradientDrawable shell;
    private final int surfaceColor;
    private final float cornerRadius;
    private AnimatorSet current;

    private ClassicFolderAppearance(View folder) {
        this.folder = folder;
        folder.setBackgroundResource(R.drawable.classic_open_folder_background);
        folder.setElevation(0);
        shell = (GradientDrawable) folder.getBackground();
        // Detach shared resource state before animation or endpoint capture; keep this object.
        shell.mutate();
        surfaceColor = shell.getColor().getDefaultColor();
        cornerRadius = shell.getCornerRadius();
    }

    static ClassicFolderAppearance bind(View folder, View content, TextView name,
            PageIndicatorDots indicator) {
        ClassicFolderAppearance appearance = new ClassicFolderAppearance(folder);
        int sides = dp(content, 12);
        content.setPadding(sides, dp(content, 16), sides, content.getPaddingBottom());
        name.setPaddingRelative(name.getPaddingStart(), dp(name, 4),
                name.getPaddingEnd(), dp(name, 12));
        name.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14);
        name.setTypeface(Typeface.create("sans-serif-condensed", Typeface.NORMAL));
        name.setIncludeFontPadding(false);
        name.setTextColor(Color.WHITE);
        name.setHintTextColor(Color.WHITE);
        indicator.setElevation(0);
        indicator.setDotColors(Color.WHITE, 0x34ffffff);
        return appearance;
    }

    // Keep the same drawable for the stock animators. Restore the stable folder-only
    // appearance after their listeners run, including on cancellation without a successor.
    void restoreAfter(AnimatorSet animation, Runnable restoreLabels) {
        current = animation;
        animation.addListener(new AnimatorListenerAdapter() {
            @Override public void onAnimationEnd(Animator ended) {
                if (current != ended) return;
                current = null;
                shell.setColor(surfaceColor);
                shell.setCornerRadius(cornerRadius);
                folder.invalidateOutline();
                restoreLabels.run();
            }
        });
    }

    static void restoreLabel(TextView label) {
        label.setTextColor(Color.WHITE);
    }

    private static int dp(View view, int value) {
        return Math.round(value * view.getResources().getDisplayMetrics().density);
    }
}
