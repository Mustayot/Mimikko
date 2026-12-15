package com.android.launcher3;

import android.app.AlertDialog;
import android.view.View;
import android.widget.ListView;
import android.widget.Toast;

import com.android.launcher3.LauncherSettings.Favorites;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Predicate;
import java.util.function.Supplier;

/** Select catalog entries and pin them only to the settled page behind the drawer. */
final class DrawerBatchAdd {
    private final Launcher home;
    private final Supplier<Map<String, AppInfo>> liveApps;
    private final Predicate<AppInfo> exactLaunchable;
    private final Runnable closeDrawer;
    private AlertDialog chooser;

    DrawerBatchAdd(Launcher home, Supplier<Map<String, AppInfo>> liveApps,
            Predicate<AppInfo> exactLaunchable, Runnable closeDrawer) {
        this.home = home;
        this.liveApps = liveApps;
        this.exactLaunchable = exactLaunchable;
        this.closeDrawer = closeDrawer;
    }

    void open() {
        if (chooser != null) return;
        long screen = home.drawerBatchScreen();
        if (screen <= 0) {
            unavailable();
            return;
        }
        CellLayout page = home.getWorkspace().getScreenWithId(screen);
        if (page == null) {
            unavailable();
            return;
        }
        int capacity = cells(page).size();
        Map<String, AppInfo> visible = new LinkedHashMap<>(liveApps.get());
        if (capacity == 0 || visible.isEmpty()) {
            unavailable();
            return;
        }

        List<String> keys = new ArrayList<>(visible.keySet());
        CharSequence[] labels = new CharSequence[keys.size()];
        for (int i = 0; i < keys.size(); i++) {
            AppInfo app = visible.get(keys.get(i));
            CharSequence label = app.contentDescription == null ? app.title : app.contentDescription;
            labels[i] = home.getString(R.string.drawer_batch_entry, label,
                    app.componentName.flattenToShortString());
        }
        boolean[] checked = new boolean[keys.size()];
        chooser = new AlertDialog.Builder(home)
                .setTitle(home.getString(R.string.drawer_batch_capacity, capacity))
                .setMultiChoiceItems(labels, checked.clone(), (dialog, which, selected) -> {
                    if (chooser != dialog) return;
                    if (selected && count(checked) >= capacity) {
                        checked[which] = false;
                        ((AlertDialog) dialog).getListView().setItemChecked(which, false);
                    } else {
                        checked[which] = selected;
                    }
                    ((AlertDialog) dialog).getButton(AlertDialog.BUTTON_POSITIVE)
                            .setEnabled(count(checked) > 0);
                })
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.drawer_batch_add, (dialog, which) -> {
                    if (chooser != dialog) return;
                    List<String> selected = new ArrayList<>();
                    for (int i = 0; i < keys.size(); i++) {
                        if (checked[i]) selected.add(keys.get(i));
                    }
                    if (!submit(screen, page, selected)) unavailable();
                }).create();
        chooser.setOnDismissListener(dialog -> {
            if (chooser == dialog) chooser = null;
        });
        chooser.show();
        chooser.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(false);
        // The choice state belongs to this dialog, not to the drawer query or an orientation.
        ListView rows = chooser.getListView();
        rows.setSaveEnabled(false);
    }

    void dismiss() {
        AlertDialog previous = chooser;
        chooser = null;
        if (previous != null) previous.dismiss();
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

    private static int count(boolean[] values) {
        int count = 0;
        for (boolean value : values) if (value) count++;
        return count;
    }

    private void unavailable() {
        if (!home.isDestroyed() && !home.isFinishing()) {
            Toast.makeText(home, R.string.drawer_batch_unavailable, Toast.LENGTH_SHORT).show();
        }
    }
}
