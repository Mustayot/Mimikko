package org.mimikko.launcher.assistant;

import android.content.Context;
import android.view.View;

/** Opens the existing offline Assistant on the originating Workspace page, not off-screen P9. */
public final class MyAssistantWorkspaceEntry {
    private final Context home;
    private MyAssistantRoute route;

    public MyAssistantWorkspaceEntry(Context home) {
        this.home = home;
    }

    public boolean open(View page) {
        if (page == null || !page.isAttachedToWindow() || !page.isShown()
                || !page.hasWindowFocus()) return false;
        dispose();
        route = new MyAssistantRoute(home, page);
        try {
            route.open();
            return true;
        } catch (RuntimeException unavailable) {
            dispose();
            return false;
        }
    }

    public void dispose() {
        MyAssistantRoute previous = route;
        route = null;
        if (previous != null) previous.dispose();
    }
}
