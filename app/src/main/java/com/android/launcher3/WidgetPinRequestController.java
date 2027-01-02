package com.android.launcher3;

import android.app.Activity;
import android.appwidget.AppWidgetManager;
import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.LauncherApps;
import android.content.pm.LauncherApps.PinItemRequest;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.database.Cursor;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.UserHandle;
import android.os.UserManager;

import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.widget.PendingAddWidgetInfo;
import com.android.launcher3.widget.WidgetHostViewLoader;

import org.mimikko.launcher.HomeChoice;
import org.mimikko.launcher.assistant.WeatherClock;

import java.util.function.BooleanSupplier;

/** The Android side of a current-profile M115 request. Nothing here grants Home or widget access. */
public final class WidgetPinRequestController {
    public enum Next { FAILED, CONSENT, QUEUED, RETRY }

    private static WidgetPinOwnership owner;
    static synchronized WidgetPinOwnership owner(Context context) {
        if (owner == null) owner = new WidgetPinOwnership(new WidgetPinReceiptStore(context));
        return owner;
    }

    static final class Target {
        final LauncherAppWidgetProviderInfo info;
        final ComponentName provider;
        final UserHandle user;
        final long profile;
        final int spanX, spanY;
        final String label;

        Target(LauncherAppWidgetProviderInfo info, long profile, int spanX, int spanY, String label) {
            this.info = info;
            this.provider = info.provider;
            this.user = info.getProfile();
            this.profile = profile;
            this.spanX = spanX;
            this.spanY = spanY;
            this.label = label;
        }

        boolean same(Target current) {
            return current != null && provider.equals(current.provider)
                    && user.equals(current.user)
                    && profile == current.profile && spanX == current.spanX && spanY == current.spanY
                    && label.equals(current.label);
        }
    }

    private final Context context;
    private final LauncherApps apps;
    private final UserManager users;
    private final AppWidgetManager manager;
    private final LauncherAppWidgetHost host;
    private final WidgetPinOwnership ownership;
    private final PinItemRequest request;
    private final Target shown;
    private WidgetPinOwnership.Attempt attempt;
    private Bundle options;
    private Intent consent;
    private boolean finished;
    private boolean started;
    private boolean consentIssued;
    private int consentSequence;
    private java.util.function.IntConsumer manualAccepted;

    public WidgetPinRequestController(Context ownerContext, Intent incoming) {
        context = ownerContext.getApplicationContext();
        apps = context.getSystemService(LauncherApps.class);
        users = context.getSystemService(UserManager.class);
        manager = AppWidgetManager.getInstance(context);
        host = new LauncherAppWidgetHost(context);
        ownership = owner(context);
        request = incoming == null || !LauncherApps.ACTION_CONFIRM_PIN_APPWIDGET.equals(incoming.getAction())
                || apps == null ? null : apps.getPinItemRequest(incoming);
        shown = current();
    }

    private boolean currentHome() {
        return users != null && users.isUserUnlocked() && HomeChoice.held(context);
    }

    private Target current() {
        if (request == null || manager == null || apps == null || !currentHome()
                || request.getRequestType() != PinItemRequest.REQUEST_TYPE_APPWIDGET
                || !request.isValid()) return null;
        AppWidgetProviderInfo raw = request.getAppWidgetProviderInfo(context);
        UserHandle user = Process.myUserHandle();
        if (raw == null || raw.provider == null || !user.equals(raw.getProfile())
                || !apps.isPackageEnabled(raw.provider.getPackageName(), user)
                || WeatherClock.isLocalProvider(context, raw.provider)) return null;
        long serial = users.getSerialNumberForUser(user);
        if (serial < 0) return null;
        LauncherAppWidgetProviderInfo info = LauncherAppWidgetProviderInfo.fromProviderInfo(context, raw);
        InvariantDeviceProfile grid = LauncherAppState.getIDP(context);
        if (info.isCustomWidget || grid.numColumns <= 0 || grid.numRows <= 0
                || info.spanX <= 0 || info.spanY <= 0) return null;
        int minimumX = (info.resizeMode & AppWidgetProviderInfo.RESIZE_HORIZONTAL) != 0
                ? info.minSpanX : info.spanX;
        int minimumY = (info.resizeMode & AppWidgetProviderInfo.RESIZE_VERTICAL) != 0
                ? info.minSpanY : info.spanY;
        if (minimumX <= 0 || minimumY <= 0
                || minimumX > grid.numColumns || minimumY > grid.numRows) return null;
        String label = info.getLabel(context.getPackageManager());
        if (label == null || label.isEmpty()) return null;
        return new Target(info, serial, Math.min(grid.numColumns, info.spanX),
                Math.min(grid.numRows, info.spanY), label);
    }

    public LauncherAppWidgetProviderInfo preview() {
        return shown == null ? null : shown.info;
    }

    public int spanX() { return shown == null ? 0 : shown.spanX; }
    public int spanY() { return shown == null ? 0 : shown.spanY; }

    public boolean valid() {
        try {
            return !finished && shown != null && shown.same(current());
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    public boolean awaitingConsent() {
        return !finished && attempt != null && consent != null && ownership.owns(attempt);
    }

    public Next begin() {
        return begin(null, null);
    }

    // The native Home owns the exact rectangle and must recheck it at admission
    // and result delivery. No Activity/view predicate survives in this controller.
    Next beginManual(WidgetPinDestination destination, BooleanSupplier currentDestination) {
        return beginManual(destination, currentDestination, null);
    }

    Next beginManual(WidgetPinDestination destination, BooleanSupplier currentDestination,
            java.util.function.IntConsumer accepted) {
        if (destination == null || started || !destinationValid(destination, currentDestination)) return Next.FAILED;
        manualAccepted = accepted;
        return begin(destination, currentDestination);
    }

    private boolean destinationValid(WidgetPinDestination destination, BooleanSupplier currentDestination) {
        if (destination == null) return currentDestination == null;
        try {
            InvariantDeviceProfile grid = LauncherAppState.getIDP(context);
            return valid() && currentDestination != null
                    && destination.columns == grid.numColumns && destination.rows == grid.numRows
                    && destination.spanX == shown.spanX && destination.spanY == shown.spanY
                    && currentDestination.getAsBoolean();
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    private Next begin(WidgetPinDestination destination, BooleanSupplier currentDestination) {
        if (started || !valid() || !destinationValid(destination, currentDestination)) return Next.FAILED;
        started = true;
        int freshId = -1;
        try {
            Target current = current();
            if (!shown.same(current)) { cancel(); return Next.FAILED; }
            PendingAddWidgetInfo item = new PendingAddWidgetInfo(current.info);
            item.spanX = shown.spanX;
            item.spanY = shown.spanY;
            options = WidgetHostViewLoader.getDefaultOptionsForWidget(context, item);
            int[] before = host.getAppWidgetIds();
            if (before == null) { cancel(); return Next.FAILED; }
            int id = host.allocateAppWidgetId();
            if (id <= 0 || contains(before, id)) { cancel(); return Next.FAILED; }
            freshId = id;
            if (!contains(host.getAppWidgetIds(), id)) throw new IllegalStateException();
            attempt = ownership.begin(id, shown.provider.flattenToString(),
                    shown.profile, shown.spanX, shown.spanY, destination);
            // A collision with a durable receipt is not our authority to delete.
            freshId = -1;
            if (attempt == null) { cancel(); return Next.FAILED; }
            if (WidgetDrop.bindWithGrant(() -> manager.bindAppWidgetIdIfAllowed(id,
                    shown.user, shown.provider, options))) return complete(id, currentDestination);
            if (valid() && destinationValid(destination, currentDestination)) {
                Intent intent = new Intent(AppWidgetManager.ACTION_APPWIDGET_BIND)
                        .putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id)
                        .putExtra(AppWidgetManager.EXTRA_APPWIDGET_PROVIDER, shown.provider)
                        .putExtra(AppWidgetManager.EXTRA_APPWIDGET_PROVIDER_PROFILE, shown.user)
                        .putExtra(AppWidgetManager.EXTRA_APPWIDGET_OPTIONS, options);
                ResolveInfo target = context.getPackageManager().resolveActivity(intent,
                        PackageManager.MATCH_DEFAULT_ONLY | PackageManager.MATCH_SYSTEM_ONLY);
                if (target != null && target.activityInfo != null && consentSequence < 0xffff) {
                    consentSequence++;
                    consent = intent.setClassName(target.activityInfo.packageName, target.activityInfo.name);
                    return Next.CONSENT;
                }
            }
        } catch (RuntimeException unavailable) {
            // Retire the exact newly allocated ID if failure preceded the receipt owner.
            if (freshId > 0) discardUnused(context, freshId);
        }
        cancel();
        return Next.FAILED;
    }

    /** Take the actual system consent intent once. A returned result owns only this stage. */
    public Intent consentIntent() {
        if (!awaitingConsent() || consentIssued) return null;
        consentIssued = true;
        return new Intent(consent);
    }

    /** A late result for a refused earlier allocation cannot own the next system subrequest. */
    public int consentRequestCode() {
        return awaitingConsent() && consentIssued ? consentSequence : -1;
    }

    public boolean retainConsentVisit() {
        return consentSequence > 0 && valid()
                && (attempt == null || attempt.target.destination == null);
    }

    public Next consentResult(int requestCode, int result, Intent data) {
        if (attempt != null && attempt.target.destination != null) return Next.FAILED;
        return consentResult(requestCode, result, data, null);
    }

    int pendingManualId(WidgetPinDestination destination) {
        return destination != null && awaitingConsent()
                && destination.equals(attempt.target.destination) ? attempt.target.id : -1;
    }

    Next manualConsentResult(WidgetPinDestination destination, int requestCode, int result,
            Intent data, BooleanSupplier currentDestination) {
        if (pendingManualId(destination) <= 0 || currentDestination == null) return Next.FAILED;
        return consentResult(requestCode, result, data, currentDestination);
    }

    private Next consentResult(int requestCode, int result, Intent data,
            BooleanSupplier currentDestination) {
        if (!awaitingConsent() || !consentIssued || requestCode != consentRequestCode()) return Next.FAILED;
        consent = null;
        // The preview confirmation was relinquished at a manual drop. A denial
        // terminates that visit, never returns to Add or launches another prompt.
        if (attempt.target.destination != null && result != Activity.RESULT_OK) {
            cancel();
            return Next.FAILED;
        }
        if (result == Activity.RESULT_CANCELED) {
            // L3 AddItemActivity returns to the same confirmation after the system bind
            // subrequest is refused. Retire only this allocated ID; a new explicit Add
            // is the sole authority to allocate/bind again.
            retireAttempt();
            if (!valid()) {
                cancel();
                return Next.FAILED;
            }
            started = false;
            return Next.RETRY;
        }
        if (result != Activity.RESULT_OK) {
            cancel();
            return Next.FAILED;
        }
        int returned;
        try {
            returned = data == null || !data.hasExtra(AppWidgetManager.EXTRA_APPWIDGET_ID)
                    ? attempt.target.id : data.getIntExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, -1);
        } catch (RuntimeException malformed) {
            returned = -1;
        }
        return complete(returned, currentDestination);
    }

    private Next complete(int returned, BooleanSupplier currentDestination) {
        WidgetPinOwnership.Attempt exact = attempt;
        boolean queued = false;
        try {
            queued = ownership.accept(exact, returned,
                    () -> valid() && liveBinding(exact.target.id)
                            && destinationValid(exact.target.destination, currentDestination),
                    () -> {
                        Bundle result = new Bundle(options);
                        result.putInt(AppWidgetManager.EXTRA_APPWIDGET_ID, exact.target.id);
                        return request.accept(result);
                    }, id -> discardUnused(context, id));
            if (queued) {
                // Visual identity is published before the native queue can consume the durable
                // receipt. A failed optional visual handoff cannot revoke a genuine acceptance.
                try { if (manualAccepted != null) manualAccepted.accept(exact.target.id); }
                catch (RuntimeException unavailable) { }
                try { InstallShortcutReceiver.flushInstallQueue(context); }
                catch (RuntimeException unavailable) { /* The durable receipt remains queued. */ }
            }
            return queued ? Next.QUEUED : Next.FAILED;
        } finally {
            finished = true;
            manualAccepted = null;
            attempt = null;
            consent = null;
            consentIssued = false;
            options = null;
        }
    }

    private boolean liveBinding(int id) {
        AppWidgetProviderInfo actual = manager.getAppWidgetInfo(id);
        return actual != null && WidgetDrop.matches(id, host.getAppWidgetIds(),
                shown.provider, actual.provider, shown.user,
                actual.getProfile(), Process.myUserHandle());
    }

    public void cancel() {
        finished = true;
        manualAccepted = null;
        retireAttempt();
    }

    private void retireAttempt() {
        ownership.cancel(attempt, id -> discardUnused(context, id));
        attempt = null;
        consent = null;
        consentIssued = false;
        options = null;
    }

    static boolean contains(int[] ids, int expected) {
        if (ids == null) return false;
        for (int id : ids) if (id == expected) return true;
        return false;
    }

    /**
     * Only the model worker may decide a newly allocated ID is unused. A query failure,
     * a saved favorite or changed host membership suppresses deletion.
     */
    static void discardUnused(Context context, int id) {
        if (id <= 0) return;
        Runnable clean = () -> {
            try (Cursor rows = context.getContentResolver().query(Favorites.CONTENT_URI,
                    new String[]{Favorites.APPWIDGET_ID}, Favorites.ITEM_TYPE + "=? AND "
                            + Favorites.APPWIDGET_ID + "=?", new String[]{
                            String.valueOf(Favorites.ITEM_TYPE_APPWIDGET), String.valueOf(id)}, null)) {
                if (rows == null || rows.moveToFirst()) return;
                LauncherAppWidgetHost owner = new LauncherAppWidgetHost(context);
                if (contains(owner.getAppWidgetIds(), id)) owner.deleteAppWidgetId(id);
            } catch (RuntimeException unavailable) {
                // An uncertain database read cannot authorize deletion.
            }
        };
        if (Looper.myLooper() == LauncherModel.getWorkerLooper()) clean.run();
        else new Handler(LauncherModel.getWorkerLooper()).post(clean);
    }
}
