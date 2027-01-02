package com.android.launcher3;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

import org.mimikko.launcher.HomeChoice;

/**
 * One process-local visual continuation for an explicit external pin on the selected
 * temporary tail. Android authorization and durable placement do not depend on it.
 */
public final class ManualPinPageLanding {
    private static Visit active;

    private static final class Visit {
        final WeakReference<Launcher> home;
        final WeakReference<Workspace> workspace;
        WeakReference<CellLayout> selected;
        final WidgetPinDestination destination;
        WeakReference<ConfirmedShortcutPin> shortcut;
        int widgetId = -1;
        long committed = -1;

        Visit(Launcher home, CellLayout page, WidgetPinDestination destination) {
            this.home = new WeakReference<>(home);
            workspace = new WeakReference<>(home.getWorkspace());
            selected = new WeakReference<>(page);
            this.destination = destination;
        }
    }

    static final class Bind {
        final WeakReference<Launcher> home;
        final WeakReference<Workspace> workspace;
        final List<Long> order;
        final long screen;
        final int columns, rows;

        Bind(Visit visit) {
            home = visit.home;
            workspace = visit.workspace;
            order = new ArrayList<>(visit.destination.priorPages());
            screen = visit.committed;
            columns = visit.destination.columns;
            rows = visit.destination.rows;
            order.add(screen);
        }
    }

    private ManualPinPageLanding() {}

    // UI only: the caller has already qualified the actual native drop and rectangle.
    static synchronized void offer(Launcher home, WidgetPinDestination destination) {
        Workspace workspace = home.getWorkspace();
        CellLayout page = workspace.getScreenWithId(destination.screen);
        active = destination.isNewPage() && page != null
                && destination.priorPages().equals(workspace.manualPinPageOrder(page))
                && workspace.getChildAt(workspace.getCurrentPage()) == page
                && workspace.getCurrentPage() == workspace.getNextPage()
                ? new Visit(home, page, destination) : null;
    }

    static synchronized void widgetAccepted(WidgetPinDestination destination, int id) {
        if (active != null && active.destination == destination && id > 0) active.widgetId = id;
    }

    public static synchronized void shortcutAccepted(WidgetPinDestination destination,
            ConfirmedShortcutPin pin) {
        if (active != null && active.destination == destination && pin != null) {
            active.shortcut = new WeakReference<>(pin);
        }
    }

    static synchronized void discard(WidgetPinDestination destination) {
        if (active != null && active.destination == destination) active = null;
    }

    public static synchronized void widgetFinished(WidgetPinDestination destination, int id,
            long committedScreen) {
        if (active != null && active.widgetId == id && active.destination.equals(destination)) {
            finish(committedScreen);
        }
    }

    public static synchronized void shortcutFinished(WidgetPinDestination destination,
            ConfirmedShortcutPin pin, long committedScreen) {
        if (active != null && active.destination == destination && active.shortcut != null
                && active.shortcut.get() == pin) finish(committedScreen);
    }

    private static void finish(long screen) {
        if (screen > 0 && !active.destination.priorPages().contains(screen)) {
            active.committed = screen;
        } else {
            active = null;
        }
    }

    // UI: only the internal cleanup of this exact selected offered view may transfer
    // its visual continuation to its predecessor. Ordinary navigation retires it.
    static synchronized void removed(Workspace workspace, CellLayout offered, CellLayout predecessor) {
        if (active == null || active.workspace.get() != workspace) return;
        if (active.selected.get() != offered || predecessor == null) {
            active = null;
        } else {
            active.selected = new WeakReference<>(predecessor);
        }
    }

    static synchronized void retire(Workspace workspace) {
        if (active != null && active.workspace.get() == workspace) active = null;
    }

    private static boolean gridMatches(Launcher home, int columns, int rows) {
        InvariantDeviceProfile grid = LauncherAppState.getIDP(home);
        return grid.numColumns == columns && grid.numRows == rows;
    }

    private static boolean eligible(Launcher home) {
        return !home.isFinishing() && !home.isDestroyed() && HomeChoice.held(home)
                && home.getModel().isCurrentCallbacks(home)
                && home.companionBindOwner() == null && !home.hasSeparateCompanionPage()
                && CompanionTopologyRuntime.allowsUntypedNewPinPage() && !WorkspacePageRemoval.pending();
    }

    // Actual UI startBinding, before it clears any attached pages. The one-use
    // value survives only that bind; a cold process or replaced Home has no claim.
    static synchronized Bind capture(Launcher home, boolean eligibleHomeState) {
        Visit visit = active;
        if (visit == null || visit.home.get() != home) return null;
        active = null;
        Workspace workspace = visit.workspace.get();
        CellLayout selected = visit.selected.get();
        if (!eligibleHomeState || !eligible(home) || workspace == null
                || workspace != home.getWorkspace() || selected == null
                || selected.getParent() != workspace || !selected.isAttachedToWindow()
                || workspace.getCurrentPage() != workspace.getNextPage()
                || workspace.isPageInTransition() || workspace.isTouchActive()
                || workspace.getChildAt(workspace.getCurrentPage()) != selected
                || visit.committed <= 0
                || !gridMatches(home, visit.destination.columns, visit.destination.rows)
                || !visit.destination.priorPages().equals(workspace.manualPinDurableOrder())) return null;
        return new Bind(visit);
    }

    // Actual UI bindScreens: no fallback target invention or persisted default-home mutation.
    static long consume(Launcher home, Bind bind, List<Long> order, long fallback,
            boolean eligibleHomeState) {
        return bind != null && eligibleHomeState && eligible(home)
                && bind.home.get() == home && bind.workspace.get() == home.getWorkspace()
                && bind.order.equals(order) && gridMatches(home, bind.columns, bind.rows)
                ? bind.screen : fallback;
    }
}
