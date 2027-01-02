package com.android.launcher3.model;

import android.content.Context;

import com.android.launcher3.AllAppsList;
import com.android.launcher3.ConfirmedShortcutPin;
import com.android.launcher3.LauncherAppState;
import com.android.launcher3.WidgetPinDestination;
import com.android.launcher3.ManualPinPageLanding;

import org.mimikko.launcher.HomeChoice;

/** One actual accepted shortcut may append exactly its selected temporary page. */
public final class ManualNewPageShortcutTask extends BaseModelUpdateTask {
    private final ConfirmedShortcutPin pin;
    private final WidgetPinDestination destination;
    private boolean attempted;

    public ManualNewPageShortcutTask(ConfirmedShortcutPin pin, WidgetPinDestination destination) {
        this.pin = pin;
        this.destination = destination;
    }

    @Override public void execute(LauncherAppState app, BgDataModel data, AllAppsList apps) {
        if (attempted) return;
        attempted = true;
        Context context = app.getContext();
        boolean committed = false;
        try {
            synchronized (data) {
                if (pin == null || destination == null || !destination.isNewPage()
                        || destination.spanX != 1 || destination.spanY != 1
                        || data.companionTopology != null || !HomeChoice.held(context)
                        || !pin.isStillPinned(context)) return;
                if (!getModelWriter().addConfirmedPinOnNewPage(pin, destination)) return;
                committed = true;
            }
        } catch (RuntimeException unavailable) {
            // A failed assertion or uncertain write never hunts another screen.
            app.getModel().forceReload();
            return;
        } finally {
            ManualPinPageLanding.shortcutFinished(destination, pin, committed ? pin.screenId : -1);
        }
        app.getModel().forceReload();
    }
}
