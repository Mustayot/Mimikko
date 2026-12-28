package org.mimikko.launcher.assistant;

import android.content.Context;
import android.view.View;

import java.util.function.BooleanSupplier;

import org.mimikko.launcher.companion.ClassicWardrobeEntry;

/** Opens the existing offline Assistant on the originating local page, not off-screen P9. */
public final class MyAssistantWorkspaceEntry {
    /** Navigation only: no dialog, draft, renderer lease or preference value. */
    public enum ReturnPage {
        PROFILE, SETTINGS, REMINDERS;

        boolean includesSettings() { return this != PROFILE; }
    }

    private static final BooleanSupplier RESET_UNAVAILABLE = () -> false;

    private final Context home;
    private MyAssistantRoute route;
    private View coveredSurface;
    private int coveredSettingsScroll, coveredProfileScroll, coveredReminderScroll;

    public MyAssistantWorkspaceEntry(Context home) {
        this.home = home;
    }

    public boolean open(View page) {
        return mount(page, null, null, ReturnPage.PROFILE, 0, 0, 0);
    }

    public boolean openForeground(View page, ClassicWardrobeEntry profile, BooleanSupplier reset) {
        return mount(page, profile, reset == null ? RESET_UNAVAILABLE : reset, ReturnPage.PROFILE, 0, 0, 0);
    }

    public boolean reopenForeground(View page, ClassicWardrobeEntry profile, BooleanSupplier reset,
            ReturnPage destination) {
        // An unavailable M128 reset is still M128, never the Home reset path.
        int scroll = destination != null && destination.includesSettings() && page == coveredSurface
                ? coveredSettingsScroll : 0;
        int reminders = destination == ReturnPage.REMINDERS && page == coveredSurface
                ? coveredReminderScroll : 0;
        return mount(page, profile, reset == null ? RESET_UNAVAILABLE : reset, destination, scroll,
                page == coveredSurface ? coveredProfileScroll : 0, reminders);
    }

    private boolean mount(View page, ClassicWardrobeEntry profile, BooleanSupplier foregroundReset,
            ReturnPage destination, int scroll, int profileScroll, int reminderScroll) {
        if (destination == null || page == null || !page.isAttachedToWindow() || !page.isShown()
                || !page.hasWindowFocus()) return false;
        dispose();
        route = new MyAssistantRoute(home, page, profile, foregroundReset);
        try {
            route.open(destination, scroll, profileScroll, reminderScroll);
            return true;
        } catch (RuntimeException unavailable) {
            dispose();
            return false;
        }
    }

    public ReturnPage pauseForReturn() {
        if (route == null) return null; // An earlier cover can still be waiting for focus.
        ReturnPage destination = route.returnPage();
        int scroll = destination != null && destination.includesSettings() ? route.settingsScrollForReturn() : 0;
        int profileScroll = destination != null ? route.profileScrollForReturn() : 0;
        int reminders = destination == ReturnPage.REMINDERS ? route.reminderScrollForReturn() : 0;
        View origin = scroll > 0 || profileScroll > 0 || reminders > 0 ? route.source() : null;
        dispose();
        coveredSurface = origin;
        coveredSettingsScroll = scroll;
        coveredProfileScroll = profileScroll;
        coveredReminderScroll = reminders;
        return destination;
    }

    public void dispose() {
        coveredSurface = null;
        coveredSettingsScroll = coveredProfileScroll = coveredReminderScroll = 0;
        MyAssistantRoute previous = route;
        route = null;
        if (previous != null) previous.dispose();
    }
}
