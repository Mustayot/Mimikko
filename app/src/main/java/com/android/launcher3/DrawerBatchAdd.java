package com.android.launcher3;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.Toast;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.allapps.DrawerBatchEntry;
import com.android.launcher3.folder.FolderIcon;
import com.android.launcher3.folder.FolderPagedView;
import com.android.launcher3.util.ComponentKey;

import java.util.ArrayList;
import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Predicate;
import java.util.function.Supplier;

/** Select the existing drawer's cells and pin them only to its settled workspace page. */
final class DrawerBatchAdd {
    private final Launcher home;
    private final Supplier<Map<String, AppInfo>> liveApps;
    private final Predicate<AppInfo> exactLaunchable;
    private final Runnable closeDrawer;
    private final boolean classicPlacement;
    private final Map<AppInfo, String> entryKeys = new IdentityHashMap<>();
    private final Paint badge = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Drawable originalChecked;
    private final Drawable originalUnchecked;
    private DrawerBatchEntry header;
    private DrawerBatchSelection selection;
    private DrawerBatchCarry<AppInfo, CellLayout> carry;
    private long screen;
    private CellLayout page;

    DrawerBatchAdd(Launcher home, Supplier<Map<String, AppInfo>> liveApps,
            Predicate<AppInfo> exactLaunchable, Runnable closeDrawer) {
        this.home = home;
        this.liveApps = liveApps;
        this.exactLaunchable = exactLaunchable;
        this.closeDrawer = closeDrawer;
        classicPlacement = home.getResources().getBoolean(R.bool.classic_drawer_placement);
        boolean originalArt = home.getResources().getBoolean(R.bool.desktop_drawer_art);
        // j8 / RadioContainer: recover the same mark pair as the secure hide picker.
        originalChecked = originalArt ? home.getDrawable(R.drawable.desktop_hidden_checked) : null;
        originalUnchecked = originalArt ? home.getDrawable(R.drawable.desktop_hidden_unchecked) : null;
    }

    void bind(View container) {
        DrawerBatchEntry next = DrawerBatchEntry.bind(container, () -> open(false),
                () -> open(true), this::confirm, this::dismiss);
        if (header != next) dismiss();
        header = next;
    }

    private void open(boolean folder) {
        if (header == null || selection != null) return;
        DrawerBatchCarry<AppInfo, CellLayout> previous = carry;
        carry = null;  // One entry attempt; a rejected destination cannot revive it later.
        long target = home.drawerBatchScreen();
        CellLayout current = target >= 0 ? home.getWorkspace().getScreenWithId(target) : null;
        // L3 ayg.bl opens Add even when it can only show zero remaining cells.
        // ayg.bm checks for a free folder cell before opening Create Folder.
        int capacity = current == null ? 0 : cells(current).size();
        Map<String, AppInfo> visible = liveApps.get();
        if (current == null || (folder && capacity == 0) || visible.isEmpty()) {
            unavailable();
            return;
        }

        // P4 modes 4 and 16 select from the catalog, including existing dock shortcuts.
        // The standalone profile retains its single-copy policy.
        Set<ComponentKey> pinned = classicPlacement ? java.util.Collections.emptySet()
                : home.getWorkspace().pinnedDrawerTargets();
        visible.forEach((key, app) -> {
            if (!pinned.contains(app.toComponentKey())) entryKeys.put(app, key);
        });
        if (entryKeys.isEmpty()) {
            unavailable();
            return;
        }

        screen = target;
        page = current;
        selection = folder ? DrawerBatchSelection.folder(capacity, entryKeys.size())
                : new DrawerBatchSelection(capacity);
        header.enter(capacity, folder);
        if (previous != null && previous.restore(target, current, visible, entryKeys, selection)) {
            header.showRemaining(selection.remaining());
        }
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
            header.showRemaining(selection.remaining());
            refreshRows();
        }
    }

    void drawBadge(Canvas canvas, BubbleTextView icon, AppInfo app, int iconSize) {
        if (!selectable(app) || iconSize <= 0) return;
        float density = icon.getResources().getDisplayMetrics().density;
        int contentWidth = icon.getWidth() - icon.getPaddingLeft() - icon.getPaddingRight();
        if (contentWidth < iconSize) return;
        float center = icon.getPaddingLeft() + contentWidth / 2f;
        boolean isChecked = checked(app);
        Drawable mark = isChecked ? originalChecked : originalUnchecked;
        if (mark != null) {
            int size = Math.min(iconSize, Math.max(1, Math.round(16 * density)));
            int left = (int) (icon.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL
                    ? center - iconSize / 2f : center + iconSize / 2f - size);
            int top = icon.getPaddingTop();
            mark.setBounds(left, top, left + size, top + size);
            mark.draw(canvas);
            return;
        }
        float radius = Math.min(6f * density, iconSize / 5f);
        float end = iconSize / 2f - radius;
        float x = icon.getLayoutDirection() == View.LAYOUT_DIRECTION_RTL
                ? center - end : center + end;
        float y = icon.getPaddingTop() + radius;
        badge.setColor(icon.getCurrentTextColor());
        badge.setStrokeWidth(Math.min(radius / 2f, 1.5f * density));
        badge.setStyle(Paint.Style.STROKE);
        canvas.drawCircle(x, y, radius, badge);
        if (isChecked) {
            badge.setStyle(Paint.Style.FILL);
            canvas.drawCircle(x, y, radius * .6f, badge);
        }
    }

    private void confirm() {
        if (!active()) return;
        long target = screen;
        CellLayout current = page;
        if (!selection.hasSelection()) {
            // L3 ayf.a returns to Home before testing the selection. An empty
            // confirmation consumes this mode but has no placement authority.
            boolean owned = ownsPage(target, current);
            dismiss();
            if (owned && !active() && ownsPage(target, current)) closeDrawer.run();
            return;
        }
        List<String> chosen = selection.ordered();
        String title = selection.folderTitle(header.folderTitle(),
                home.getString(R.string.desktop_folder_default));
        dismiss();
        if (!submit(target, current, chosen, title)) unavailable();
    }

    boolean cancelFromUser() {
        if (!active()) return false;
        long target = screen;
        CellLayout current = page;
        // System Back leaves the drawer; the visible Cancel button calls dismiss directly.
        DrawerBatchCarry<AppInfo, CellLayout> previous =
                DrawerBatchCarry.capture(target, current, selection, entryKeys);
        header.cancelFromUser();
        if (home.drawerBatchScreen() == target && home.getWorkspace().getScreenWithId(target) == current) {
            carry = previous;
        }
        closeDrawer.run();
        return true;
    }

    void dismiss() {
        carry = null;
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

    private boolean submit(long screen, CellLayout page, List<String> selected, String title) {
        if (!ownsPage(screen, page)) return false;
        List<DrawerBatchPlan.Cell> initial = cells(page);
        if (initial.isEmpty()) return false;

        Map<String, AppInfo> visible = liveApps.get();
        // Validate the entire selection. Only lack of space can trim the Add batch;
        // an unavailable suffix must not turn a stale selection into a partial write.
        List<AppInfo> apps = title == null
                ? DrawerBatchPlan.resolve(selected, visible, visible.size())
                : DrawerBatchPlan.resolveFolder(selected, visible, initial.size());
        if (apps.isEmpty()) return false;

        if (title != null) {
            List<DrawerBatchPlan.Cell> vacant = checkedCells(screen, page, selected, apps);
            if (vacant.isEmpty()) return false;
            placeFolder(screen, page, vacant.get(0), apps, title);
            closeDrawer.run();
            return true;
        }

        for (AppInfo app : apps) {
            if (!canPlace(app)) return false;
        }

        // Prepare previews before queuing a write, then read actual occupancy again.
        List<ShortcutInfo> shortcuts = new ArrayList<>();
        List<View> views = new ArrayList<>();
        for (AppInfo app : apps) {
            if (!ownsPage(screen, page)) return false;
            ShortcutInfo shortcut = app.makeShortcut();
            shortcuts.add(shortcut);
            views.add(home.createDrawerBatchShortcut(page, shortcut));
        }
        List<DrawerBatchPlan.Cell> vacant = checkedCells(screen, page, selected, apps);
        // L3 ayr.aF visits the next vacancy for each shortcut in tap order. Commit
        // only the surviving prefix on this exact page, through one native write.
        int count = Math.min(shortcuts.size(), vacant.size());
        if (count == 0) return false;
        home.getModelWriter().editPlacement(() -> {
            for (int i = 0; i < count; i++) {
                ShortcutInfo item = shortcuts.get(i);
                DrawerBatchPlan.Cell cell = vacant.get(i);
                home.getModelWriter().addItemToDatabase(item, Favorites.CONTAINER_DESKTOP,
                        screen, cell.x, cell.y);
                home.getWorkspace().addInScreen(views.get(i), item);
            }
        });
        closeDrawer.run();
        return true;
    }

    private boolean ownsPage(long screen, CellLayout page) {
        return page != null && home.drawerBatchScreen() == screen
                && home.getWorkspace().getScreenWithId(screen) == page;
    }

    private boolean canPlace(AppInfo app) {
        return exactLaunchable.test(app) && (classicPlacement || !home.getWorkspace().alreadyPinned(app));
    }

    private List<DrawerBatchPlan.Cell> checkedCells(long screen, CellLayout page,
            List<String> selected, List<AppInfo> apps) {
        if (!ownsPage(screen, page)) return Collections.emptyList();
        Map<String, AppInfo> current = liveApps.get();
        for (int index = 0; index < apps.size(); index++) {
            AppInfo app = apps.get(index);
            if (current.get(selected.get(index)) != app || !canPlace(app)) {
                return Collections.emptyList();
            }
        }
        return ownsPage(screen, page) ? cells(page) : Collections.emptyList();
    }

    /** L3 ayr.i/j: insert the named parent, then the selected children in selection order. */
    private void placeFolder(long screen, CellLayout page, DrawerBatchPlan.Cell cell,
            List<AppInfo> selected, String title) {
        FolderInfo folder = new FolderInfo();
        folder.setTitle(title);
        // Do not copy the fork's raw option 2: upstream uses that bit for work folders.
        for (AppInfo app : selected) folder.add(app.makeShortcut(), false);

        InvariantDeviceProfile profile = LauncherAppState.getIDP(home);
        int pageSize = profile.numFolderColumns * profile.numFolderRows;
        int[] shape = new int[2];
        FolderPagedView.calculateGridSize(selected.size(), 0, 0, profile.numFolderColumns,
                profile.numFolderRows, pageSize, shape);
        home.getModelWriter().editPlacement(() -> {
            home.getModelWriter().addItemToDatabase(folder, Favorites.CONTAINER_DESKTOP,
                    screen, cell.x, cell.y);
            for (int rank = 0; rank < folder.contents.size(); rank++) {
                ShortcutInfo child = folder.contents.get(rank);
                child.rank = rank;
                int slot = rank % pageSize;
                home.getModelWriter().addItemToDatabase(child, folder.id, 0,
                        slot % shape[0], slot / shape[0]);
            }
            // Bind after assigning all IDs. Folder.bind also owns singleton dissolution.
            FolderIcon icon = FolderIcon.fromXml(R.layout.folder_icon, home, page, folder);
            home.getWorkspace().addInScreen(icon, folder);
        });
    }

    private static List<DrawerBatchPlan.Cell> cells(CellLayout page) {
        return DrawerBatchPlan.available(page.getCountX(), page.getCountY(),
                (x, y) -> !page.isOccupied(x, y) && page.getChildAt(x, y) == null);
    }

    private void unavailable() {
        if (!home.isDestroyed() && !home.isFinishing()) {
            Toast.makeText(home, R.string.drawer_batch_unavailable, Toast.LENGTH_SHORT).show();
        }
    }
}
