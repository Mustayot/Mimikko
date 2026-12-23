package org.mimikko.launcher.assistant;

import android.content.Context;
import android.view.View;

import java.util.function.BooleanSupplier;

import org.mimikko.launcher.companion.ClassicWardrobeEntry;

/** Opens the existing offline Assistant on the originating local page, not off-screen P9. */
public final class MyAssistantWorkspaceEntry {
    /** Navigation only: no dialog, draft, renderer lease or preference value. */
    public enum ReturnPage { PROFILE, SETTINGS }

    private static final BooleanSupplier RESET_UNAVAILABLE = () -> false;

    private final Context home;
    private MyAssistantRoute route;

    public MyAssistantWorkspaceEntry(Context home) {
        this.home = home;
    }

    public boolean open(View page) {
        return mount(page, null, null, ReturnPage.PROFILE);
    }

    public boolean openForeground(View page, ClassicWardrobeEntry profile, BooleanSupplier reset) {
        return reopenForeground(page, profile, reset, ReturnPage.PROFILE);
    }

    public boolean reopenForeground(View page, ClassicWardrobeEntry profile, BooleanSupplier reset,
            ReturnPage destination) {
        // An unavailable M128 reset is still M128, never the Home reset path.
        return mount(page, profile, reset == null ? RESET_UNAVAILABLE : reset, destination);
    }

    private boolean mount(View page, ClassicWardrobeEntry profile, BooleanSupplier foregroundReset,
            ReturnPage destination) {
        if (destination == null || page == null || !page.isAttachedToWindow() || !page.isShown()
                || !page.hasWindowFocus()) return false;
        dispose();
        route = new MyAssistantRoute(home, page, profile, foregroundReset);
        try {
            route.open(destination == ReturnPage.SETTINGS);
            return true;
        } catch (RuntimeException unavailable) {
            dispose();
            return false;
        }
    }

    public ReturnPage pauseForReturn() {
        ReturnPage destination = route == null || !route.hasReturnPage() ? null
                : route.returnsToSettings() ? ReturnPage.SETTINGS : ReturnPage.PROFILE;
        dispose();
        return destination;
    }

    public void dispose() {
        MyAssistantRoute previous = route;
        route = null;
        if (previous != null) previous.dispose();
    }
}
