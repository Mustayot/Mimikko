package com.android.launcher3;

import android.graphics.Matrix;
import android.view.View;
import android.view.ViewParent;

import com.android.launcher3.config.FeatureFlags;
import com.android.launcher3.dragndrop.ClassicShortcutPinDrag;

/** The exact vacant dock rank selected by a private M115 shortcut drag. */
public final class ShortcutDockDestination {
    public final int rank;
    public final int count;
    public final int allAppsRank;

    private ShortcutDockDestination(int rank, int count, int allAppsRank) {
        this.rank = rank;
        this.count = count;
        this.allAppsRank = allAppsRank;
    }

    static ShortcutDockDestination selection(Launcher home, Workspace workspace, CellLayout page,
            DropTarget.DragObject drag, boolean canDrop) {
        return capture(home, workspace, page, drag, canDrop, true);
    }

    static ShortcutDockDestination preview(Launcher home, Workspace workspace, CellLayout page,
            DropTarget.DragObject drag, boolean canDrop) {
        return capture(home, workspace, page, drag, canDrop, false);
    }

    private static ShortcutDockDestination capture(Launcher home, Workspace workspace, CellLayout page,
            DropTarget.DragObject drag, boolean canDrop, boolean dropping) {
        Hotseat dock = home.getHotseat();
        if (!canDrop || dock == null || page == null || page != dock.getLayout()
                || page.getParent() != dock || !dock.isAttachedToWindow() || !page.isAttachedToWindow()
                || !dock.isShown() || !page.isShown() || dock.getAlpha() <= 0f || page.getAlpha() <= 0f
                || drag.cancelled || home.isWorkspaceLocked() || home.companionBindOwner() != null
                || FeatureFlags.NO_ALL_APPS_ICON
                || !(drag.dragSource instanceof ClassicShortcutPinDrag)) return null;
        ClassicShortcutPinDrag transfer = (ClassicShortcutPinDrag) drag.dragSource;
        if (dropping ? !transfer.ownsDrop(home, drag.dragInfo)
                : !transfer.ownsHover(home, drag.dragInfo)) return null;
        DeviceProfile profile = home.getDeviceProfile();
        if (profile == null || profile.inv == null) return null;
        int count = profile.inv.numHotseatIcons;
        int allAppsRank = profile.inv.getAllAppsButtonRank();
        boolean vertical = profile.isVerticalBarLayout();
        int columns = page.getCountX(), rows = page.getCountY();
        if (count <= 0 || allAppsRank < 0 || allAppsRank >= count
                || columns != (vertical ? 1 : count) || rows != (vertical ? count : 1)) return null;

        // Use the native Workspace -> DragLayer -> Hotseat mapping without its
        // integer rounding: a fractional outside point must not snap to a rank.
        View root = home.getDragLayer();
        float[] touch = {drag.x, drag.y};
        float[] center = drag.getVisualCenter(new float[2]);
        if (!map(workspace, page, root, touch) || !map(workspace, page, root, center)
                || !inside(touch[0], touch[1], 0, 0, page.getWidth(), page.getHeight())) return null;
        ShortcutAndWidgetContainer grid = page.getShortcutsAndWidgets();
        int width = page.getCellWidth(), height = page.getCellHeight();
        if (width <= 0 || height <= 0 || !inside(center[0], center[1],
                Math.max(0, grid.getLeft()), Math.max(0, grid.getTop()),
                Math.min(grid.getRight(), page.getWidth()), Math.min(grid.getBottom(), page.getHeight()))) return null;
        float x = center[0] - grid.getLeft(), y = center[1] - grid.getTop();
        if (!(x < (long) columns * width && y < (long) rows * height)) return null;
        int column = (int) x / width, row = (int) y / height;
        if (grid.invertLayoutHorizontally()) column = columns - 1 - column;
        int rank = dock.getOrderInHotseat(column, row);
        if (rank < 0 || rank >= count || rank == allAppsRank
                || rank != (vertical ? count - row - 1 : column)
                || dock.getCellXFromOrder(rank) != column || dock.getCellYFromOrder(rank) != row
                || !page.isRegionVacant(column, row, 1, 1)) return null;
        return new ShortcutDockDestination(rank, count, allAppsRank);
    }

    public boolean matches(InvariantDeviceProfile profile) {
        return !FeatureFlags.NO_ALL_APPS_ICON && rank >= 0 && rank < count
                && rank != allAppsRank && profile.numHotseatIcons == count
                && profile.getAllAppsButtonRank() == allAppsRank;
    }

    private static boolean inside(float x, float y, int left, int top, int right, int bottom) {
        return x >= left && y >= top && x < right && y < bottom;
    }

    private static boolean map(View from, View to, View root, float[] point) {
        Matrix forward = toAncestor(from, root);
        Matrix destination = toAncestor(to, root);
        if (forward == null || destination == null) return false;
        destination.postTranslate(-root.getScrollX(), -root.getScrollY());
        Matrix inverse = new Matrix();
        if (!destination.invert(inverse)) return false;
        forward.mapPoints(point);
        inverse.mapPoints(point);
        return Float.isFinite(point[0]) && Float.isFinite(point[1]);
    }

    private static Matrix toAncestor(View from, View root) {
        Matrix result = new Matrix();
        for (View view = from; view != root;) {
            ViewParent parent = view.getParent();
            if (!(parent instanceof View)) return null;
            result.postTranslate(-view.getScrollX(), -view.getScrollY());
            result.postConcat(view.getMatrix());
            result.postTranslate(view.getLeft(), view.getTop());
            view = (View) parent;
        }
        return result;
    }
}
