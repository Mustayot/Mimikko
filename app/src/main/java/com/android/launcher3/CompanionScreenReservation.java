package com.android.launcher3;

/**
 * In-memory provider admission fence. Used under the DatabaseHelper's monitor only for short state
 * changes; never hold that monitor while performing the SQLite claim or another database operation.
 */
final class CompanionScreenReservation {
    private Object claiming;

    /** The high-water mark includes IDs allocated but not yet represented by a durable row. */
    Object begin(long lastAllocated) {
        if (lastAllocated < 0 || lastAllocated >= CompanionPageTopology.COMPANION || claiming != null) return null;
        claiming = new Object();
        return claiming;
    }

    long next(long lastAllocated) {
        if (lastAllocated < 0 || lastAllocated == Long.MAX_VALUE) {
            throw new IllegalStateException("Workspace screen IDs unavailable");
        }
        long next = lastAllocated + 1;
        return next == CompanionPageTopology.COMPANION && claiming != null ? next + 1 : next;
    }

    long finish(Object ticket, boolean committed, long lastAllocated) {
        if (ticket == null || claiming != ticket) throw new IllegalStateException("Workspace reservation owner changed");
        claiming = null;
        return committed ? Math.max(lastAllocated, CompanionPageTopology.COMPANION) : lastAllocated;
    }
}
