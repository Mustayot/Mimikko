package com.android.launcher3;

import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

import com.android.launcher3.model.WidgetItem;
import com.android.launcher3.widget.PendingAddWidgetInfo;

import org.mimikko.launcher.companion.ClassicReadiness;
import org.mimikko.launcher.companion.ClassicSpeechBoard;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/** P8's fixed local Board is not registered with the Android widget host. */
public final class ClassicBoardWidget implements CustomAppWidget {
    private final Context context;
    private final int columns;

    private ClassicBoardWidget(Context context, int columns) {
        this.context = context;
        this.columns = columns;
    }

    public static boolean available(Context context) {
        return ClassicReadiness.hasOriginalSource() && layout(context) != 0
                && picture(context) != 0;
    }

    private static int layout(Context context) {
        return ClassicSpeechBoard.resource(context, "layout", "classic_board");
    }

    private static int picture(Context context) {
        return ClassicSpeechBoard.resource(context, "drawable", "classic_board_preview");
    }

    private static final class Provider extends LauncherAppWidgetProviderInfo {
        final ClassicReadiness.Snapshot readiness;
        Provider(Context context, ClassicBoardWidget board, ClassicReadiness.Snapshot readiness) {
            super(context, board);
            this.readiness = readiness;
            spanX = minSpanX = board.columns;
            spanY = minSpanY = 1;
        }
    }

    // Called on the Launcher UI; never transport role identity through the worker widget model.
    public static WidgetItem pickerItem(Context context, InvariantDeviceProfile grid) {
        ClassicReadiness.Snapshot ready = ClassicReadiness.current();
        if (!available(context) || !ClassicBoardSlot.canPick(ready.hasNamedBoardRole(), grid.numColumns)) {
            return null;
        }
        ClassicBoardWidget board = new ClassicBoardWidget(context, grid.numColumns);
        return new WidgetItem(new Provider(context, board, ready), context.getPackageManager(), grid);
    }

    static boolean isPickerProvider(LauncherAppWidgetProviderInfo provider) {
        return provider instanceof Provider;
    }

    public static boolean isLocalPlacement(Context context, ItemInfo info) {
        if (info instanceof PendingAddWidgetInfo) return isBoardDrag((PendingAddWidgetInfo) info);
        return info instanceof LauncherAppWidgetInfo
                && ClassicBoardFavorite.ownsRow(context, (LauncherAppWidgetInfo) info);
    }

    public static boolean isBoardDrag(PendingAddWidgetInfo picked) {
        return picked != null && picked.info instanceof Provider;
    }

    public static boolean ownsDrop(Launcher launcher, PendingAddWidgetInfo picked, long screen,
            CellLayout page, int[] cell, int width, int height) {
        InvariantDeviceProfile grid = LauncherAppState.getIDP(launcher);
        return isBoardDrag(picked) && available(launcher)
                && ((Provider) picked.info).readiness == ClassicReadiness.current()
                && ClassicBoardFavorite.component(launcher).equals(picked.componentName)
                && screen >= 0 && page != null && page == launcher.getWorkspace().getScreenWithId(screen)
                && page.getParent() == launcher.getWorkspace() && page.isAttachedToWindow()
                && cell != null && cell.length == 2
                && ClassicBoardSlot.fits(cell[0], cell[1], width, height, grid.numColumns, grid.numRows)
                && page.isRegionVacant(cell[0], cell[1], width, height)
                && !launcher.isFinishing() && !launcher.isDestroyed() && !launcher.isWorkspaceLocked();
    }

    static void drop(Launcher launcher, PendingAddWidgetInfo picked, long screen, int[] cell,
            int width, int height) {
        Workspace workspace = launcher.getWorkspace();
        CellLayout page = workspace.getScreenWithId(screen);
        if (!ownsDrop(launcher, picked, screen, page, cell, width, height)
                || picked.container != LauncherSettings.Favorites.CONTAINER_DESKTOP) {
            launcher.exitSpringLoadedDragModeDelayed(false, Launcher.EXIT_SPRINGLOADED_MODE_SHORT_TIMEOUT, null);
            return;
        }
        InvariantDeviceProfile grid = LauncherAppState.getIDP(launcher);
        LauncherAppWidgetInfo row = new LauncherAppWidgetInfo(ClassicBoardSlot.LOCAL_TAG,
                ClassicBoardFavorite.component(launcher));
        row.screenId = screen;
        row.container = picked.container;
        row.cellX = cell[0];
        row.cellY = cell[1];
        row.spanX = row.minSpanX = width;
        row.spanY = row.minSpanY = height;
        Launcher.State origin = launcher.mState;
        ClassicReadiness.Snapshot pickerRole = ((Provider) picked.info).readiness;
        launcher.getModelWriter().addLocalBoard(row, grid.numColumns, grid.numRows, committed -> {
            if (launcher.isFinishing() || launcher.isDestroyed()) return;
            Runnable display = () -> {
                if (launcher.isFinishing() || launcher.isDestroyed() || !workspace.isAttachedToWindow()
                        || launcher.isWorkspaceLoading() || page != workspace.getScreenWithId(screen)) return;
                boolean mounted = committed && bind(launcher, row);
                if (launcher.mState != origin || pickerRole != ClassicReadiness.current()) return;
                if (mounted) workspace.announceForAccessibility(launcher.getString(R.string.item_added_to_workspace));
                launcher.exitSpringLoadedDragModeDelayed(mounted,
                        Launcher.EXIT_SPRINGLOADED_MODE_SHORT_TIMEOUT, null);
            };
            // A valid durable result may bind after resume, without hijacking a new UI or readiness.
            if (!launcher.waitUntilResume(display)) display.run();
        });
    }

    static boolean bind(Launcher launcher, LauncherAppWidgetInfo row) {
        if (!available(launcher) || !ClassicBoardFavorite.ownsRow(launcher, row)
                || !launcher.getModelWriter().ownsLocalBoard(row)) return false;
        Workspace workspace = launcher.getWorkspace();
        CellLayout page = workspace.getScreenWithId(row.screenId);
        if (page == null || page.getParent() != workspace
                || workspace.getHomescreenIconByItemId(row.id) != null) return false;
        InvariantDeviceProfile grid = LauncherAppState.getIDP(launcher);
        if (!ClassicBoardSlot.fits(row.cellX, row.cellY, row.spanX, row.spanY, grid.numColumns, grid.numRows)
                || !page.isRegionVacant(row.cellX, row.cellY, row.spanX, row.spanY)) return false;
        View view = LayoutInflater.from(launcher).inflate(layout(launcher), page.getShortcutsAndWidgets(), false);
        view.setTag(row);
        workspace.addInScreen(view, row);
        workspace.requestLayout();
        return view.getParent() == page.getShortcutsAndWidgets();
    }

    /** Exact mounted objects on the settled desktop page; never the preview, folder or hotseat. */
    public static List<ClassicSpeechBoard> visible(Launcher launcher) {
        Workspace workspace = launcher.getWorkspace();
        if (!available(launcher) || !workspace.isAttachedToWindow() || !launcher.isHomeWorkspaceReady()
                || workspace.isSwitchingState() || workspace.getCurrentPage() != workspace.getNextPage()) {
            return Collections.emptyList();
        }
        CellLayout screen = workspace.getScreenWithId(workspace.getScreenIdForPageIndex(workspace.getCurrentPage()));
        if (screen == null || !screen.isAttachedToWindow() || screen.getParent() != workspace) {
            return Collections.emptyList();
        }
        ViewGroup children = screen.getShortcutsAndWidgets();
        List<ClassicSpeechBoard> result = new ArrayList<>();
        for (int i = 0; i < children.getChildCount(); i++) {
            View child = children.getChildAt(i);
            if (child instanceof ClassicSpeechBoard && child.isAttachedToWindow()
                    && child.getTag() instanceof LauncherAppWidgetInfo) {
                LauncherAppWidgetInfo row = (LauncherAppWidgetInfo) child.getTag();
                if (row.screenId == workspace.getIdForScreen(screen)
                        && ClassicBoardFavorite.ownsRow(launcher, row)
                        && launcher.getModelWriter().ownsLocalBoard(row)) {
                    result.add((ClassicSpeechBoard) child);
                }
            }
        }
        return result;
    }

    @Override public String getLabel() {
        return context.getString(ClassicSpeechBoard.resource(context, "string", "classic_board_widget_name"));
    }
    @Override public int getPreviewImage() { return picture(context); }
    @Override public int getIcon() { return 0; }
    @Override public int getWidgetLayout() { return layout(context); }
    @Override public int getSpanX() { return columns; }
    @Override public int getSpanY() { return 1; }
    @Override public int getMinSpanX() { return columns; }
    @Override public int getMinSpanY() { return 1; }
    @Override public int getResizeMode() { return AppWidgetProviderInfo.RESIZE_NONE; }
}
