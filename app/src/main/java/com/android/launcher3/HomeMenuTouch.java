package com.android.launcher3;

import android.view.MotionEvent;
import android.view.View;

import com.android.launcher3.HomeMenuGesture.Decision;
import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.util.TouchController;

import java.util.function.Consumer;

/** DragLayer arbitrates native blank-cell and ordinary app-icon streams. */
public final class HomeMenuTouch implements TouchController {
    private final Launcher home;
    private final HomeMenuMotion motion;
    private final Consumer<Decision> show;
    private CellLayout page;
    private boolean deferDrawer;
    private BubbleTextView appIcon;
    private ShortcutInfo appItem;
    private long appScreen;
    private int appCellX, appCellY;
    private final View.OnAttachStateChangeListener appAttachment = new View.OnAttachStateChangeListener() {
        @Override public void onViewAttachedToWindow(View view) {}
        @Override public void onViewDetachedFromWindow(View view) {
            if (appIcon == view) cancel();
        }
    };

    HomeMenuTouch(Launcher home, Consumer<Decision> show) {
        this.home = home;
        this.show = show;
        motion = new HomeMenuMotion(home);
    }

    public void cancel() {
        BubbleTextView oldIcon = appIcon;
        appIcon = null;
        appItem = null;
        page = null;
        deferDrawer = false;
        if (oldIcon != null) oldIcon.removeOnAttachStateChangeListener(appAttachment);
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
        if (page != null || event.getPointerCount() != 1
                || event.getToolType(0) != MotionEvent.TOOL_TYPE_FINGER) return;
        if (!(source.getTag() instanceof ShortcutInfo)) return;
        ShortcutInfo item = (ShortcutInfo) source.getTag();
        CellLayout owner = currentPage();
        if (!ownsAppIcon(owner, source, item, item.screenId, item.cellX, item.cellY)) return;
        page = owner;
        appIcon = source;
        appItem = item;
        appScreen = item.screenId;
        appCellX = item.cellX;
        appCellY = item.cellY;
        source.addOnAttachStateChangeListener(appAttachment);
    }

    private boolean ownsAppIcon(CellLayout owner, BubbleTextView source, ShortcutInfo item,
            long screen, int x, int y) {
        Workspace workspace = home.getWorkspace();
        return owner != null && owner.getParent() == workspace && owner.isAttachedToWindow()
                && !home.ownsCompanionDesktopCell(owner) && workspace.getIdForScreen(owner) == screen
                && source.getParent() == owner.getShortcutsAndWidgets() && source.isAttachedToWindow()
                && source.isShown() && source.isEnabled() && source.getTag() == item
                && item.itemType == Favorites.ITEM_TYPE_APPLICATION
                && item.container == Favorites.CONTAINER_DESKTOP && item.screenId == screen
                && item.cellX == x && item.cellY == y && owner.getChildAt(x, y) == source
                && !item.isDisabled() && !item.isPromise();
    }

    private boolean ownsStream() {
        return page != null && page == currentPage()
                && (appIcon == null || ownsAppIcon(page, appIcon, appItem, appScreen, appCellX, appCellY));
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
