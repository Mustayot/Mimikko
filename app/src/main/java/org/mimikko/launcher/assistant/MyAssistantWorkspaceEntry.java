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
    private View coveredSettingsSurface;
    private int coveredSettingsScroll;

    public MyAssistantWorkspaceEntry(Context home) {
        this.home = home;
    }

    public boolean open(View page) {
        return mount(page, null, null, ReturnPage.PROFILE, 0);
    }

    public boolean openForeground(View page, ClassicWardrobeEntry profile, BooleanSupplier reset) {
        return reopenForeground(page, profile, reset, ReturnPage.PROFILE);
    }

    public boolean reopenForeground(View page, ClassicWardrobeEntry profile, BooleanSupplier reset,
            ReturnPage destination) {
        // An unavailable M128 reset is still M128, never the Home reset path.
        int scroll = destination != null && destination.includesSettings() && page == coveredSettingsSurface
                ? coveredSettingsScroll : 0;
        return mount(page, profile, reset == null ? RESET_UNAVAILABLE : reset, destination, scroll);
    }

    private boolean mount(View page, ClassicWardrobeEntry profile, BooleanSupplier foregroundReset,
            ReturnPage destination, int scroll) {
        if (destination == null || page == null || !page.isAttachedToWindow() || !page.isShown()
                || !page.hasWindowFocus()) return false;
        dispose();
        route = new MyAssistantRoute(home, page, profile, foregroundReset);
        try {
            route.open(destination, scroll);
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
        View origin = scroll > 0 ? route.source() : null;
        dispose();
        coveredSettingsSurface = origin;
        coveredSettingsScroll = scroll;
        return destination;
    }

    public void dispose() {
        coveredSettingsSurface = null;
        coveredSettingsScroll = 0;
        MyAssistantRoute previous = route;
        route = null;
        if (previous != null) previous.dispose();
    }
}
