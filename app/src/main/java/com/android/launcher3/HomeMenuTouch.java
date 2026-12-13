package com.android.launcher3;

import android.view.MotionEvent;

import com.android.launcher3.HomeMenuGesture.Decision;
import com.android.launcher3.util.TouchController;

import java.util.function.Consumer;

/** DragLayer owns stream arbitration; CellLayout confirms DOWN reached the bare page. */
public final class HomeMenuTouch implements TouchController {
    private final Launcher home;
    private final HomeMenuMotion motion;
    private final Consumer<Decision> show;
    private CellLayout page;
    private boolean deferDrawer;

    HomeMenuTouch(Launcher home, Consumer<Decision> show) {
        this.home = home;
        this.show = show;
        motion = new HomeMenuMotion(home);
    }

    public void cancel() {
        page = null;
        deferDrawer = false;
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
        if (event.getActionMasked() != MotionEvent.ACTION_MOVE || page == null || page != currentPage()) {
            cancel();
            return false;
        }
        Decision result = motion.next(event);
        deferDrawer = result == Decision.DEFER_DRAWER;
        if (result == Decision.PASS) cancel();
        return result == Decision.CAPTURE;
    }

    @Override public boolean onControllerTouchEvent(MotionEvent event) {
        if (page == null || page != currentPage()) {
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
