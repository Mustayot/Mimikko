package com.android.launcher3;

/** Role destinations are exact committed generations; screen ID reuse alone cannot admit a result. */
final class CompanionPendingDestination {
    private CompanionPendingDestination() {}

    static long capture(CompanionPageTopology.Snapshot committed, long screen) {
        return committed != null && committed.present && screen == CompanionPageTopology.COMPANION
                ? committed.revision : -1;
    }

    static boolean stale(CompanionPageTopology.Snapshot committed, long screen, long capturedRevision) {
        if (capturedRevision > 0) {
            return committed == null || !committed.present || screen != CompanionPageTopology.COMPANION
                    || committed.revision != capturedRevision;
        }
        // An old ordinary request for 1000 must not be redirected or reinterpreted as a new role.
        return committed != null && screen == CompanionPageTopology.COMPANION;
    }
}
