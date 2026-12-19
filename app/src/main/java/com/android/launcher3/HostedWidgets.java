package com.android.launcher3;

import static android.appwidget.AppWidgetManager.*;

import android.app.Activity;
import android.appwidget.AppWidgetHostView;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.os.Bundle;
import android.os.Handler;
import android.os.Process;
import android.os.UserHandle;
import android.util.Log;
import android.widget.Toast;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.util.PendingRequestArgs;
import com.android.launcher3.widget.PendingAddWidgetInfo;
import com.android.launcher3.widget.WidgetHostViewLoader;

import org.mimikko.launcher.assistant.WeatherClock;

import java.util.HashSet;
import java.util.Set;

/** Current-profile Android widgets only. App-owned cards never enter this path. */
final class HostedWidgets {
    private static final int BIND = 11;
    private static final int CONFIGURE = 5;
    private static final int CONFIGURE_EXISTING = 13;
    private static final String SLOT_ID = "org.mimikko.launcher.pendingWidgetSlotId";
    private final Launcher home;
    private final LauncherAppWidgetHost host;
    private final AppWidgetManager manager;

    HostedWidgets(Launcher launcher, LauncherAppWidgetHost widgetHost) {
        home = launcher;
        host = widgetHost;
        manager = AppWidgetManager.getInstance(launcher);
    }

    static boolean handles(int code) {
        return code == BIND || code == CONFIGURE || code == CONFIGURE_EXISTING;
    }

    private boolean vacant(ItemInfo item) {
        if (item.container != LauncherSettings.Favorites.CONTAINER_DESKTOP || item.screenId < 0
                || item.spanX <= 0 || item.spanY <= 0 || !Process.myUserHandle().equals(item.user)
                || home.isWorkspaceLoading()) return false;
        CellLayout layout = home.getWorkspace().getScreenWithId(item.screenId);
        return layout != null && layout.isRegionVacant(item.cellX, item.cellY, item.spanX, item.spanY);
    }

    void begin(PendingAddWidgetInfo item) {
        int id = INVALID_APPWIDGET_ID;
        PendingRequestArgs bound = null;
        try {
            if (manager != null && vacant(item) && !item.info.isCustomWidget
                    && item.user.equals(item.info.getProfile())) {
                Bundle options = WidgetHostViewLoader.getDefaultOptionsForWidget(home, item);
                id = host.allocateAppWidgetId();
                if (id > 0) {
                    // Pin our allocation and provider across rotation, never provider-supplied extras.
                    ComponentName provider = item.info.provider;
                    Intent identity = new Intent().setComponent(provider)
                            .putExtra(EXTRA_APPWIDGET_ID, id);
                    PendingRequestArgs args = PendingRequestArgs.forIntent(BIND, identity, item);
                    final int allocated = id;
                    if (WidgetDrop.bindWithGrant(() -> manager.bindAppWidgetIdIfAllowed(
                            allocated, item.user, provider, options))) {
                        bound = args;
                    } else if (requestConsent(args, id, provider, options)) {
                        return;
                    }
                }
            }
        } catch (RuntimeException unavailable) {
            Log.w("Widgets", "Could not open system binding");
        }
        if (bound == null) finish(id, false);
        else advance(bound, true, null);
    }

    private boolean requestConsent(PendingRequestArgs args, int id, ComponentName provider,
            Bundle options) {
        Intent request = new Intent(ACTION_APPWIDGET_BIND)
                .putExtra(EXTRA_APPWIDGET_ID, id)
                .putExtra(EXTRA_APPWIDGET_PROVIDER, provider)
                .putExtra(EXTRA_APPWIDGET_PROVIDER_PROFILE, args.user)
                .putExtra(EXTRA_APPWIDGET_OPTIONS, options);
        ResolveInfo target = home.getPackageManager().resolveActivity(request,
                PackageManager.MATCH_DEFAULT_ONLY | PackageManager.MATCH_SYSTEM_ONLY);
        if (target == null || target.activityInfo == null) return false;
        request.setClassName(target.activityInfo.packageName, target.activityInfo.name);
        home.setWaitingForResult(args);
        home.startActivityForResult(request, BIND);
        return true;
    }

    void result(PendingRequestArgs args, int code, int result, Intent data) {
        if (args == null || args.getRequestCode() != code
                || args.getPendingIntent() == null) return;
        if (code == CONFIGURE_EXISTING) {
            finishExisting(args, result == Activity.RESULT_OK, data);
        } else {
            advance(args, result == Activity.RESULT_OK, data);
        }
    }

    /** For both warm and deferred returns, only an absent ID may reuse our allocation. */
    static Intent snapshotResult(Intent data) {
        if (data == null) return null;
        int returned;
        try {
            if (!data.hasExtra(EXTRA_APPWIDGET_ID)) return null;
            returned = data.getIntExtra(EXTRA_APPWIDGET_ID, INVALID_APPWIDGET_ID);
        } catch (RuntimeException unreadable) {
            returned = INVALID_APPWIDGET_ID;
        }
        return new Intent().putExtra(EXTRA_APPWIDGET_ID, returned);
    }

    void configurePending(PendingAppWidgetHostView view, boolean safeMode) {
        if (home.isWorkspaceLocked() || home.getDragController().isDragging()
                || !view.isAttachedToWindow()) return;
        try {
            if (!safeMode && view.getTag() instanceof LauncherAppWidgetInfo) {
                LauncherAppWidgetInfo item = (LauncherAppWidgetInfo) view.getTag();
                if (configurableProvider(item) != null
                        && home.getWorkspace().getWidgetForAppWidgetId(item.appWidgetId) == view) {
                    Intent identity = new Intent().setComponent(item.providerName)
                            .putExtra(EXTRA_APPWIDGET_ID, item.appWidgetId)
                            .putExtra(SLOT_ID, item.id);
                    home.setWaitingForResult(
                            PendingRequestArgs.forIntent(CONFIGURE_EXISTING, identity, item));
                    try {
                        host.startAppWidgetConfigureActivityForResult(
                                home, item.appWidgetId, 0, CONFIGURE_EXISTING, null);
                        return;
                    } catch (RuntimeException unavailable) {
                        home.setWaitingForResult(null);
                    }
                }
            }
        } catch (RuntimeException unavailable) {
            Log.w("Widgets", "Could not validate pending widget configuration");
        }
        Toast.makeText(home, R.string.widget_unavailable, Toast.LENGTH_LONG).show();
    }

    private LauncherAppWidgetProviderInfo configurableProvider(LauncherAppWidgetInfo item) {
        if (item.id < 0 || item.itemType != Favorites.ITEM_TYPE_APPWIDGET
                || item.container != Favorites.CONTAINER_DESKTOP || item.screenId < 0
                || item.restoreStatus != LauncherAppWidgetInfo.FLAG_UI_NOT_READY) return null;
        LauncherAppWidgetProviderInfo provider = resolve(item.appWidgetId, item.providerName, item.user);
        return provider == null || provider.configure == null ? null : provider;
    }

    private void finishExisting(PendingRequestArgs args, boolean accepted, Intent data) {
        home.setWaitingForResult(null);
        if (!accepted) return;
        Intent identity = args.getPendingIntent();
        try {
            int id = identity.getIntExtra(EXTRA_APPWIDGET_ID, INVALID_APPWIDGET_ID);
            int returned = data == null ? id : data.getIntExtra(EXTRA_APPWIDGET_ID, id);
            if (id <= 0 || id != returned || home.getPackageManager().isSafeMode()) return;
            LauncherAppWidgetHostView view = home.getWorkspace().getWidgetForAppWidgetId(id);
            if (!(view instanceof PendingAppWidgetHostView)
                    || !(view.getTag() instanceof LauncherAppWidgetInfo)) return;
            LauncherAppWidgetInfo item = (LauncherAppWidgetInfo) view.getTag();
            if (item.id != identity.getLongExtra(SLOT_ID, -1) || item.appWidgetId != id
                    || !item.providerName.equals(identity.getComponent()) || !item.user.equals(args.user)
                    || item.container != args.container || item.screenId != args.screenId
                    || item.cellX != args.cellX || item.cellY != args.cellY
                    || item.spanX != args.spanX || item.spanY != args.spanY
                    || configurableProvider(item) == null) return;
            // Canonical Launcher3 restore completion: keep ID and placement and clear only pending state.
            item.restoreStatus = LauncherAppWidgetInfo.RESTORE_COMPLETED;
            item.pendingItemInfo = null;
            home.getModelWriter().updateItemInDatabase(item);
            // Use the same remove-without-delete/rebind operations as Workspace reinflation,
            // but only for the one placeholder identified by this explicit result.
            if (home.removeItem(view, item, false)) home.bindAppWidget(item);
            else home.getModel().forceReload();
        } catch (RuntimeException unavailable) {
            Log.w("Widgets", "Could not finish pending widget configuration");
        }
    }

    private void advance(PendingRequestArgs args, boolean accepted, Intent data) {
        Intent identity = args.getPendingIntent();
        int id = identity.getIntExtra(EXTRA_APPWIDGET_ID, INVALID_APPWIDGET_ID);
        boolean placed = false;
        try {
            int returned = data == null ? id : data.getIntExtra(EXTRA_APPWIDGET_ID, id);
            LauncherAppWidgetProviderInfo provider = resolve(id, identity.getComponent(), args.user);
            boolean available = provider != null && home.getWorkspace().getWidgetForAppWidgetId(id) == null;
            // L3 awb(): a city belongs to this pending drop, before any Home placement.
            boolean localClock = provider != null && provider.configure == null
                    && new ComponentName(home, WeatherClock.class).equals(provider.provider);
            WidgetDrop.Next next = WidgetDrop.afterResult(id, returned, accepted,
                    available, vacant(args), localClock || (provider != null && provider.configure != null),
                    args.getRequestCode() == CONFIGURE);
            if (next == WidgetDrop.Next.CONFIGURE) {
                home.setWaitingForResult(PendingRequestArgs.forIntent(CONFIGURE, identity, args));
                if (localClock) {
                    home.startActivityForResult(WeatherClock.configuration(home, id), CONFIGURE);
                } else {
                    host.startAppWidgetConfigureActivityForResult(home, id, 0, CONFIGURE, null);
                }
                return;
            }
            if (next == WidgetDrop.Next.PLACE) {
                LauncherAppWidgetInfo item = new LauncherAppWidgetInfo(id, provider.provider);
                item.copyFrom(args);
                item.itemType = LauncherSettings.Favorites.ITEM_TYPE_APPWIDGET;
                AppWidgetHostView view = create(item, provider);
                home.getModelWriter().editPlacement(() -> home.getModelWriter().addItemToDatabase(
                        item, item.container, item.screenId, item.cellX, item.cellY));
                placed = true;
                home.getWorkspace().addInScreen(view, item);
                view.announceForAccessibility(home.getText(R.string.item_added_to_workspace));
            }
        } catch (RuntimeException unavailable) {
            Log.w("Widgets", "Could not complete widget placement");
            if (placed) home.getModel().forceReload();
        }
        finish(id, placed);
    }

    void abandon(PendingRequestArgs args) {
        if (args.getRequestCode() == CONFIGURE_EXISTING) return;
        int id = args.getPendingIntent().getIntExtra(EXTRA_APPWIDGET_ID, INVALID_APPWIDGET_ID);
        if (id > 0) host.deleteAppWidgetId(id);
    }

    /**
     * Snapshot on the UI thread while no consent or configuration is in flight. Compare after
     * earlier writes on the model worker. Never sweep new allocations or hidden profile rows.
     */
    void reconcile() {
        if (home.isWorkspaceLocked()) return;
        int[] candidates;
        try {
            candidates = host.getAppWidgetIds();
        } catch (RuntimeException unavailable) {
            return;
        }
        if (candidates == null || candidates.length == 0) return;
        new Handler(LauncherModel.getWorkerLooper()).post(() -> {
            Set<Integer> saved = new HashSet<>();
            try (Cursor rows = home.getContentResolver().query(Favorites.CONTENT_URI,
                    new String[]{Favorites.APPWIDGET_ID}, Favorites.ITEM_TYPE + "=?",
                    new String[]{String.valueOf(Favorites.ITEM_TYPE_APPWIDGET)}, null)) {
                if (rows == null) return;
                while (rows.moveToNext()) saved.add(rows.getInt(0));
            } catch (RuntimeException unavailable) {
                return; // No reliable snapshot, so no deletion.
            }
            home.runOnUiThread(() -> {
                for (int id : candidates) if (!saved.contains(id)) host.deleteAppWidgetId(id);
            });
        });
    }

    private void finish(int id, boolean placed) {
        home.setWaitingForResult(null);
        if (!placed) {
            if (id > 0 && home.getWorkspace().getWidgetForAppWidgetId(id) == null) {
                host.deleteAppWidgetId(id);
            }
            Toast.makeText(home, R.string.widget_not_added, Toast.LENGTH_SHORT).show();
        }
        home.getWorkspace().removeExtraEmptyScreenDelayed(true,
                () -> home.exitSpringLoadedDragModeDelayed(placed, 0, null), 0, false);
    }

    private LauncherAppWidgetProviderInfo resolve(int id, ComponentName name, UserHandle user) {
        if (!Process.myUserHandle().equals(user) || id <= 0 || manager == null) return null;
        AppWidgetProviderInfo info = manager.getAppWidgetInfo(id);
        if (info == null || !WidgetDrop.matches(id, host.getAppWidgetIds(), name, info.provider,
                user, info.getProfile(), Process.myUserHandle())) return null;
        return LauncherAppWidgetProviderInfo.fromProviderInfo(home, info);
    }

    /** A missed removal or revoked grant must not leave an interactive, stale RemoteViews. */
    void checkBindings() {
        if (home.isWorkspaceLocked() || home.getDragController().isDragging()) return;
        if (home.getWorkspace().getFirstMatch((candidate, view) -> {
            if (!(candidate instanceof LauncherAppWidgetInfo)
                    || view instanceof PendingAppWidgetHostView) return false;
            LauncherAppWidgetInfo item = (LauncherAppWidgetInfo) candidate;
            try {
                return resolve(item.appWidgetId, item.providerName, item.user) == null;
            } catch (RuntimeException unavailable) {
                return true;
            }
        }) != null) home.getModel().forceReload();
    }

    private AppWidgetHostView create(LauncherAppWidgetInfo item, LauncherAppWidgetProviderInfo info) {
        item.minSpanX = info.minSpanX;
        item.minSpanY = info.minSpanY;
        AppWidgetHostView view = host.createView(home, item.appWidgetId, info);
        home.prepareAppWidget(view, item);
        return view;
    }

    AppWidgetHostView inflate(LauncherAppWidgetInfo item, boolean safeMode) {
        try {
            if (!safeMode && item.restoreStatus == LauncherAppWidgetInfo.RESTORE_COMPLETED
                    && home.getWorkspace().getWidgetForAppWidgetId(item.appWidgetId) == null) {
                LauncherAppWidgetProviderInfo info =
                        resolve(item.appWidgetId, item.providerName, item.user);
                if (info != null) return create(item, info);
            }
        } catch (RuntimeException unavailable) {
            Log.w("Widgets", "Unable to display this provider");
        }
        // Preserve the favorite and its entire rectangle. No automatic rebind or market link.
        boolean canConfigure = false;
        if (!safeMode) {
            try {
                canConfigure = configurableProvider(item) != null;
            } catch (RuntimeException unavailable) {
                Log.w("Widgets", "Could not inspect pending widget configuration");
            }
        }
        PendingAppWidgetHostView view = new PendingAppWidgetHostView(home, item,
                LauncherAppState.getInstance(home).getIconCache(), !canConfigure);
        if (!canConfigure) view.setContentDescription(home.getText(R.string.widget_unavailable));
        home.prepareAppWidget(view, item);
        return view;
    }
}
