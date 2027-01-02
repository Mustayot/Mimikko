package com.android.launcher3;

import android.app.Activity;
import android.graphics.Bitmap;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Toast;

import java.io.IOException;
import java.util.concurrent.ForkJoinPool;
import java.util.function.Consumer;

/** Revision-bound private paint for Settings and its supported app-owned windows. */
final class SettingsThemeSurface {
    interface Chrome {
        int heading(int accent);
        void color(int accent);
        void reset();
    }
    private final Window window;
    private final Chrome chrome;
    private final boolean keepWindowSecure;
    private final Activity owner;
    private final View paper, toolbar;
    private final SettingsTheme store;
    private final Handler main = new Handler(Looper.getMainLooper());
    private Drawable basePaper, baseToolbar, ownedPaper, ownedToolbar;
    private Runnable change;
    private Consumer<Boolean> backgroundChanged;
    private int generation;
    private long paintedRevision = -1L, requestedRevision;
    private boolean resumed, loading, ownsSecure, reportedFailure;
    private final View.OnAttachStateChangeListener attachment = new View.OnAttachStateChangeListener() {
        @Override public void onViewAttachedToWindow(View view) { bindVisible(); }
        @Override public void onViewDetachedFromWindow(View view) { retireVisible(); }
    };

    SettingsThemeSurface(Activity owner, View paper, View toolbar) {
        this(owner, owner.getWindow(), paper, toolbar, null);
    }

    SettingsThemeSurface(Activity owner, Window window, View paper, View toolbar, Chrome chrome) {
        this(owner, window, paper, toolbar, chrome, false);
    }

    static SettingsThemeSurface forPrivateBackground(Activity owner, View paper, View toolbar) {
        // Once private pixels have been submitted, leaving the window secure also protects
        // its last buffer while Android draws the restored Default background.
        return forPrivateBackground(owner, owner.getWindow(), paper, toolbar, null);
    }

    static SettingsThemeSurface forPrivateBackground(Activity owner, Window window, View paper,
            View toolbar, Chrome chrome) {
        return new SettingsThemeSurface(owner, window, paper, toolbar, chrome, true);
    }

    private SettingsThemeSurface(Activity owner, Window window, View paper, View toolbar,
            Chrome chrome, boolean keepWindowSecure) {
        this.window = window;
        this.keepWindowSecure = keepWindowSecure;
        this.chrome = chrome;
        this.owner = owner;
        this.paper = paper;
        this.toolbar = toolbar;
        store = new SettingsTheme(owner.getFilesDir());
        paper.addOnAttachStateChangeListener(attachment);
        toolbar.addOnAttachStateChangeListener(attachment);
    }

    /** Observe only the background owned by this window, never its source or bytes. */
    void onBackgroundChanged(Consumer<Boolean> listener) {
        backgroundChanged = listener;
        listener.accept(ownedPaper != null && paper.getBackground() == ownedPaper);
    }

    void resume() {
        resumed = true;
        bindVisible();
    }

    private void bindVisible() {
        if (!resumed || owner.isDestroyed() || owner.isFinishing()
                || !paper.isAttachedToWindow() || !toolbar.isAttachedToWindow()
                || (keepWindowSecure && !paper.hasWindowFocus())) return;
        if (change == null) {
            Runnable visit = new Runnable() {
                @Override public void run() {
                    if (change == this) refresh();
                }
            };
            change = visit;
            // Store writes may finish on a worker. Never change Android views from the observer.
            store.observe(() -> main.post(visit));
        }
        refresh();
    }

    void refresh() {
        if (change == null || owner.isDestroyed() || owner.isFinishing()) return;
        long revision = store.revision();
        // This method also runs in the panel's positive acknowledgement before its
        // selector updates. Withdraw old private pixels now, not after worker decode.
        if (paintedRevision >= 0 && paintedRevision != revision) clearOwnedTheme();
        if (loading && requestedRevision == revision) return;
        loading = true;
        requestedRevision = revision;
        final int view = ++generation;
        ForkJoinPool.commonPool().execute(() -> {
            try {
                SettingsTheme.Read current = store.inspectForDisplay();
                SettingsTheme.Snapshot loaded = current.snapshot;
                Bitmap effect = loaded.custom()
                        ? SettingsThemeImage.blur(SettingsThemeImage.open(loaded.photo()), loaded.radius()) : null;
                store.requireCurrent(current);
                owner.runOnUiThread(() -> {
                    if (!owns(view)) return;
                    loading = false;
                    if (!store.publish(current, () -> display(current.revision(), loaded, effect))) refresh();
                });
            } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                owner.runOnUiThread(() -> {
                    if (!owns(view)) return;
                    loading = false;
                    if (requestedRevision != store.revision()) refresh();
                    else showRetainedTheme();
                });
            }
        });
    }

    void invalidate() {
        resumed = false;
        retireVisible();
    }

    void close() {
        invalidate();
        backgroundChanged = null;
        paper.removeOnAttachStateChangeListener(attachment);
        toolbar.removeOnAttachStateChangeListener(attachment);
    }

    private void retireVisible() {
        Runnable retired = change;
        change = null;
        if (retired != null) {
            store.unobserve();
            main.removeCallbacks(retired);
        }
        generation++;
        loading = false;
        clearOwnedTheme();
    }

    private boolean owns(int view) {
        return change != null && view == generation && !owner.isDestroyed() && !owner.isFinishing()
                && paper.isAttachedToWindow() && toolbar.isAttachedToWindow()
                && (!keepWindowSecure || paper.hasWindowFocus());
    }

    private void showRetainedTheme() {
        if (reportedFailure) return;
        reportedFailure = true;
        Toast.makeText(owner, R.string.settings_theme_display_failed, Toast.LENGTH_SHORT).show();
    }

    private void display(long revision, SettingsTheme.Snapshot value, Bitmap image) {
        reportedFailure = false;
        if (value.custom()) {
            if ((window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) {
                if (chrome != null && !keepWindowSecure) { clearOwnedTheme(); return; } // Roster never owns this flag.
                try {
                    window.addFlags(WindowManager.LayoutParams.FLAG_SECURE);
                } catch (RuntimeException refused) {
                    clearOwnedTheme();
                    showRetainedTheme();
                    return;
                }
                if ((window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) {
                    clearOwnedTheme();
                    showRetainedTheme();
                    return;
                }
                ownsSecure = !keepWindowSecure;
            }
            // Don't mutate the original toolbar ColorDrawable when applying the accent.
            if (ownedPaper == null || paper.getBackground() != ownedPaper) basePaper = paper.getBackground();
            if (ownedToolbar == null || toolbar.getBackground() != ownedToolbar) baseToolbar = toolbar.getBackground();
            ownedPaper = SettingsThemeImage.paper(image, value.opacity, true);
            ownedToolbar = new ColorDrawable(chrome == null ? SettingsThemeImage.headingColor(value.accent())
                    : chrome.heading(value.accent()));
            if (chrome != null) chrome.color(value.accent());
            boolean wasVisible = paintedRevision >= 0;
            paper.setBackground(ownedPaper);
            toolbar.setBackground(ownedToolbar);
            paintedRevision = revision;
            if (!wasVisible && backgroundChanged != null) backgroundChanged.accept(true);
        } else {
            clearOwnedTheme();
        }
    }

    private void clearOwnedTheme() {
        boolean wasVisible = paintedRevision >= 0;
        if (chrome != null && ownedPaper != null) chrome.reset();
        if (ownedPaper != null && paper.getBackground() == ownedPaper) paper.setBackground(basePaper);
        if (ownedToolbar != null && toolbar.getBackground() == ownedToolbar) toolbar.setBackground(baseToolbar);
        ownedPaper = ownedToolbar = basePaper = baseToolbar = null;
        paintedRevision = -1L;
        if (ownsSecure) {
            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE);
            ownsSecure = false;
        }
        if (wasVisible && backgroundChanged != null) backgroundChanged.accept(false);
    }
}
