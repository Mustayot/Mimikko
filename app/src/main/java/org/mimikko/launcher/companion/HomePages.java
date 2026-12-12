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

    /** Keep the user's order. Even a completely empty desktop needs the character page. */
    public static boolean retainCompanion(List<Long> desktop, List<Long> unused) {
        unused.remove(Long.valueOf(COMPANION));
        if (desktop.contains(COMPANION)) return false;
        desktop.add(0, COMPANION);
        return true;
    }
}
