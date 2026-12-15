package com.android.launcher3;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.WindowManager;
import android.widget.Toast;

import java.io.IOException;
import java.util.concurrent.ForkJoinPool;

/** Applies only the app's Settings shell; ordinary surfaces are untouched on the default path. */
final class SettingsThemeSurface {
    private final Activity owner;
    private final View paper, toolbar;
    private final Drawable originalPaper, originalToolbar;
    private int generation;
    private boolean showingCustom, ownsSecure, reportedFailure;

    SettingsThemeSurface(Activity owner, View paper, View toolbar) {
        this.owner = owner;
        this.paper = paper;
        this.toolbar = toolbar;
        originalPaper = paper.getBackground();
        originalToolbar = toolbar.getBackground();
    }

    void refresh() {
        final int view = ++generation;
        ForkJoinPool.commonPool().execute(() -> {
            try {
                SettingsTheme.Snapshot loaded = new SettingsTheme(owner.getFilesDir()).read();
                Bitmap effect = loaded.custom()
                        ? SettingsThemeImage.blur(SettingsThemeImage.open(loaded.photo()), loaded.radius()) : null;
                owner.runOnUiThread(() -> display(view, loaded, effect));
            } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                owner.runOnUiThread(() -> showRetainedTheme(view));
            }
        });
    }

    void invalidate() {
        generation++;
    }

    private boolean owns(int view) {
        return view == generation && !owner.isDestroyed() && !owner.isFinishing()
                && paper.isAttachedToWindow();
    }

    private void showRetainedTheme(int view) {
        if (!owns(view) || reportedFailure) return;
        // Keep the last visible or default appearance. A future resume can try again.
        reportedFailure = true;
        Toast.makeText(owner, R.string.settings_theme_display_failed, Toast.LENGTH_SHORT).show();
    }

    private void display(int view, SettingsTheme.Snapshot value, Bitmap image) {
        if (!owns(view)) return;
        reportedFailure = false;
        if (value.custom()) {
            if ((owner.getWindow().getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) {
                owner.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
                ownsSecure = true;
            }
            paper.setBackground(SettingsThemeImage.paper(image, value.opacity, true));
            toolbar.setBackgroundColor(SettingsThemeImage.headingColor(value.accent()));
            showingCustom = true;
        } else if (showingCustom) {
            paper.setBackground(originalPaper);
            toolbar.setBackground(originalToolbar);
            showingCustom = false;
            if (ownsSecure) {
                owner.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_SECURE);
                ownsSecure = false;
            }
        }
    }
}
