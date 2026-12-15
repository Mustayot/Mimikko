package com.android.launcher3;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.view.View;
import android.widget.Toast;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.allapps.DrawerBatchEntry;

import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Predicate;
import java.util.function.Supplier;

/** Select the existing drawer's cells and pin them only to its settled workspace page. */
final class DrawerBatchAdd {
    private final Launcher home;
    private final Supplier<Map<String, AppInfo>> liveApps;
    private final Predicate<AppInfo> exactLaunchable;
    private final Runnable closeDrawer;
    private final Map<AppInfo, String> entryKeys = new IdentityHashMap<>();
    private final Paint badge = new Paint(Paint.ANTI_ALIAS_FLAG);
    private DrawerBatchEntry header;
    private DrawerBatchSelection selection;
    private long screen;
    private CellLayout page;

    DrawerBatchAdd(Launcher home, Supplier<Map<String, AppInfo>> liveApps,
            Predicate<AppInfo> exactLaunchable, Runnable closeDrawer) {
        this.home = home;
        this.liveApps = liveApps;
        this.exactLaunchable = exactLaunchable;
        this.closeDrawer = closeDrawer;
    }

    void bind(View container) {
        DrawerBatchEntry next = DrawerBatchEntry.bind(container, this::open, this::confirm, this::dismiss);
        if (header != next) dismiss();
        header = next;
    }

    private void open() {
        if (header == null || selection != null) return;
        long target = home.drawerBatchScreen();
        CellLayout current = target > 0 ? home.getWorkspace().getScreenWithId(target) : null;
        int capacity = current == null ? 0 : cells(current).size();
        Map<String, AppInfo> visible = liveApps.get();
        if (capacity == 0 || visible.isEmpty()) {
            unavailable();
            return;
        }

        screen = target;
        page = current;
        visible.forEach((key, app) -> entryKeys.put(app, key));
        selection = new DrawerBatchSelection(capacity);
        header.enter(capacity);
        refreshRows();
    }

    boolean active() {
        return selection != null;
    }

    boolean selectable(AppInfo app) {
        return active() && entryKeys.containsKey(app);
    }

    boolean checked(AppInfo app) {
        return active() && selection.checked(entryKeys.get(app));
    }

    void toggle(AppInfo app) {
        if (!active()) return;
        if (home.drawerBatchScreen() != screen
                || home.getWorkspace().getScreenWithId(screen) != page) {
            dismiss();
            return;
        }
        if (selection.toggle(entryKeys.get(app))) {
            header.showRemaining(selection.remaining(), selection.hasSelection());
            refreshRows();
        }
    }

    void drawBadge(Canvas canvas, BubbleTextView icon, AppInfo app, int iconSize) {
        if (!selectable(app) || iconSize <= 0) return;
        float density = icon.getResources().getDisplayMetrics().density;
        float radius = Math.min(6f * density, iconSize / 5f);
        int contentWidth = icon.getWidth() - icon.getPaddingLeft() - icon.getPaddingRight();
        if (contentWidth < iconSize) return;
        float center = icon.getPaddingLeft() + contentWidth / 2f;
        float end = iconSize / 2f - radius;
        float x = icon.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL
                ? center - end : center + end;
        float y = icon.getPaddingTop() + radius;
        badge.setColor(icon.getCurrentTextColor());
        badge.setStrokeWidth(Math.min(radius / 2f, 1.5f * density));
        badge.setStyle(Paint.Style.STROKE);
        canvas.drawCircle(x, y, radius, badge);
        if (checked(app)) {
            badge.setStyle(Paint.Style.FILL);
            canvas.drawCircle(x, y, radius * .6f, badge);
        }
    }

    private void confirm() {
        if (!active() || !selection.hasSelection()) return;
        long target = screen;
        CellLayout current = page;
        List<String> chosen = selection.ordered();
        dismiss();
        if (!submit(target, current, chosen)) unavailable();
    }

    void dismiss() {
        if (!active()) return;
        selection = null;
        screen = 0;
        page = null;
        entryKeys.clear();
        header.leave();
        refreshRows();
    }

    private void refreshRows() {
        home.getAppsView().refreshDrawerBatchRows();
    }

    private boolean submit(long screen, CellLayout page, List<String> selected) {
        if (home.drawerBatchScreen() != screen || home.getWorkspace().getScreenWithId(screen) != page) {
            return false;
        }

        List<DrawerBatchPlan.Cell> cells = cells(page);
        List<AppInfo> apps = DrawerBatchPlan.resolve(selected, liveApps.get(), cells.size());
        if (apps.isEmpty()) return false;
        for (AppInfo app : apps) {
            if (!exactLaunchable.test(app) || home.getWorkspace().alreadyPinned(app)) return false;
        }

        // Inflate all previews before queuing a database operation. Use the same placement
        // writer and Workspace binding as a regular drawer drop, without a folder or new page.
        List<ShortcutInfo> shortcuts = new ArrayList<>();
        List<View> views = new ArrayList<>();
        for (AppInfo app : apps) {
            ShortcutInfo shortcut = app.makeShortcut();
            shortcuts.add(shortcut);
            views.add(home.createDrawerBatchShortcut(page, shortcut));
        }
        home.getModelWriter().editPlacement(() -> {
            for (int i = 0; i < shortcuts.size(); i++) {
                ShortcutInfo item = shortcuts.get(i);
                DrawerBatchPlan.Cell cell = cells.get(i);
                home.getModelWriter().addItemToDatabase(item, Favorites.CONTAINER_DESKTOP,
                        screen, cell.x, cell.y);
                home.getWorkspace().addInScreen(views.get(i), item);
            }
        });
        closeDrawer.run();
        return true;
    }

    private static List<DrawerBatchPlan.Cell> cells(CellLayout page) {
        return DrawerBatchPlan.available(page.getCountX(), page.getCountY(),
                (x, y) -> page.getChildAt(x, y) == null);
    }

    private void unavailable() {
        if (!home.isDestroyed() && !home.isFinishing()) {
            Toast.makeText(home, R.string.drawer_batch_unavailable, Toast.LENGTH_SHORT).show();
        }
    }
}
