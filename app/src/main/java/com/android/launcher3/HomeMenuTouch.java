package com.android.launcher3;

import android.view.MotionEvent;
import android.view.View;

import com.android.launcher3.HomeMenuGesture.Decision;
import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.folder.Folder;
import com.android.launcher3.folder.FolderIcon;
import com.android.launcher3.util.TouchController;

import java.util.function.Consumer;

/** DragLayer arbitrates native blank-cell, workspace and hotseat icon streams. */
public final class HomeMenuTouch implements TouchController {
    private final Launcher home;
    private final HomeMenuMotion motion;
    private final Consumer<Decision> show;
    private CellLayout page;
    private boolean deferDrawer;
    private boolean sourceCompanionCell;
    private View sourceIcon;
    private ItemInfo sourceItem;
    private Folder sourceFolder;
    private CellLayout sourceLayout;
    private long sourceContainer, sourceScreen, sourcePageScreen;
    private int sourceCellX, sourceCellY;
    private final View.OnAttachStateChangeListener iconAttachment = new View.OnAttachStateChangeListener() {
        @Override public void onViewAttachedToWindow(View view) {}
        @Override public void onViewDetachedFromWindow(View view) {
            if (sourceIcon == view) cancel();
        }
    };

    HomeMenuTouch(Launcher home, Consumer<Decision> show) {
        this.home = home;
        this.show = show;
        motion = new HomeMenuMotion(home);
    }

    public void cancel() {
        View oldIcon = sourceIcon;
        sourceIcon = null;
        sourceItem = null;
        sourceFolder = null;
        sourceLayout = null;
        page = null;
        deferDrawer = false;
        if (oldIcon != null) oldIcon.removeOnAttachStateChangeListener(iconAttachment);
        motion.cancel();
    }

    void backgroundDown(CellLayout source, MotionEvent event) {
        if (source != currentPage()) return;
        int[] cell = new int[2];
        source.pointToCellExact((int) event.getX(), (int) event.getY(), cell);
        if (source.getShortcutsAndWidgets().invertLayoutHorizontally()) {
            cell[0] = source.getCountX() - 1 - cell[0];
        }
        // A widget can decline DOWN without making its cells available.
        if (source.getChildAt(cell[0], cell[1]) == null) page = source;
    }

    // The native child reports only a DOWN it handled, not an inferred hit under a widget.
    void appIconDown(BubbleTextView source, MotionEvent event) {
        if (source.getTag() instanceof ShortcutInfo) {
            iconDown(source, (ShortcutInfo) source.getTag(), null, event);
        }
    }

    /** Called by FolderIcon only after its native handler accepted the finger DOWN. */
    public void folderIconDown(FolderIcon source, MotionEvent event) {
        if (source.getTag() instanceof FolderInfo) {
            iconDown(source, (FolderInfo) source.getTag(), source.getFolder(), event);
        }
    }

    private void iconDown(View source, ItemInfo item, Folder folder, MotionEvent event) {
        if (page != null || event.getPointerCount() != 1
                || event.getToolType(0) != MotionEvent.TOOL_TYPE_FINGER) return;
        CellLayout owner = currentPage();
        if (owner == null) return;
        long pageScreen = home.getWorkspace().getIdForScreen(owner);
        long container = item.container;
        long screen = item.screenId;
        CellLayout layout = owner;
        int x = item.cellX;
        int y = item.cellY;
        if (container == Favorites.CONTAINER_HOTSEAT) {
            Hotseat dock = liveHotseat();
            if (dock == null) return;
            layout = dock.getLayout();
            if (!fitsDockRank(layout, screen)) return;
            // The native binding uses screenId as the dock rank, not the saved cellX/cellY.
            x = dock.getCellXFromOrder((int) screen);
            y = dock.getCellYFromOrder((int) screen);
        }
        if (!ownsIcon(owner, pageScreen, source, item, folder, layout, container, screen, x, y)) return;
        page = owner;
        sourceIcon = source;
        sourceItem = item;
        sourceFolder = folder;
        sourceLayout = layout;
        sourceContainer = container;
        sourceScreen = screen;
        sourcePageScreen = pageScreen;
        // A real shortcut keeps its own cell even when a role is attached beneath the grid.
        sourceCompanionCell = container == Favorites.CONTAINER_DESKTOP
                && home.ownsCompanionDesktopCell(owner);
        sourceCellX = x;
        sourceCellY = y;
        source.addOnAttachStateChangeListener(iconAttachment);
    }

    private Hotseat liveHotseat() {
        Hotseat dock = home.getHotseat();
        return dock != null && dock.isAttachedToWindow() && dock.isShown() ? dock : null;
    }

    private static boolean fitsDockRank(CellLayout layout, long rank) {
        return layout != null && rank >= 0 && rank < Math.max(layout.getCountX(), layout.getCountY());
    }

    private boolean ownsIcon(CellLayout owner, long pageScreen, View source, ItemInfo item,
            Folder folder, CellLayout layout, long container, long screen, int x, int y) {
        Workspace workspace = home.getWorkspace();
        if (owner.getParent() != workspace || !owner.isAttachedToWindow()
                || pageScreen < 0 || workspace.getIdForScreen(owner) != pageScreen
                || source.getParent() != layout.getShortcutsAndWidgets() || !layout.isAttachedToWindow()
                || !source.isAttachedToWindow() || !source.isShown() || !source.isEnabled()
                || source.getTag() != item || !ownsItem(source, item, folder)
                || item.container != container || item.screenId != screen
                || x < 0 || y < 0 || x >= layout.getCountX() || y >= layout.getCountY()
                || layout.getChildAt(x, y) != source) return false;
        if (container == Favorites.CONTAINER_DESKTOP) {
            return layout == owner && pageScreen == screen && item.cellX == x && item.cellY == y;
        }
        if (container != Favorites.CONTAINER_HOTSEAT) return false;
        Hotseat dock = liveHotseat();
        return dock != null && dock.getLayout() == layout && layout.getParent() == dock
                && fitsDockRank(layout, screen)
                && dock.getCellXFromOrder((int) screen) == x && dock.getCellYFromOrder((int) screen) == y;
    }

    private static boolean ownsItem(View source, ItemInfo item, Folder folder) {
        if (source instanceof FolderIcon) {
            return item.itemType == Favorites.ITEM_TYPE_FOLDER && folder != null
                    && ((FolderIcon) source).getFolder() == folder && folder.getInfo() == item
                    && !folder.isOpen() && !folder.isDestroyed();
        }
        if (!(item instanceof ShortcutInfo) || item.itemType != Favorites.ITEM_TYPE_APPLICATION) {
            return false;
        }
        ShortcutInfo app = (ShortcutInfo) item;
        return !app.isDisabled() && !app.isPromise();
    }

    private boolean ownsStream() {
        if (page == null || page != currentPage()) return false;
        if (sourceIcon == null) return true;
        if (sourceContainer == Favorites.CONTAINER_DESKTOP
                && sourceCompanionCell != home.ownsCompanionDesktopCell(page)) return false;
        return ownsIcon(page, sourcePageScreen, sourceIcon, sourceItem, sourceFolder, sourceLayout,
                sourceContainer, sourceScreen, sourceCellX, sourceCellY);
    }

    private CellLayout currentPage() {
        Workspace workspace = home.getWorkspace();
        if (!home.canOpenHomeMenu() || home.isOnCustomContent() || workspace.isTouchActive()
                || workspace.getCurrentPage() != workspace.getNextPage()) return null;
        long id = workspace.getScreenIdForPageIndex(workspace.getCurrentPage());
        return id < 0 ? null : workspace.getScreenWithId(id);
    }

    public boolean deferDrawer() {
        return deferDrawer;
    }

    @Override public boolean onControllerInterceptTouchEvent(MotionEvent event) {
        if (event.getActionMasked() == MotionEvent.ACTION_DOWN) {
            cancel();
            if (currentPage() != null) motion.start(event);
            return false;
        }
        if (event.getActionMasked() != MotionEvent.ACTION_MOVE || !ownsStream()) {
            cancel();
            return false;
        }
        Decision result = motion.next(event);
        deferDrawer = result == Decision.DEFER_DRAWER;
        if (result == Decision.PASS) cancel();
        return result == Decision.CAPTURE;
    }

    @Override public boolean onControllerTouchEvent(MotionEvent event) {
        if (!ownsStream()) {
            cancel();
            return true;
        }
        Decision result = motion.next(event);
        if (result == Decision.PASS || result == Decision.UP || result == Decision.DOWN) {
            cancel();
            if (result != Decision.PASS && home.canOpenHomeMenu()) show.accept(result);
        }
        return true;
    }
}
