package com.android.launcher3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ObjectAnimator;
import android.animation.PropertyValuesHolder;
import android.animation.ValueAnimator;
import android.app.AlertDialog;
import android.content.ContentProviderClient;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.Toast;

import com.android.launcher3.LauncherSettings.Favorites;

import org.mimikko.launcher.HomePageChoice;

import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.function.BooleanSupplier;

/** Owns the Overview request, while the Launcher model worker owns durable removal. */
final class WorkspacePageRemoval {
    private static final long REMOVE_FADE_MS = 150;
    private static volatile long pendingScreen = -1L;
    private final Launcher home;
    private final Handler worker = new Handler(LauncherModel.getWorkerLooper());
    private final Handler ui = new Handler(Looper.getMainLooper());
    private AlertDialog prompt;
    private Object presentationVisit = new Object();
    private ExitFade fading;

    WorkspacePageRemoval(Launcher home) {
        this.home = home;
    }

    static boolean pending() {
        return pendingScreen > 0;
    }

    static boolean ownsPendingScreen(long screen) {
        return screen > 0 && screen == pendingScreen;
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
        AlertDialog offered = new AlertDialog.Builder(home)
                .setTitle(R.string.overview_remove_page_title)
                .setMessage(R.string.overview_remove_page_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.overview_remove_page, null)
                .create();
        prompt = offered;
        offered.setOnDismissListener(dialog -> {
            if (prompt == offered) prompt = null;
        });
        offered.show();
        Button cancel = offered.getButton(AlertDialog.BUTTON_NEGATIVE);
        Button confirm = offered.getButton(AlertDialog.BUTTON_POSITIVE);
        // Do not leave confirmation behind AlertController's queued callback and dismissal.
        // Both controls retire this exact prompt before returning from the current input.
        cancel.setOnClickListener(view -> dismissOwnedPrompt(offered, view));
        confirm.setOnClickListener(view -> {
            if (dismissOwnedPrompt(offered, view)) submit(screen, page, rows);
        });
    }

    private boolean dismissOwnedPrompt(AlertDialog offered, View control) {
        Window window = offered.getWindow();
        if (prompt != offered || !offered.isShowing() || window == null
                || !control.isAttachedToWindow() || !control.isShown() || !control.hasWindowFocus()
                || control.getRootView() != window.getDecorView()) return false;
        prompt = null;
        offered.dismiss();
        return true;
    }

    void cancel() {
        // A worker can outlive this visit even when no fade has started yet.
        presentationVisit = new Object();
        if (fading != null) fading.finish(true);
        if (prompt == null) return;
        AlertDialog old = prompt;
        prompt = null;
        old.dismiss();
    }

    private void submit(long screen, CellLayout page, Map<Long, WorkspacePageRemovalStore.Row> rows) {
        if (pending() || home.removableOverviewPage() != screen
                || home.getWorkspace().getScreenWithId(screen) != page
                || !rows.equals(snapshot(page, screen))) {
            showFailure();
            return;
        }

        Object submittedVisit = presentationVisit;
        // The workspace lock also blocks a competing Set as Home or drag in a recreated activity.
        pendingScreen = screen;
        home.updateOverviewHomePage();
        Context context = home.getApplicationContext();
        HomePageChoice selected = new HomePageChoice(home.getSharedPrefs());
        LauncherModel model = home.getModel();
        CompanionTopologyRuntime.Binding topology = home.companionBindOwner();
        if (!worker.post(() -> {
            WorkspacePageRemovalStore.Outcome outcome = remove(context, screen, selected, rows, topology);
            if (outcome != null && topology != null) topology.retire();
            boolean retained = topology == null && outcome != null && WorkspaceRemovalModel.apply(
                    model, home, context, screen, rows, outcome.previousOrder);
            home.runOnUiThread(() -> presentCommittedRemoval(
                    screen, page, rows, outcome, submittedVisit, retained));
        })) complete(screen, page, rows, null, false, null);
    }

    private static WorkspacePageRemovalStore.Outcome remove(Context context, long screen,
            HomePageChoice selected, Map<Long, WorkspacePageRemovalStore.Row> rows,
            CompanionTopologyRuntime.Binding topology) {
        try (ContentProviderClient client = context.getContentResolver()
                .acquireContentProviderClient(LauncherProvider.AUTHORITY)) {
            if (client == null || !(client.getLocalContentProvider() instanceof LauncherProvider)) {
                return null;
            }
            LauncherProvider provider = (LauncherProvider) client.getLocalContentProvider();
            provider.createDbIfNotExists();
            android.database.sqlite.SQLiteDatabase db = provider.mOpenHelper.getWritableDatabase();
            return new WorkspacePageRemovalStore(db, CompanionTopologyRuntime.removalFence(db, topology))
                    .remove(screen, topology == null ? selected.preferred() : topology.defaultHome(), rows);
        } catch (RuntimeException unavailable) {
            return null;
        }
    }

    private void presentCommittedRemoval(long screen, CellLayout page,
            Map<Long, WorkspacePageRemovalStore.Row> rows,
            WorkspacePageRemovalStore.Outcome outcome, Object submittedVisit, boolean retained) {
        if (outcome == null || !retained || submittedVisit != presentationVisit
                || !canFade(screen, page) || !rows.equals(snapshot(page, screen))
                || !ValueAnimator.areAnimatorsEnabled()) {
            complete(screen, page, rows, outcome, retained, null);
            return;
        }
        // Donor TopMenuBar fades both properties before detaching the view. Our transaction
        // must already be durable; a visual callback never decides whether to delete data.
        ExitFade exit = new ExitFade(screen, page, rows, outcome, submittedVisit);
        fading = exit;
        exit.start();
    }

    private boolean canFade(long screen, CellLayout page) {
        Workspace workspace = home.getWorkspace();
        return home.getModel().getCallback() == home
                && !home.isFinishing() && !home.isDestroyed() && !home.isWorkspaceLoading()
                && home.hasWindowFocus() && workspace.isInOverviewMode() && !workspace.isSwitchingState()
                && workspace.getScreenIdForPageIndex(workspace.getNextPage()) == screen
                && workspace.getScreenWithId(screen) == page && page.getParent() == workspace
                && page.isAttachedToWindow() && page.isShown() && page.getWindowVisibility() == View.VISIBLE;
    }

    private final class ExitFade extends AnimatorListenerAdapter
            implements View.OnAttachStateChangeListener {
        private final long screen;
        private final CellLayout page;
        private final Map<Long, WorkspacePageRemovalStore.Row> rows;
        private final WorkspacePageRemovalStore.Outcome outcome;
        private final Object visit;
        private ObjectAnimator animation;

        ExitFade(long screen, CellLayout page, Map<Long, WorkspacePageRemovalStore.Row> rows,
                WorkspacePageRemovalStore.Outcome outcome, Object visit) {
            this.screen = screen;
            this.page = page;
            this.rows = rows;
            this.outcome = outcome;
            this.visit = visit;
        }

        void start() {
            try {
                page.addOnAttachStateChangeListener(this);
                animation = ObjectAnimator.ofPropertyValuesHolder(page,
                        PropertyValuesHolder.ofFloat("alpha", 0f),
                        PropertyValuesHolder.ofFloat("backgroundAlpha", 0f));
                animation.setDuration(REMOVE_FADE_MS);
                animation.addListener(this);
                animation.addUpdateListener(frame -> {
                    if (fading == this && !canFade(screen, page)) finish(true);
                });
                animation.start();
            } catch (RuntimeException unavailable) {
                finish(true);
            }
        }

        @Override public void onAnimationEnd(Animator animator) { finish(false); }
        @Override public void onViewAttachedToWindow(View view) {}
        @Override public void onViewDetachedFromWindow(View view) { finish(true); }

        void finish(boolean interrupted) {
            if (fading != this) return;
            fading = null;
            page.removeOnAttachStateChangeListener(this);
            if (animation != null) {
                animation.removeAllListeners();
                animation.removeAllUpdateListeners();
                if (interrupted) animation.cancel();
            }
            // Detach may arrive from inside a Workspace rebind. Publish after that stack exits.
            BooleanSupplier stillVisiting = () -> visit == presentationVisit && canContinueTravel();
            Runnable publish = () -> complete(screen, page, rows, outcome, true,
                    !interrupted && stillVisiting.getAsBoolean() && canTravel(screen, page)
                            ? stillVisiting : null);
            if (!ui.post(publish)) publish.run();
        }
    }

    private boolean canContinueTravel() {
        Workspace workspace = home.getWorkspace();
        return home.getModel().getCallback() == home && !home.isFinishing() && !home.isDestroyed()
                && !home.isWorkspaceLoading() && home.hasWindowFocus() && workspace.isInOverviewMode()
                && !workspace.isSwitchingState() && !workspace.isReordering(false)
                && ValueAnimator.areAnimatorsEnabled();
    }

    private boolean canTravel(long screen, CellLayout page) {
        Workspace workspace = home.getWorkspace();
        return canFade(screen, page) && !workspace.isPageInTransition()
                && workspace.getCurrentPage() == workspace.getNextPage();
    }

    private void complete(long screen, CellLayout page, Map<Long, WorkspacePageRemovalStore.Row> rows,
            WorkspacePageRemovalStore.Outcome outcome, boolean retained, BooleanSupplier travel) {
        LauncherModel model = home.getModel();
        LauncherModel.Callbacks callbacks = model.getCallback();
        Launcher live = callbacks instanceof Launcher ? (Launcher) callbacks : null;
        if (live != null && (live.isFinishing() || live.isDestroyed())) live = null;
        try {
            if (outcome == null) {
                showFailure();
                return;
            }
            boolean published = false;
            try {
                if (live != null) {
                    if (retained && live == home && model.isModelLoaded() && !live.isWorkspaceLoading()
                            && live.getWorkspace().getScreenWithId(screen) == page
                            && page.getParent() == live.getWorkspace() && page.isAttachedToWindow()
                            && rows.equals(snapshot(page, screen))) {
                        published = detachPageViews(screen, page, outcome.revealScreen, travel);
                    }
                }
            } catch (RuntimeException staleView) {
                Log.w("Workspace", "Rebinding after committed page removal");
            } finally {
                try {
                    if (live != null) releaseWidgets(live.getAppWidgetHost(), outcome);
                } finally {
                    if (!published) model.forceReload();
                }
            }
        } finally {
            pendingScreen = -1L;
            if (live != null) live.updateOverviewHomePage();
        }
    }

    private boolean detachPageViews(long screen, CellLayout page, long reveal, BooleanSupplier travel) {
        ViewGroup group = page.getShortcutsAndWidgets();
        // Native item teardown removes only this page's folder listeners and drop targets.
        // The transaction already removed the rows; do not send another write.
        while (group.getChildCount() > 0) {
            int before = group.getChildCount();
            View item = group.getChildAt(before - 1);
            if (!home.removeItem(item, (ItemInfo) item.getTag(), false)
                    || group.getChildCount() != before - 1) return false;
        }
        Workspace workspace = home.getWorkspace();
        workspace.applyCommittedPageRemoval(screen, reveal,
                travel != null && travel.getAsBoolean() && canTravel(screen, page) ? travel : null);
        return workspace.getScreenWithId(screen) == null;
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
        WorkspacePageRemovalStore.Row row = row(item);
        return row != null && rows.put(item.id, row) == null;
    }

    static WorkspacePageRemovalStore.Row row(ItemInfo item) {
        if (item.id <= 0) return null;
        int widget = -1;
        if (item.itemType == Favorites.ITEM_TYPE_APPWIDGET) {
            if (!(item instanceof LauncherAppWidgetInfo)) return null;
            widget = ((LauncherAppWidgetInfo) item).appWidgetId;
        } else if (item instanceof LauncherAppWidgetInfo) {
            return null;
        }
        return new WorkspacePageRemovalStore.Row(item.id, item.container, item.itemType, widget);
    }
}
