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
import android.view.View;
import android.widget.Toast;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.compat.AppWidgetManagerCompat;
import com.android.launcher3.compat.UserManagerCompat;
import com.android.launcher3.util.PendingRequestArgs;
import com.android.launcher3.widget.PendingAddWidgetInfo;
import com.android.launcher3.widget.WidgetHostViewLoader;

import org.mimikko.launcher.assistant.WeatherClock;

import java.util.HashMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/** Current-profile Android widgets only. App-owned cards never enter this path. */
final class HostedWidgets {
    private static final int BIND = 11;
    private static final int CONFIGURE = 5;
    private static final int REBIND_EXISTING = 12;
    private static final int CONFIGURE_EXISTING = 13;
    private static final String OLD_WIDGET_ID = "org.mimikko.launcher.previousWidgetId";
    private static final String OLD_WIDGET_STATUS = "org.mimikko.launcher.previousWidgetStatus";
    // UI-thread leases protect only our newly allocated IDs across Activity recreation.
    private static final Set<Integer> REBIND_PROMPTS = new HashSet<>();
    // Favorite row -> allocation. Keep a settled tap on that still-pending view
    // from opening another system dialog while its accepted write is outstanding.
    private static final Map<Long, Integer> REBIND_WRITES = new HashMap<>();
    private static final Set<Integer> REBIND_DISCARDS = new HashSet<>();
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
        return code == BIND || code == CONFIGURE || code == REBIND_EXISTING
                || code == CONFIGURE_EXISTING || ManualWidgetPinConsent.handles(code);
    }

    private boolean vacant(ItemInfo item, ComponentName provider) {
        if (item.container != LauncherSettings.Favorites.CONTAINER_DESKTOP || item.screenId < 0
                || item.spanX <= 0 || item.spanY <= 0 || !Process.myUserHandle().equals(item.user)
                || home.isWorkspaceLoading()) return false;
        CellLayout layout = home.getWorkspace().getScreenWithId(item.screenId);
        if (layout == null) return false;
        // Recheck the current grid after system binding and city configuration. Do not
        // reshape the accepted drop or change the span on any already saved widget.
        if (WeatherClock.isHorizontalProvider(home, provider)
                && (layout.getCountX() < WeatherClock.HORIZONTAL_MIN_COLUMNS || item.cellX != 0
                    || item.spanX != layout.getCountX() || item.spanY != 1)) return false;
        return layout.isRegionVacant(item.cellX, item.cellY, item.spanX, item.spanY);
    }

    void begin(PendingAddWidgetInfo item) {
        int id = INVALID_APPWIDGET_ID;
        PendingRequestArgs bound = null;
        try {
            if (manager != null && vacant(item, item.info.provider) && !item.info.isCustomWidget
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
        home.startActivityForResult(request, args.getRequestCode());
        return true;
    }

    void result(PendingRequestArgs args, int code, int result, Intent data) {
        if (ManualWidgetPinConsent.handles(code)) {
            ManualWidgetPinConsent.result(home, args, code, result, data);
            return;
        }
        if (args == null || args.getRequestCode() != code
                || args.getPendingIntent() == null) return;
        if (code == CONFIGURE_EXISTING) {
            finishExisting(args, result == Activity.RESULT_OK, data);
        } else if (code == REBIND_EXISTING) {
            finishRebind(args, result == Activity.RESULT_OK, data);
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
                if (REBIND_WRITES.containsKey(item.id)) return;
                if (configurableProvider(item) != null && home.getModel().isCurrentCallbacks(home)
                        && home.canOpenHomeMenu() && view.isShown() && view.hasWindowFocus()
                        && home.getWorkspace().getScreenIdForPageIndex(home.getWorkspace().getCurrentPage()) == item.screenId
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
                } else if (beginRebind(view, item)) {
                    return;
                }
            }
        } catch (RuntimeException unavailable) {
            Log.w("Widgets", "Could not validate pending widget configuration");
        }
        Toast.makeText(home, R.string.widget_unavailable, Toast.LENGTH_LONG).show();
    }

    private LauncherAppWidgetProviderInfo reconnectProvider(LauncherAppWidgetInfo item) {
        if (manager == null || item.id < 0 || item.itemType != Favorites.ITEM_TYPE_APPWIDGET
                || item.container != Favorites.CONTAINER_DESKTOP || item.screenId < 0
                || item.cellX < 0 || item.cellY < 0 || item.spanX <= 0 || item.spanY <= 0
                || !Process.myUserHandle().equals(item.user) || item.providerName == null
                || item.bindOptions != null
                || item.hasRestoreFlag(LauncherAppWidgetInfo.FLAG_DIRECT_CONFIG)
                || resolve(item.appWidgetId, item.providerName, item.user) != null
                || WeatherClock.isLocalProvider(home, item.providerName)) return null;
        LauncherAppWidgetProviderInfo provider =
                AppWidgetManagerCompat.getInstance(home).findProvider(item.providerName, item.user);
        return fitsRestoredProvider(provider, item) ? provider : null;
    }

    private boolean fitsRestoredProvider(LauncherAppWidgetProviderInfo provider,
            LauncherAppWidgetInfo slot) {
        if (provider == null || provider.isCustomWidget
                || !slot.providerName.equals(provider.provider)
                || !slot.user.equals(provider.getProfile())) return false;
        int w = (provider.resizeMode & AppWidgetProviderInfo.RESIZE_HORIZONTAL) != 0
                ? provider.minSpanX : provider.spanX;
        int h = (provider.resizeMode & AppWidgetProviderInfo.RESIZE_VERTICAL) != 0
                ? provider.minSpanY : provider.spanY;
        return slot.spanX >= w && slot.spanY >= h;
    }

    private boolean beginRebind(PendingAppWidgetHostView view, LauncherAppWidgetInfo item) {
        Workspace workspace = home.getWorkspace();
        if (!home.canOpenHomeMenu() || !view.isShown() || !view.hasWindowFocus()
                || workspace.getScreenIdForPageIndex(workspace.getCurrentPage()) != item.screenId
                || workspace.getHomescreenIconByItemId(item.id) != view
                || view.getTag() != item) return false;
        LauncherAppWidgetProviderInfo provider = reconnectProvider(item);
        if (provider == null) return false;
        int allocated = INVALID_APPWIDGET_ID;
        boolean ownsAllocation = false;
        try {
            PendingAddWidgetInfo optionsFor = new PendingAddWidgetInfo(provider);
            optionsFor.spanX = item.spanX;
            optionsFor.spanY = item.spanY;
            Bundle options = WidgetHostViewLoader.getDefaultOptionsForWidget(home, optionsFor);
            allocated = host.allocateAppWidgetId();
            if (allocated > 0 && !ownsRebindAllocation(allocated)) {
                ownsAllocation = REBIND_PROMPTS.add(allocated);
            }
            if (ownsAllocation && allocated != item.appWidgetId) {
                Intent identity = new Intent().setComponent(item.providerName)
                        .putExtra(EXTRA_APPWIDGET_ID, allocated).putExtra(SLOT_ID, item.id)
                        .putExtra(OLD_WIDGET_ID, item.appWidgetId)
                        .putExtra(OLD_WIDGET_STATUS, item.restoreStatus);
                PendingRequestArgs args = PendingRequestArgs.forIntent(REBIND_EXISTING, identity, item);
                // Never silently bind a recovered row, even when this launcher has a prior grant.
                if (requestConsent(args, allocated, item.providerName, options)) return true;
            }
        } catch (RuntimeException unavailable) {
            Log.w("Widgets", "Could not open existing widget binding");
        }
        home.setWaitingForResult(null);
        if (ownsAllocation) discardRebindAllocation(allocated);
        return false;
    }

    private LauncherAppWidgetInfo originalRebindSlot(PendingRequestArgs args, Intent identity) {
        long slot = identity.getLongExtra(SLOT_ID, -1);
        if (slot < 0 || !Process.myUserHandle().equals(args.user)) return null;
        View view = home.getWorkspace().getHomescreenIconByItemId(slot);
        if (!(view instanceof PendingAppWidgetHostView)
                || !(view.getTag() instanceof LauncherAppWidgetInfo)) return null;
        LauncherAppWidgetInfo item = (LauncherAppWidgetInfo) view.getTag();
        boolean unchanged = item.id == slot && item.user.equals(args.user)
                && item.container == args.container && item.screenId == args.screenId
                && item.cellX == args.cellX && item.cellY == args.cellY
                && item.spanX == args.spanX && item.spanY == args.spanY
                && item.appWidgetId == identity.getIntExtra(OLD_WIDGET_ID, Integer.MIN_VALUE)
                && item.restoreStatus == identity.getIntExtra(OLD_WIDGET_STATUS, -1)
                && item.providerName.equals(identity.getComponent());
        return unchanged && reconnectProvider(item) != null ? item : null;
    }

    private void finishRebind(PendingRequestArgs args, boolean accepted, Intent data) {
        Intent identity = args.getPendingIntent();
        int allocated = identity.getIntExtra(EXTRA_APPWIDGET_ID, INVALID_APPWIDGET_ID);
        if (REBIND_WRITES.containsValue(allocated) || REBIND_DISCARDS.contains(allocated)) {
            home.setWaitingForResult(null);
            return;
        }
        REBIND_PROMPTS.remove(allocated);
        try {
            int returned = data == null ? allocated : data.getIntExtra(EXTRA_APPWIDGET_ID, allocated);
            if (accepted && allocated > 0 && allocated == returned && !home.isFinishing()
                    && !home.isDestroyed() && !home.getPackageManager().isSafeMode()) {
                LauncherAppWidgetInfo item = originalRebindSlot(args, identity);
                LauncherAppWidgetProviderInfo bound = item == null ? null
                        : resolve(allocated, item.providerName, item.user);
                if (item != null && allocated != item.appWidgetId && fitsRestoredProvider(bound, item)) {
                    ComponentName configure = bound.configure;
                    View owner = home.getWorkspace().getHomescreenIconByItemId(item.id);
                    long serial = UserManagerCompat.getInstance(home).getSerialNumberForUser(item.user);
                    if (serial >= 0) {
                        WidgetRestoreSlot slot = new WidgetRestoreSlot(item, serial,
                                args.companionDestinationRevision(), configure != null);
                        if (REBIND_WRITES.putIfAbsent(slot.id, allocated) == null) {
                            try {
                                // Retire the system stage only after the exact saved slot owns
                                // the accepted write. Other slots remain independently usable.
                                home.setWaitingForResult(null);
                                home.getModelWriter().rebindHostedWidget(slot, allocated,
                                        () -> {
                                            LauncherAppWidgetProviderInfo current = resolve(allocated,
                                                    identity.getComponent(), args.user);
                                            return fitsRestoredProvider(current, item)
                                                    && java.util.Objects.equals(configure, current.configure);
                                        },
                                        committed -> home.runOnUiThread(() -> finishRebindWrite(
                                                slot.id, allocated, committed, args, owner, item, configure)));
                                return;
                            } catch (RuntimeException unavailable) {
                                REBIND_WRITES.remove(slot.id, allocated);
                                throw unavailable;
                            }
                        }
                    }
                }
            }
        } catch (RuntimeException unavailable) {
            Log.w("Widgets", "Could not finish existing widget binding");
        }
        home.setWaitingForResult(null);
        discardRebindAllocation(allocated);
        if (accepted) showReconnectFailure();
    }

    private void finishRebindWrite(long slot, int id, boolean committed, PendingRequestArgs consent,
            View owner, LauncherAppWidgetInfo item, ComponentName configure) {
        if (!REBIND_WRITES.remove(slot, id)) return;
        if (committed) {
            // The ID is now durable even if Home was replaced or Android refuses to open setup.
            // A fresh visible placeholder can retry the same binding on its next explicit tap.
            if (configure != null && tryConfigureReconnected(consent, owner, item, id, configure)) return;
            home.getModel().forceReload();
        } else {
            discardRebindAllocation(id);
            showReconnectFailure();
        }
    }

    private boolean tryConfigureReconnected(PendingRequestArgs consent, View owner,
            LauncherAppWidgetInfo item, int id, ComponentName configure) {
        if (!(owner instanceof PendingAppWidgetHostView) || home.isFinishing() || home.isDestroyed()
                || !home.getModel().isCurrentCallbacks(home) || !home.canOpenHomeMenu()
                || !owner.isAttachedToWindow() || !owner.isShown() || !owner.hasWindowFocus()
                || home.getPackageManager().isSafeMode() || owner.getTag() != item
                || home.getWorkspace().getHomescreenIconByItemId(item.id) != owner
                || home.getWorkspace().getScreenIdForPageIndex(home.getWorkspace().getCurrentPage())
                        != consent.screenId || item.screenId != consent.screenId
                || item.container != consent.container || item.cellX != consent.cellX
                || item.cellY != consent.cellY || item.spanX != consent.spanX || item.spanY != consent.spanY
                || item.appWidgetId != id || item.id != consent.getPendingIntent().getLongExtra(SLOT_ID, -1)
                || !consent.user.equals(item.user)
                || !consent.getPendingIntent().getComponent().equals(item.providerName)) return false;
        boolean staged = false;
        try {
            LauncherAppWidgetProviderInfo live = configurableProvider(item);
            if (live == null || !configure.equals(live.configure)) return false;
            PendingRequestArgs next = PendingRequestArgs.forIntent(CONFIGURE_EXISTING,
                    new Intent().setComponent(item.providerName)
                            .putExtra(EXTRA_APPWIDGET_ID, id).putExtra(SLOT_ID, item.id), item);
            home.setWaitingForResult(next);
            staged = true;
            if (next.companionDestinationRevision() == consent.companionDestinationRevision()) {
                host.startAppWidgetConfigureActivityForResult(home, id, 0, CONFIGURE_EXISTING, null);
                return true;
            }
        } catch (RuntimeException unavailable) {
            Log.w("Widgets", "Could not continue existing widget configuration");
        }
        if (staged) home.setWaitingForResult(null);
        return false;
    }

    private void showReconnectFailure() {
        if (!home.isFinishing() && !home.isDestroyed()) {
            Toast.makeText(home, R.string.widget_reconnect_failed, Toast.LENGTH_SHORT).show();
        }
    }

    private static boolean ownsRebindAllocation(int id) {
        return REBIND_PROMPTS.contains(id) || REBIND_WRITES.containsValue(id) || REBIND_DISCARDS.contains(id);
    }

    private void discardRebindAllocation(int id) {
        if (id <= 0 || REBIND_WRITES.containsValue(id) || !REBIND_DISCARDS.add(id)) return;
        REBIND_PROMPTS.remove(id);
        if (!new Handler(LauncherModel.getWorkerLooper()).post(() -> {
            boolean unreferenced = false;
            try (Cursor rows = home.getContentResolver().query(Favorites.CONTENT_URI,
                    new String[]{Favorites._ID}, Favorites.APPWIDGET_ID + "=? AND "
                            + Favorites.ITEM_TYPE + "=?",
                    new String[]{Integer.toString(id), Integer.toString(Favorites.ITEM_TYPE_APPWIDGET)},
                    null)) {
                unreferenced = rows != null && !rows.moveToFirst();
            } catch (RuntimeException unavailable) {
                // Without a reliable durable reference check, never delete a widget ID.
            }
            boolean discard = unreferenced;
            home.runOnUiThread(() -> {
                try {
                    if (discard && !REBIND_WRITES.containsValue(id)) host.deleteAppWidgetId(id);
                } catch (RuntimeException unavailable) {
                    Log.w("Widgets", "Could not release unused widget allocation");
                } finally {
                    REBIND_DISCARDS.remove(id);
                }
            });
        })) REBIND_DISCARDS.remove(id);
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
            // The row can move or be parked after Android returns but before the worker writes.
            // Finalize only this bound ID/slot/status at the receipt's own topology revision.
            long serial = UserManagerCompat.getInstance(home).getSerialNumberForUser(item.user);
            if (serial < 0 || home.isFinishing() || home.isDestroyed()
                    || !home.getModel().isCurrentCallbacks(home)) return;
            WidgetRestoreSlot slot = new WidgetRestoreSlot(item, serial,
                    args.companionDestinationRevision(), false);
            if (REBIND_WRITES.putIfAbsent(slot.id, id) != null) return;
            try {
                home.getModelWriter().rebindHostedWidget(slot, id, () -> {
                    LauncherAppWidgetProviderInfo provider = resolve(id, identity.getComponent(), args.user);
                    return provider != null && provider.configure != null;
                }, committed -> home.runOnUiThread(() -> {
                    if (!REBIND_WRITES.remove(slot.id, id)) return;
                    // A failed final CAS never discards the ID: this was an existing durable binding.
                    if (!committed) return;
                    if (home.getModel().isCurrentCallbacks(home) && !home.isFinishing()
                            && !home.isDestroyed() && home.getWorkspace().getWidgetForAppWidgetId(id) == view
                            && view.getTag() == item && item.restoreStatus == LauncherAppWidgetInfo.RESTORE_COMPLETED
                            && home.removeItem(view, item, false)) home.bindAppWidget(item);
                    else home.getModel().forceReload();
                }));
            } catch (RuntimeException unavailable) {
                REBIND_WRITES.remove(slot.id, id);
                throw unavailable;
            }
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
                    && WeatherClock.isLocalProvider(home, provider.provider);
            WidgetDrop.Next next = WidgetDrop.afterResult(id, returned, accepted,
                    available, vacant(args, identity.getComponent()),
                    localClock || (provider != null && provider.configure != null),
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
                if (localClock && args.getRequestCode() == CONFIGURE
                        && WeatherClock.isHorizontalProvider(home, provider.provider)) {
                    item.setPlacementOptions(home, LauncherAppWidgetInfo.OPTION_FIXED_WEATHER_FOOTPRINT);
                }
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

    /**
     * The role may be parked, not deleted. Use the same serialized favorite check as a rebind
     * discard before releasing any ID, including an ordinary bind/configure allocation.
     */
    void abandonForCompanionEpoch(PendingRequestArgs args) {
        if (ManualWidgetPinConsent.handles(args.getRequestCode())) {
            ManualWidgetPinConsent.abandon(home, args);
            return;
        }
        if (args.getRequestCode() == CONFIGURE_EXISTING || !Process.myUserHandle().equals(args.user)) return;
        Intent identity = args.getPendingIntent();
        if (identity != null) discardRebindAllocation(
                identity.getIntExtra(EXTRA_APPWIDGET_ID, INVALID_APPWIDGET_ID));
    }

    void abandon(PendingRequestArgs args) {
        if (ManualWidgetPinConsent.handles(args.getRequestCode())) {
            ManualWidgetPinConsent.abandon(home, args);
            return;
        }
        if (args.getRequestCode() == CONFIGURE_EXISTING) return;
        int id = args.getPendingIntent().getIntExtra(EXTRA_APPWIDGET_ID, INVALID_APPWIDGET_ID);
        if (args.getRequestCode() == REBIND_EXISTING) discardRebindAllocation(id);
        else if (id > 0) host.deleteAppWidgetId(id);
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
        Set<Integer> rebinds = new HashSet<>(REBIND_PROMPTS);
        try { rebinds.addAll(ConfirmedWidgetPin.protectedIds(home)); }
        catch (RuntimeException unreadable) { return; }
        rebinds.addAll(REBIND_WRITES.values());
        rebinds.addAll(REBIND_DISCARDS);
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
                for (int id : candidates) {
                    if (!saved.contains(id) && !rebinds.contains(id) && !ownsRebindAllocation(id)
                            && !ownsConfirmedWidgetPin(id)) {
                        host.deleteAppWidgetId(id);
                    }
                }
            });
        });
    }

    private boolean ownsConfirmedWidgetPin(int id) {
        try { return ConfirmedWidgetPin.protectedIds(home).contains(id); }
        catch (RuntimeException unreadable) { return true; }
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
        // The original full-row dimension is not negotiable on an already placed move.
        item.minSpanX = item.hasFixedWeatherFootprint() ? item.spanX : info.minSpanX;
        item.minSpanY = item.hasFixedWeatherFootprint() ? item.spanY : info.minSpanY;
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
        boolean canReconnect = false;
        if (!safeMode) {
            try {
                canConfigure = configurableProvider(item) != null;
                canReconnect = !canConfigure && reconnectProvider(item) != null;
            } catch (RuntimeException unavailable) {
                Log.w("Widgets", "Could not inspect pending widget configuration");
            }
        }
        PendingAppWidgetHostView view = new PendingAppWidgetHostView(home, item,
                LauncherAppState.getInstance(home).getIconCache(), !canConfigure && !canReconnect,
                canReconnect);
        if (canReconnect) view.setContentDescription(home.getText(R.string.widget_reconnect));
        else if (!canConfigure) view.setContentDescription(home.getText(R.string.widget_unavailable));
        home.prepareAppWidget(view, item);
        return view;
    }
}
