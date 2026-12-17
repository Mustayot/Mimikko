package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.AlertDialog;
import android.content.ContentProviderClient;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Toast;

import com.android.launcher3.LauncherSettings.Favorites;

import org.mimikko.launcher.HomePageChoice;

import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

/** Owns the Overview request, while the Launcher model worker owns durable removal. */
final class WorkspacePageRemoval {
    private static final long REMOVE_FADE_MS = 150;
    private static final long REMOVE_WATCHDOG_MS = 2000;
    private static volatile boolean pending;
    private final Launcher home;
    private final Handler worker = new Handler(LauncherModel.getWorkerLooper());
    private final Handler main = new Handler(Looper.getMainLooper());
    private AlertDialog prompt;
    private Retirement retirement;
    private long presentationGeneration;

    WorkspacePageRemoval(Launcher home) {
        this.home = home;
    }

    static boolean pending() {
        return pending;
    }

    void request(long screen) {
        if (prompt != null || screen <= 0 || home.removableOverviewPage() != screen) return;
        CellLayout page = home.getWorkspace().getScreenWithId(screen);
        Map<Long, WorkspacePageRemovalStore.Row> rows = snapshot(page, screen);
        if (rows == null) {
            showFailure();
            return;
        }
        if (rows.isEmpty()) {
            submit(screen, page, rows);
            return;
        }
        prompt = new AlertDialog.Builder(home)
                .setTitle(R.string.overview_remove_page_title)
                .setMessage(R.string.overview_remove_page_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.overview_remove_page, (dialog, item) -> {
                    if (prompt == dialog) submit(screen, page, rows);
                }).create();
        prompt.setOnDismissListener(dialog -> {
            if (prompt == dialog) prompt = null;
        });
        prompt.show();
    }

    void cancel() {
        ++presentationGeneration;
        if (retirement != null) retirement.finish();
        if (prompt == null) return;
        AlertDialog old = prompt;
        prompt = null;
        old.dismiss();
    }

    private void submit(long screen, CellLayout page, Map<Long, WorkspacePageRemovalStore.Row> rows) {
        if (pending || home.removableOverviewPage() != screen
                || home.getWorkspace().getScreenWithId(screen) != page
                || !rows.equals(snapshot(page, screen))) {
            showFailure();
            return;
        }

        // The workspace lock also blocks a competing Set as Home or drag in a recreated activity.
        pending = true;
        home.updateOverviewHomePage();
        Context context = home.getApplicationContext();
        HomePageChoice selected = new HomePageChoice(home.getSharedPrefs());
        long acceptedPresentation = presentationGeneration;
        if (!worker.post(() -> {
            WorkspacePageRemovalStore.Outcome outcome = remove(context, screen, selected, rows);
            home.runOnUiThread(() -> complete(screen, page, outcome, acceptedPresentation));
        })) complete(screen, page, null, acceptedPresentation);
    }

    private static WorkspacePageRemovalStore.Outcome remove(Context context, long screen,
            HomePageChoice selected, Map<Long, WorkspacePageRemovalStore.Row> rows) {
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            if (client == null || !(client.getLocalContentProvider() instanceof LauncherProvider)) {
                return null;
            }
            LauncherProvider provider = (LauncherProvider) client.getLocalContentProvider();
            provider.createDbIfNotExists();
            return new WorkspacePageRemovalStore(provider.mOpenHelper.getWritableDatabase())
                    .remove(screen, selected.preferred(), rows);
        } catch (RuntimeException unavailable) {
            return null;
        }
    }

    private void complete(long screen, CellLayout page, WorkspacePageRemovalStore.Outcome outcome,
            long acceptedPresentation) {
        if (outcome != null && presentationGeneration == acceptedPresentation && canRetire(screen, page)) {
            try {
                retirement = new Retirement(screen, page, outcome);
            } catch (RuntimeException unavailable) {
                publish(screen, page, outcome);
                return;
            }
            retirement.start();
            return;
        }
        publish(screen, page, outcome);
    }

    private boolean canRetire(long screen, CellLayout page) {
        Workspace workspace = home.getWorkspace();
        return home.getModel().getCallback() == home && !home.isFinishing() && !home.isDestroyed()
                && home.hasWindowFocus() && !home.isWorkspaceLoading()
                && workspace.getScreenWithId(screen) == page
                && workspace.getScreenIdForPageIndex(workspace.getNextPage()) == screen
                && workspace.isInOverviewMode() && !workspace.isSwitchingState()
                && !workspace.isPageInTransition() && !workspace.isTouchActive()
                && !workspace.isReordering(false) && page.isAttachedToWindow() && page.isShown();
    }

    // L3 TopMenuBar fades page content and its backing together over 150 ms. Run it only
    // after the store accepts the deletion, and only for the exact original Overview view.
    private final class Retirement implements View.OnAttachStateChangeListener {
        private final long screen;
        private final CellLayout page;
        private final WorkspacePageRemovalStore.Outcome outcome;
        private final float initialAlpha, initialBackground;
        private final ValueAnimator animation = ValueAnimator.ofFloat(0f, 1f);
        private final Runnable watchdog = this::finish;
        private float appliedAlpha, appliedBackground;
        private boolean changed;

        Retirement(long screen, CellLayout page, WorkspacePageRemovalStore.Outcome outcome) {
            this.screen = screen;
            this.page = page;
            this.outcome = outcome;
            initialAlpha = page.getAlpha();
            initialBackground = page.getBackgroundAlpha();
        }

        void start() {
            try {
                page.addOnAttachStateChangeListener(this);
                animation.setDuration(REMOVE_FADE_MS);
                animation.addUpdateListener(animator -> progress((Float) animator.getAnimatedValue()));
                animation.addListener(new AnimatorListenerAdapter() {
                    @Override public void onAnimationEnd(Animator ignored) { finish(); }
                    @Override public void onAnimationCancel(Animator ignored) { finish(); }
                });
                if (main.postDelayed(watchdog, REMOVE_WATCHDOG_MS)) animation.start();
                else finish();
            } catch (RuntimeException unavailable) {
                finish();
            }
        }

        private void progress(float fraction) {
            if (retirement != this) return;
            if (!canRetire(screen, page)) {
                finish();
                return;
            }
            if (changed && (page.getAlpha() != appliedAlpha
                    || page.getBackgroundAlpha() != appliedBackground)) {
                finish();
                return;
            }
            appliedAlpha = initialAlpha * (1f - fraction);
            appliedBackground = initialBackground * (1f - fraction);
            changed = true;
            page.setAlpha(appliedAlpha);
            page.setBackgroundAlpha(appliedBackground);
        }

        void finish() {
            if (retirement != this) return;
            retirement = null;
            try {
                main.removeCallbacks(watchdog);
                page.removeOnAttachStateChangeListener(this);
                animation.removeAllUpdateListeners();
                animation.removeAllListeners();
                animation.cancel();
                if (changed) {
                    if (page.getAlpha() == appliedAlpha) page.setAlpha(initialAlpha);
                    if (page.getBackgroundAlpha() == appliedBackground) {
                        page.setBackgroundAlpha(initialBackground);
                    }
                }
            } finally {
                publish(screen, page, outcome);
            }
        }

        @Override public void onViewAttachedToWindow(View view) {}
        @Override public void onViewDetachedFromWindow(View view) { finish(); }
    }

    private void publish(long screen, CellLayout page, WorkspacePageRemovalStore.Outcome outcome) {
        LauncherModel model = home.getModel();
        LauncherModel.Callbacks callbacks = model.getCallback();
        Launcher live = callbacks instanceof Launcher ? (Launcher) callbacks : null;
        if (live != null && (live.isFinishing() || live.isDestroyed())) live = null;
        try {
            if (outcome == null) {
                showFailure();
                return;
            }
            try {
                if (live != null) {
                    if (live == home && !live.isWorkspaceLoading()
                            && live.getWorkspace().getScreenWithId(screen) == page) {
                        live.getWorkspace().applyCommittedPageRemoval(screen, outcome.revealScreen);
                    }
                    releaseWidgets(live.getAppWidgetHost(), outcome);
                }
            } catch (RuntimeException staleView) {
                Log.w("Workspace", "Rebinding after committed page removal");
            } finally {
                model.forceReload();
            }
        } finally {
            pending = false;
            if (live != null) live.updateOverviewHomePage();
        }
    }

    private static void releaseWidgets(LauncherAppWidgetHost host, WorkspacePageRemovalStore.Outcome outcome) {
        if (outcome.widgets.isEmpty()) return;
        try {
            int[] owned = host.getAppWidgetIds();
            for (int requested : outcome.widgets) {
                for (int existing : owned) {
                    if (requested == existing) {
                        host.deleteAppWidgetId(requested);
                        break;
                    }
                }
            }
        } catch (RuntimeException unavailable) {
            // A later normal widget reconciliation may release an orphan; don't undo a committed page.
            Log.w("Workspace", "Deferred removed-page widget cleanup");
        }
    }

    private void showFailure() {
        if (!home.isFinishing() && !home.isDestroyed()) {
            Toast.makeText(home, R.string.overview_remove_page_failed, Toast.LENGTH_SHORT).show();
        }
    }

    private static Map<Long, WorkspacePageRemovalStore.Row> snapshot(CellLayout page, long screen) {
        if (page == null) return null;
        Map<Long, WorkspacePageRemovalStore.Row> rows = new LinkedHashMap<>();
        ViewGroup group = page.getShortcutsAndWidgets();
        for (int i = 0; i < group.getChildCount(); i++) {
            Object tag = group.getChildAt(i).getTag();
            if (!(tag instanceof ItemInfo)) return null;
            ItemInfo item = (ItemInfo) tag;
            if (item.container != Favorites.CONTAINER_DESKTOP || item.screenId != screen
                    || !add(rows, item)) return null;
            if (item instanceof FolderInfo) {
                for (ShortcutInfo child : ((FolderInfo) item).contents) {
                    if (child.container != item.id || !add(rows, child)) return null;
                }
            }
        }
        return Collections.unmodifiableMap(rows);
    }

    private static boolean add(Map<Long, WorkspacePageRemovalStore.Row> rows, ItemInfo item) {
        int widget = -1;
        if (item.itemType == Favorites.ITEM_TYPE_APPWIDGET) {
            if (!(item instanceof LauncherAppWidgetInfo)) return false;
            widget = ((LauncherAppWidgetInfo) item).appWidgetId;
        } else if (item instanceof LauncherAppWidgetInfo) {
            return false;
        }
        return item.id > 0 && rows.put(item.id, new WorkspacePageRemovalStore.Row(
                item.id, item.container, item.itemType, widget)) == null;
    }
}
