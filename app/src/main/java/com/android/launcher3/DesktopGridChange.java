package com.android.launcher3;

import android.content.Context;
import android.graphics.Point;
import android.os.Handler;
import android.view.WindowManager;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.function.Consumer;

/** Serializes profile migration with Launcher3's existing model worker. */
final class DesktopGridChange {
    private final LauncherAppState app;
    private final Handler worker = new Handler(LauncherModel.getWorkerLooper());
    private final MainThreadExecutor main = new MainThreadExecutor();
    private volatile boolean pending;
    // Registered and notified on the main thread by attached settings rows.
    private final LinkedHashSet<Runnable> observers = new LinkedHashSet<>();

    DesktopGridChange(LauncherAppState app) {
        this.app = app;
    }

    boolean isPending() {
        return pending;
    }

    void observe(Runnable observer) {
        observers.add(observer);
    }

    void unobserve(Runnable observer) {
        observers.remove(observer);
    }

    private void notifyObservers() {
        for (Runnable observer : new ArrayList<>(observers)) observer.run();
    }

    boolean canChoose() {
        InvariantDeviceProfile current = app.getInvariantDeviceProfile();
        return !pending && current.numHotseatIcons == 5
                && current.iconSize == 54f && current.landscapeIconSize == 54f
                && current.iconTextSize == 13f && ClassicGridProfile.forSize(
                        current.numRows, current.numColumns) != null;
    }

    List<ClassicGridProfile> options() {
        WindowManager windows = (WindowManager) app.getContext().getSystemService(Context.WINDOW_SERVICE);
        if (windows == null || windows.getDefaultDisplay() == null) return Collections.emptyList();
        Point size = new Point();
        windows.getDefaultDisplay().getRealSize(size);
        return ClassicGridProfile.offered(size.x, size.y);
    }

    void apply(ClassicGridProfile chosen, Consumer<DesktopGridStore.Result> callback) {
        LauncherModel model = app.getModel();
        LauncherModel.Callbacks active = model.getCallback();
        if (!canChoose() || chosen == null
                || (active instanceof Launcher && !((Launcher) active).canChangeDesktopGrid())) {
            callback.accept(DesktopGridStore.Result.BLOCKED);
            return;
        }

        InvariantDeviceProfile source = app.getInvariantDeviceProfile();
        if (!options().contains(chosen)) {
            callback.accept(DesktopGridStore.Result.BLOCKED);
            return;
        }
        if (source.numRows == chosen.rows && source.numColumns == chosen.columns) {
            callback.accept(DesktopGridStore.Result.UNCHANGED);
            return;
        }
        InvariantDeviceProfile target = new InvariantDeviceProfile(app.getContext(), chosen.id);
        Point physical = target.desktopDisplaySize;
        if (!ClassicGridProfile.offered(physical.x, physical.y).contains(chosen)
                || source.iconBitmapSize != target.iconBitmapSize
                || source.fillResIconDpi != target.fillResIconDpi
                || source.numFolderRows != target.numFolderRows
                || source.numFolderColumns != target.numFolderColumns
                || source.numHotseatIcons != target.numHotseatIcons
                || source.getAllAppsButtonRank() != target.getAllAppsButtonRank()) {
            callback.accept(DesktopGridStore.Result.BLOCKED);
            return;
        }

        pending = true;
        notifyObservers();
        if (!worker.post(() -> {
            // No UI-thread wait on LoaderTask. Earlier placement work drains first.
            model.invalidateForDesktopGrid();
            DesktopGridStore.Result result;
            try {
                result = DesktopGridStore.open(app.getContext()).apply(source.desktopGridId,
                        source.numRows, source.numColumns, source.numHotseatIcons,
                        source.getAllAppsButtonRank(), chosen);
            } catch (RuntimeException unavailable) {
                result = DesktopGridStore.Result.BLOCKED;
            }
            // Publish only after the matching database transaction has ended, and before the
            // model worker can observe a post-change layout.
            if (result == DesktopGridStore.Result.APPLIED) app.installDesktopGrid(target);
            DesktopGridStore.Result complete = result;
            main.execute(() -> finish(complete, callback, true));
        })) {
            finish(DesktopGridStore.Result.BLOCKED, callback, false);
        }
    }

    /** A reviewed backup carries an explicit profile, not a generic preference write. */
    boolean canReviewRestore(DesktopSnapshot desired, DesktopStore.Preview prior) {
        return restoreTarget(desired, prior) != null;
    }

    private InvariantDeviceProfile restoreTarget(DesktopSnapshot desired, DesktopStore.Preview prior) {
        try {
            ClassicGridProfile chosen = ClassicGridProfile.forId(desired.gridId);
            LauncherModel.Callbacks owner = app.getModel().getCallback();
            InvariantDeviceProfile source = app.getInvariantDeviceProfile();
            if (chosen == null || prior == null || prior.gridSource != source || !canChoose()
                    || !options().contains(chosen)
                    || (owner instanceof Launcher && !((Launcher) owner).canChangeDesktopGrid())) return null;
            if (source.desktopGridId == chosen.id && source.numRows == chosen.rows
                    && source.numColumns == chosen.columns) return source;
            InvariantDeviceProfile target = new InvariantDeviceProfile(app.getContext(), chosen.id);
            Point physical = target.desktopDisplaySize;
            return target.desktopGridId == chosen.id && target.numRows == chosen.rows
                    && target.numColumns == chosen.columns
                    && ClassicGridProfile.offered(physical.x, physical.y).contains(chosen)
                    && source.iconBitmapSize == target.iconBitmapSize
                    && source.fillResIconDpi == target.fillResIconDpi
                    && source.numFolderRows == target.numFolderRows
                    && source.numFolderColumns == target.numFolderColumns
                    && source.numHotseatIcons == target.numHotseatIcons
                    && source.getAllAppsButtonRank() == target.getAllAppsButtonRank() ? target : null;
        } catch (RuntimeException unavailable) {
            return null;
        }
    }

    void restore(DesktopSnapshot desired, DesktopStore.Preview prior,
            Consumer<DesktopStore.RestoreChange> callback) {
        InvariantDeviceProfile target = restoreTarget(desired, prior);
        if (target == null) { callback.accept(null); return; }
        InvariantDeviceProfile source = prior.gridSource;
        LauncherModel model = app.getModel();
        ClassicGridProfile chosen = ClassicGridProfile.forId(desired.gridId);
        boolean changing = target != source;
        if (changing) {
            pending = true;
            notifyObservers();
        }
        if (!worker.post(() -> {
            DesktopStore.RestoreChange changed = null;
            boolean invalidated = false;
            try {
                // The source must still be live when previous native placement work drains.
                if (app.getInvariantDeviceProfile() == source && options().contains(chosen)) {
                    if (changing) {
                        model.invalidateForDesktopGrid();
                        invalidated = true;
                    }
                    changed = new DesktopStore(app.getContext()).apply(desired, prior, target);
                    if (changing) app.installDesktopGrid(target);
                }
            } catch (java.io.IOException | RuntimeException unavailable) {
                changed = null;
            }
            DesktopStore.RestoreChange receipt = changed;
            boolean didInvalidate = invalidated;
            main.execute(() -> {
                if (changing) {
                    // Use the existing pending/recreate route exactly once. A replacement
                    // Home loads all committed settings and geometry together.
                    finish(receipt == null ? DesktopGridStore.Result.BLOCKED
                            : DesktopGridStore.Result.APPLIED, ignored -> callback.accept(receipt),
                            didInvalidate);
                } else {
                    if (receipt != null && receipt != DesktopStore.RestoreChange.NO_CHANGE) {
                        model.reloadAfterDesktopRestore(receipt == DesktopStore.RestoreChange.REINFLATE);
                    }
                    callback.accept(receipt);
                }
            });
        })) {
            if (changing) finish(DesktopGridStore.Result.BLOCKED, ignored -> callback.accept(null), false);
            else callback.accept(null);
        }
    }

    private void finish(DesktopGridStore.Result result,
            Consumer<DesktopGridStore.Result> callback, boolean invalidated) {
        pending = false;
        LauncherModel model = app.getModel();
        LauncherModel.Callbacks active = model.getCallback();
        Launcher home = active instanceof Launcher ? (Launcher) active : null;
        boolean live = home == null || (!home.isFinishing() && !home.isDestroyed());
        boolean recreating = live && home != null && home.finishDeferredDesktopGridResume();
        if (invalidated && live && !recreating && result != DesktopGridStore.Result.APPLIED) {
            model.startLoaderFromBackground();
        }
        notifyObservers();
        callback.accept(result);
    }
}
