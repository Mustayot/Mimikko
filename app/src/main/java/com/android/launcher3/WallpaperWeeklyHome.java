package com.android.launcher3;

import android.app.Activity;
import android.app.Application;
import android.app.KeyguardManager;
import android.os.Bundle;
import android.view.View;
import android.view.ViewTreeObserver;

import java.io.IOException;
import java.time.Instant;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/** Owns M234 foreground wallpaper automation on one resumed, settled Home. */
final class WallpaperWeeklyHome implements Application.ActivityLifecycleCallbacks,
        View.OnAttachStateChangeListener {
    private static final ThreadPoolExecutor IO = new ThreadPoolExecutor(1, 1, 15,
            TimeUnit.SECONDS, new ArrayBlockingQueue<>(1));
    static {
        IO.allowCoreThreadTimeOut(true);
    }

    private final Launcher home;
    private final Application application;
    private final WallpaperSlotStore files;
    private View frame;
    private ViewTreeObserver tree;
    private boolean resumed;
    private Visit visit, rotation;
    final WallpaperPageTurn pageTurn = new WallpaperPageTurn(this::retireRotation);
    private long lastTurn = -1;

    private static final class Visit {
        private volatile boolean retired;

        void revoke() { retired = true; }

        void check() throws IOException {
            if (retired) throw new WallpaperSlotStore.Interrupted();
        }
    }

    private final ViewTreeObserver.OnPreDrawListener draw = () -> {
        checkHome();
        return true;
    };
    private final ViewTreeObserver.OnWindowFocusChangeListener focus = focused -> {
        if (focused) checkHome();
        else retire();
    };

    WallpaperWeeklyHome(Launcher home) {
        this.home = home;
        application = home.getApplication();
        files = new WallpaperSlotStore(home.getNoBackupFilesDir().toPath());
        application.registerActivityLifecycleCallbacks(this);
    }

    void mount(View next) {
        if (frame != next) {
            unmount();
            frame = next;
            frame.addOnAttachStateChangeListener(this);
        }
        if (frame.isAttachedToWindow()) attachObserver();
        checkHome();
    }

    private void attachObserver() {
        if (tree != null && tree.isAlive()) return;
        tree = frame.getViewTreeObserver();
        tree.addOnPreDrawListener(draw);
        tree.addOnWindowFocusChangeListener(focus);
    }

    private void detachObserver() {
        if (tree != null && tree.isAlive()) {
            tree.removeOnPreDrawListener(draw);
            tree.removeOnWindowFocusChangeListener(focus);
        }
        tree = null;
    }

    private void unmount() {
        retire();
        detachObserver();
        if (frame != null) frame.removeOnAttachStateChangeListener(this);
        frame = null;
    }

    @Override public void onViewAttachedToWindow(View view) {
        if (view != frame) return;
        attachObserver();
        checkHome();
    }

    @Override public void onViewDetachedFromWindow(View view) {
        if (view != frame) return;
        retire();
        detachObserver();
    }

    private boolean eligible() {
        return resumed && frame != null && frame.isAttachedToWindow() && frame.isShown()
                && frame.hasWindowFocus() && !home.isDestroyed() && !home.isFinishing()
                && home.canOpenHomeMenu();
    }

    private void checkHome() {
        if (!eligible()) {
            // A physical snap temporarily makes Home unsettled. Keep its
            // pending page identity, but revoke any already queued activity.
            retireVisits();
            return;
        }
        if (visit != null) return;
        Visit next = new Visit();
        visit = next;
        try {
            IO.execute(() -> checkWeekly(next));
        } catch (RejectedExecutionException busy) {
            // No piling up stale checks and no retry storm on the current Home visit.
        }
    }

    private void checkWeekly(Visit owner) {
        try {
            owner.check();
            files.applyWeekly(Instant::now, () -> requireUnlocked(owner),
                    (jpeg, fence) -> WallpaperSlotsPlatform.applyHome(application, jpeg, fence));
        } catch (IOException | RuntimeException unavailable) {
            // Empty, denied, stale or interrupted is never treated as accepted.
        }
    }

    void settledPageTurn(long now) {
        if (!eligible() || (lastTurn >= 0 && now - lastTurn < 500)) return;
        lastTurn = now;
        retireRotation();
        Visit next = new Visit();
        rotation = next;
        try {
            IO.execute(() -> checkRotating(next));
        } catch (RejectedExecutionException busy) {
            // Do not retain a waiting turn that might run on another page.
            next.revoke();
            rotation = null;
        }
    }

    private void checkRotating(Visit owner) {
        try {
            owner.check();
            files.applyRotating(() -> requireUnlocked(owner),
                    (jpeg, fence) -> WallpaperSlotsPlatform.applyHome(application, jpeg, fence));
        } catch (IOException | RuntimeException unavailable) {
            // Empty, denied, stale or interrupted is never treated as accepted.
        }
    }

    private void requireUnlocked(Visit owner) throws IOException {
        owner.check();
        KeyguardManager lock = application.getSystemService(KeyguardManager.class);
        if (lock == null || lock.isKeyguardLocked() || lock.isDeviceLocked()) {
            throw new WallpaperSlotStore.Interrupted();
        }
        // The system lock query can block; the owner may have retired meanwhile.
        owner.check();
    }

    private void retireRotation() {
        if (rotation != null) rotation.revoke();
        rotation = null;
    }

    private void retireVisits() {
        if (visit != null) visit.revoke();
        visit = null;
        retireRotation();
    }

    void retire() {
        pageTurn.cancel();
        retireVisits();
    }

    @Override public void onActivityResumed(Activity activity) {
        if (activity != home) return;
        resumed = true;
        checkHome();
    }

    @Override public void onActivityPaused(Activity activity) {
        if (activity != home) return;
        resumed = false;
        retire();
    }

    @Override public void onActivityDestroyed(Activity activity) {
        if (activity != home) return;
        resumed = false;
        unmount();
        application.unregisterActivityLifecycleCallbacks(this);
    }

    @Override public void onActivityCreated(Activity activity, Bundle saved) { }
    @Override public void onActivityStarted(Activity activity) { }
    @Override public void onActivityStopped(Activity activity) { onActivityPaused(activity); }
    @Override public void onActivitySaveInstanceState(Activity activity, Bundle outgoing) { }
}
