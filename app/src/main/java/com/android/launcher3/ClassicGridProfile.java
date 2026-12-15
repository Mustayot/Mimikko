package com.android.launcher3;

import java.util.ArrayList;
import java.util.List;
import java.util.function.BooleanSupplier;

/** Ordered first-party M163 profile choices, not interpolated viewport sizes. */
enum ClassicGridProfile {
    R4C4(1, 4, 4), R5C4(2, 5, 4), R4C5(3, 4, 5), R5C5(4, 5, 5),
    R6C4(5, 6, 4), R6C5(6, 6, 5);

    // Internal request for an unseeded store, never a persisted profile ID.
    static final int FIRST_USE = -1;

    final int id, rows, columns;

    ClassicGridProfile(int id, int rows, int columns) {
        this.id = id;
        this.rows = rows;
        this.columns = columns;
    }

    static int startupId(int savedId, boolean firstUse, BooleanSupplier emptyWorkspace) {
        if (savedId != 0) return savedId;
        return firstUse && emptyWorkspace.getAsBoolean() ? FIRST_USE : 0;
    }

    static ClassicGridProfile resolveStartupProfile(int requestedId, boolean partnerProfile) {
        // Original K41 fallback 2; keep the established launcher path for partner profiles.
        if (requestedId == FIRST_USE) return partnerProfile ? null : R5C4;
        return forId(requestedId);
    }

    static ClassicGridProfile forId(int id) {
        for (ClassicGridProfile profile : values()) {
            if (profile.id == id) return profile;
        }
        return null;
    }

    static ClassicGridProfile forSize(int rows, int columns) {
        for (ClassicGridProfile profile : values()) {
            if (profile.rows == rows && profile.columns == columns) return profile;
        }
        return null;
    }

    static List<ClassicGridProfile> offered(int width, int height) {
        int shorter = Math.min(width, height);
        int longer = Math.max(width, height);
        boolean tall = shorter > 0 && longer >= 2L * shorter;
        List<ClassicGridProfile> result = new ArrayList<>();
        for (ClassicGridProfile profile : values()) {
            if (tall || profile.rows < 6) result.add(profile);
        }
        return result;
    }
}
