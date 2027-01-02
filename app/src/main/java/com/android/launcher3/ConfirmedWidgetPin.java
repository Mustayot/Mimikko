package com.android.launcher3;

import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.pm.LauncherApps;
import android.database.Cursor;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;
import android.util.Pair;

import com.android.launcher3.LauncherSettings.Favorites;

import org.mimikko.launcher.HomeChoice;
import org.mimikko.launcher.assistant.WeatherClock;

import java.util.ArrayList;
import java.util.List;
import java.util.Set;

/** M115 accepted widget receipt on the existing native installation model worker. */
public final class ConfirmedWidgetPin extends LauncherAppWidgetInfo {
    private final WidgetPinOwnership.Claim claim;
    private boolean committed;

    private ConfirmedWidgetPin(WidgetPinOwnership.Claim claim,
            LauncherAppWidgetProviderInfo provider) {
        super(claim.target.id, provider.provider);
        this.claim = claim;
        user = Process.myUserHandle();
        spanX = claim.target.spanX;
        spanY = claim.target.spanY;
        minSpanX = provider.minSpanX;
        minSpanY = provider.minSpanY;
    }

    public static boolean hasWork(Context context) {
        try {
            WidgetPinOwnership owner = WidgetPinRequestController.owner(context);
            return !owner.queued().isEmpty() || !owner.interrupted().isEmpty();
        } catch (RuntimeException unreadable) {
            return false;
        }
    }

    static Set<Integer> protectedIds(Context context) {
        return WidgetPinRequestController.owner(context).protectedIds();
    }

    /** Called by LazyShortcutsProvider.get, not by its UI-side queue drain. */
    public static List<Pair<ItemInfo, Object>> claimReady(Context context) {
        List<Pair<ItemInfo, Object>> result = new ArrayList<>();
        WidgetPinOwnership owner = WidgetPinRequestController.owner(context);
        try {
            for (WidgetPinOwnership.Receipt interrupted : owner.interrupted()) {
                owner.retireInterrupted(interrupted, id -> WidgetPinRequestController.discardUnused(context,id));
            }
            for (WidgetPinOwnership.Receipt ready : owner.queued()) {
                WidgetPinOwnership.Claim claim = owner.claim(ready);
                if (claim == null) continue;
                boolean handed = false;
                try {
                    LauncherAppWidgetProviderInfo provider = resolve(context, claim.target);
                    if (provider != null && unused(context, claim.target.id)) {
                        result.add(Pair.create((ItemInfo)new ConfirmedWidgetPin(claim,provider),(Object)provider));
                        handed = true;
                    }
                } finally {
                    if (!handed) settle(context,claim,false);
                }
            }
        } catch (RuntimeException unavailable) {
            // Do not consume other receipts after an ambiguous read/write. Already-handed
            // claims belong to the model's terminal disposition path.
        }
        return result;
    }

    public WidgetPinDestination destination() { return claim.target.destination; }

    public boolean isStillBound(Context context) {
        try {
            return WidgetPinRequestController.owner(context).owns(claim)
                    && resolve(context, claim.target) != null
                    && unused(context, claim.target.id);
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    /** Called only after the worker's synchronous durable/model commit is established. */
    public void markCommitted() {
        committed = true;
        if (destination() != null && destination().isNewPage()) {
            ManualPinPageLanding.widgetFinished(destination(), appWidgetId, screenId);
        }
    }

    public void finish(Context context) {
        if (!committed && destination() != null && destination().isNewPage()) {
            ManualPinPageLanding.widgetFinished(destination(), appWidgetId, -1);
        }
        settle(context, claim, committed);
    }

    private static void settle(Context context, WidgetPinOwnership.Claim claim, boolean committed) {
        try {
            WidgetPinRequestController.owner(context).finish(claim, committed,
                    id -> WidgetPinRequestController.discardUnused(context,id));
        } catch (RuntimeException uncertain) {
            // A durable CLAIMED receipt is never an instruction to place again.
        }
    }

    private static boolean unused(Context context,int id) {
        try (Cursor rows = context.getContentResolver().query(Favorites.CONTENT_URI,
                new String[]{Favorites.APPWIDGET_ID}, Favorites.ITEM_TYPE + "=? AND "
                        + Favorites.APPWIDGET_ID + "=?", new String[]{
                        String.valueOf(Favorites.ITEM_TYPE_APPWIDGET),String.valueOf(id)},null)) {
            return rows != null && !rows.moveToFirst();
        }
    }

    private static LauncherAppWidgetProviderInfo resolve(Context context, WidgetPinOwnership.Receipt r) {
        UserManager users = context.getSystemService(UserManager.class);
        LauncherApps apps = context.getSystemService(LauncherApps.class);
        AppWidgetManager manager = AppWidgetManager.getInstance(context);
        UserHandle user = Process.myUserHandle();
        if (users == null || apps == null || manager == null || !users.isUserUnlocked()
                || !HomeChoice.held(context) || users.getSerialNumberForUser(user) != r.profile) return null;
        ComponentName provider = ComponentName.unflattenFromString(r.provider);
        if (provider == null || !apps.isPackageEnabled(provider.getPackageName(),user)
                || WeatherClock.isLocalProvider(context,provider)) return null;
        AppWidgetProviderInfo actual = manager.getAppWidgetInfo(r.id);
        if (actual == null || !WidgetDrop.matches(r.id,new LauncherAppWidgetHost(context).getAppWidgetIds(),
                provider,actual.provider,user,actual.getProfile(),user)) return null;
        LauncherAppWidgetProviderInfo info = LauncherAppWidgetProviderInfo.fromProviderInfo(context,actual);
        InvariantDeviceProfile grid = LauncherAppState.getIDP(context);
        WidgetPinDestination destination = r.destination;
        if (destination != null && (destination.columns != grid.numColumns
                || destination.rows != grid.numRows)) return null;
        int minX = (info.resizeMode & AppWidgetProviderInfo.RESIZE_HORIZONTAL) != 0
                ? info.minSpanX : info.spanX;
        int minY = (info.resizeMode & AppWidgetProviderInfo.RESIZE_VERTICAL) != 0
                ? info.minSpanY : info.spanY;
        return !info.isCustomWidget && minX > 0 && minY > 0 && r.spanX >= minX && r.spanY >= minY
                && r.spanX <= grid.numColumns && r.spanY <= grid.numRows ? info : null;
    }
}
