package com.android.launcher3;

import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.os.Handler;
import android.os.Process;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.util.PendingRequestArgs;
import com.android.launcher3.widget.PendingAddWidgetInfo;

import org.mimikko.launcher.HomeChoice;

/** Process-local handoff of a genuine preview drag to Home's native result lock. */
final class ManualWidgetPinConsent {
    // Home's native pre-handler consumes the uninstall range 0x5a00..0x5fff.
    // Keep a finite disjoint manual namespace; exhaustion never wraps to an
    // earlier stage or enters another Activity owner's request-code range.
    private static final int FIRST_CODE = 0x4000;
    private static final int LAST_CODE = 0x4fff;
    private static int nextCode = FIRST_CODE;
    // UI thread only. The retained controller owns the actual platform request and
    // allocation, without retaining an Activity or any view from the preview/Home.
    private static Session active;

    private static final class Session {
        final WidgetPinRequestController controller;
        final WidgetPinDestination destination;
        final ComponentName provider;
        final NewPageScope newPage;
        final int id, code, controllerCode;

        Session(WidgetPinRequestController controller, WidgetPinDestination destination,
                ComponentName provider, int id, int code, int controllerCode,
                NewPageScope newPage) {
            this.controller = controller;
            this.destination = destination;
            this.provider = provider;
            this.id = id;
            this.code = code;
            this.controllerCode = controllerCode;
            this.newPage = newPage;
        }

        boolean matches(PendingRequestArgs args) {
            Intent identity = args.getPendingIntent();
            return args.getRequestCode() == code && identity != null
                    && provider.equals(identity.getComponent())
                    && identity.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, -1) == id
                    && args.itemType == Favorites.ITEM_TYPE_APPWIDGET
                    && args.container == Favorites.CONTAINER_DESKTOP
                    && args.screenId == destination.screen && args.cellX == destination.cellX
                    && args.cellY == destination.cellY && args.spanX == destination.spanX
                    && args.spanY == destination.spanY && Process.myUserHandle().equals(args.user)
                    && args.companionDestinationRevision() <= 0
                    && controller.pendingManualId(destination) == id;
        }
    }

    /** An uncommitted page can disappear after drag-end. Retain weak identity only,
     * and require the same bound Home pages on consent return, not a reused numeric -201. */
    private static final class NewPageScope {
        final java.lang.ref.WeakReference<Workspace> workspace;
        final java.lang.ref.WeakReference<CellLayout> offered;
        final java.util.List<java.lang.ref.WeakReference<CellLayout>> anchors = new java.util.ArrayList<>();

        NewPageScope(Workspace workspace, WidgetPinDestination destination) {
            this.workspace = new java.lang.ref.WeakReference<>(workspace);
            offered = new java.lang.ref.WeakReference<>(workspace.getScreenWithId(destination.screen));
            for (long id : destination.priorPages()) {
                anchors.add(new java.lang.ref.WeakReference<>(workspace.getScreenWithId(id)));
            }
        }

        boolean current(Launcher home, WidgetPinDestination destination) {
            if (!ownsHomeGrid(home, destination)
                    || !CompanionTopologyRuntime.allowsUntypedNewPinPage()) return false;
            Workspace ws = home.getWorkspace();
            if (workspace.get() != ws || !destination.priorPages().equals(ws.manualPinDurableOrder())) {
                return false;
            }
            for (int i = 0; i < anchors.size(); i++) {
                CellLayout anchor = anchors.get(i).get();
                if (anchor == null || anchor != ws.getScreenWithId(destination.priorPages().get(i))
                        || anchor.getParent() != ws || !anchor.isAttachedToWindow()) return false;
            }
            CellLayout remaining = ws.getScreenWithId(destination.screen);
            return remaining == null || (remaining == offered.get() && vacant(home, destination));
        }
    }

    static boolean handles(int code) { return code >= FIRST_CODE && code <= LAST_CODE; }

    /** Both initial drop and a covered/recreated Home's result must own the same grid. */
    private static boolean ownsHomeGrid(Launcher home, WidgetPinDestination destination) {
        if (destination == null || home.isFinishing() || home.isDestroyed()
                || !HomeChoice.held(home) || !home.getModel().isCurrentCallbacks(home)
                || home.isWorkspaceLoading() || WorkspacePageRemoval.pending()
                || home.hasSeparateCompanionPage() || home.companionBindOwner() != null
                || destination.screen == home.companionScreenId()) return false;
        InvariantDeviceProfile grid = LauncherAppState.getIDP(home);
        return grid.numColumns == destination.columns && grid.numRows == destination.rows;
    }

    static boolean vacant(Launcher home, WidgetPinDestination destination) {
        if (!ownsHomeGrid(home, destination)) return false;
        Workspace workspace = home.getWorkspace();
        CellLayout page = workspace.getScreenWithId(destination.screen);
        if (destination.isNewPage() && !destination.priorPages().equals(workspace.manualPinPageOrder(page))) {
            return false;
        }
        return page != null && page.getParent() == workspace && page.isAttachedToWindow()
                && !home.isHotseatLayout(page) && page.getCountX() == destination.columns
                && page.getCountY() == destination.rows
                && page.isRegionVacant(destination.cellX, destination.cellY,
                        destination.spanX, destination.spanY);
    }

    static boolean begin(Launcher home, WidgetPinRequestController controller,
            WidgetPinDestination destination) {
        if (active != null || controller == null || !controller.valid()
                || home.isWorkspaceLocked() || !vacant(home, destination)) return false;
        NewPageScope newPage = destination.isNewPage()
                ? new NewPageScope(home.getWorkspace(), destination) : null;
        if (newPage != null && !newPage.current(home, destination)) return false;
        if (newPage != null) ManualPinPageLanding.offer(home, destination);
        Session started = null;
        boolean handed = false;
        try {
            WidgetPinRequestController.Next next = controller.beginManual(destination,
                    () -> vacant(home, destination),
                    id -> ManualPinPageLanding.widgetAccepted(destination, id));
            if (next == WidgetPinRequestController.Next.QUEUED) {
                handed = true;
                // A transition failure cannot revoke an already accepted receipt.
                try { home.exitSpringLoadedDragModeDelayed(true, 0, null); }
                catch (RuntimeException unavailable) { }
                return true;
            }
            if (next != WidgetPinRequestController.Next.CONSENT || nextCode > LAST_CODE
                    || !vacant(home, destination)) return false;
            int id = controller.pendingManualId(destination);
            LauncherAppWidgetProviderInfo provider = controller.preview();
            Intent system = controller.consentIntent();
            int controllerCode = controller.consentRequestCode();
            if (id <= 0 || provider == null || system == null || controllerCode <= 0) return false;
            started = new Session(controller, destination, provider.provider, id, nextCode++,
                    controllerCode, newPage);
            PendingAddWidgetInfo item = new PendingAddWidgetInfo(provider);
            item.container = Favorites.CONTAINER_DESKTOP;
            item.screenId = destination.screen;
            item.cellX = destination.cellX;
            item.cellY = destination.cellY;
            item.spanX = destination.spanX;
            item.spanY = destination.spanY;
            Intent identity = new Intent().setComponent(provider.provider)
                    .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id);
            PendingRequestArgs args = PendingRequestArgs.forIntent(started.code, identity, item);
            active = started;
            home.setWaitingForResult(args);
            home.startActivityForResult(system, started.code);
            handed = true;
            return true;
        } catch (RuntimeException unavailable) {
            return false;
        } finally {
            if (!handed) {
                ManualPinPageLanding.discard(destination);
                if (started != null && active == started) {
                    active = null;
                    home.setWaitingForResult(null);
                }
                controller.cancel();
            }
        }
    }

    static void result(Launcher home, PendingRequestArgs args, int code, int result, Intent data) {
        if (args == null || !handles(code) || args.getRequestCode() != code
                || home.isFinishing() || home.isDestroyed()
                || !home.getModel().isCurrentCallbacks(home)) return;
        Session session = active;
        boolean queued = false;
        try {
            if (session == null || session.code != code) {
                discardCold(home, args);
            } else {
                active = null;
                try {
                    if (session.matches(args)) {
                        queued = session.controller.manualConsentResult(session.destination,
                                session.controllerCode, result, data,
                                () -> session.newPage == null ? vacant(home, session.destination)
                                        : session.newPage.current(home, session.destination))
                                == WidgetPinRequestController.Next.QUEUED;
                    }
                } finally {
                    session.controller.cancel();
                    if (!queued) ManualPinPageLanding.discard(session.destination);
                }
            }
        } catch (RuntimeException unavailable) {
            // A missing owner or unreadable system result never grants placement.
        } finally {
            home.setWaitingForResult(null);
            home.exitSpringLoadedDragModeDelayed(queued, 0, null);
        }
    }

    static void abandon(Launcher home, PendingRequestArgs args) {
        if (args == null || !handles(args.getRequestCode())) return;
        try {
            Session session = active;
            if (session != null && session.code == args.getRequestCode()) {
                active = null;
                ManualPinPageLanding.discard(session.destination);
                session.controller.cancel();
            } else {
                discardCold(home, args);
            }
        } catch (RuntimeException unavailable) {
            // A malformed or uncertain stale identity cannot authorize deletion.
        }
    }

    private static void discardCold(Launcher home, PendingRequestArgs args) {
        // A process-death result has only the internal saved allocation identity,
        // not an actual PinItemRequest. Never accept it or use the returned ID.
        nextCode = Math.max(nextCode, args.getRequestCode() + 1);
        Intent identity = args.getPendingIntent();
        if (identity == null || identity.getComponent() == null
                || args.itemType != Favorites.ITEM_TYPE_APPWIDGET
                || args.container != Favorites.CONTAINER_DESKTOP
                || !Process.myUserHandle().equals(args.user)) return;
        int id = identity.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, -1);
        if (id <= 0) return;
        Context context = home.getApplicationContext();
        new Handler(LauncherModel.getWorkerLooper()).post(() -> {
            try {
                if (!ConfirmedWidgetPin.protectedIds(context).contains(id)) {
                    WidgetPinRequestController.discardUnused(context, id);
                }
            } catch (RuntimeException unreadable) {
                // Uncertain ownership cannot authorize deletion.
            }
        });
    }
}
