package org.mimikko.launcher.companion;

import java.util.List;

/** Identities in the independent Launcher3 store, not indices or imported legacy IDs. */
public final class HomePages {
    public static final long COMPANION = 0;
    public static final long SERVICE = -301; // Launcher3's non-persistent custom content page.

    private HomePages() {}

    public static boolean reserved(long screenId) {
        return screenId == COMPANION || screenId == SERVICE;
    }

    /** Automatic pruning cannot undo a selected Home or recycle a reserved surface. */
    public static boolean keepWhenEmpty(long screenId, long preferredHome) {
        return reserved(screenId) || (screenId >= 0 && screenId == preferredHome);
    }

    /** Keep the user's order and return whether the loader should persist the resulting screens. */
    public static boolean reconcileScreens(List<Long> desktop, List<Long> unused, boolean prepared,
            long preferredHome) {
        boolean added = !desktop.contains(COMPANION);
        if (added) desktop.add(0, COMPANION);
        // Bind a usable page after rollback, but do not turn it into a durable first-use marker.
        if (!prepared) return false;

        unused.removeIf(id -> keepWhenEmpty(id, preferredHome));
        boolean removed = desktop.removeAll(unused);
        return added || removed;
    }
}
