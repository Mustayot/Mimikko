package com.android.launcher3.model;

import android.content.Context;

import com.android.launcher3.AllAppsList;
import com.android.launcher3.ConfirmedShortcutPin;
import com.android.launcher3.ItemInfo;
import com.android.launcher3.LauncherAppState;
import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.ShortcutDockDestination;

import org.mimikko.launcher.HomeChoice;

/** A one-use native model task for an already accepted shortcut and an exact dock rank. */
public final class ManualShortcutDockTask extends BaseModelUpdateTask {
    private final ConfirmedShortcutPin pin;
    private final ShortcutDockDestination destination;
    private boolean attempted;

    public ManualShortcutDockTask(ConfirmedShortcutPin pin, ShortcutDockDestination destination) {
        this.pin = pin;
        this.destination = destination;
    }

    @Override public void execute(LauncherAppState app, BgDataModel data, AllAppsList apps) {
        if (attempted) return;
        attempted = true;
        Context context = app.getContext();
        synchronized (data) {
            if (pin == null || destination == null || data.companionTopology != null
                    || !destination.matches(app.getInvariantDeviceProfile())
                    || !HomeChoice.held(context) || !pin.isStillPinned(context)) return;
            for (ItemInfo item : data.itemsIdMap) {
                if (item.container == Favorites.CONTAINER_HOTSEAT
                        && item.screenId == destination.rank) return;
            }
            try {
                if (!pin.isStillPinned(context) || !HomeChoice.held(context)
                        || !destination.matches(app.getInvariantDeviceProfile())
                        || !getModelWriter().addConfirmedDockShortcut(pin, destination.rank)) return;
            } catch (RuntimeException unavailable) {
                app.getModel().forceReload();
                return;
            }
        }
        // Rebind from the committed native database rather than animating the dock rank
        // as if it were a workspace page, or binding an icon on a newly occupied view.
        app.getModel().forceReload();
    }
}
