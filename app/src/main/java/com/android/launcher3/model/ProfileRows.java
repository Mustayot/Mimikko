package com.android.launcher3.model;

import java.util.HashSet;
import java.util.Set;
import java.util.function.BooleanSupplier;

/** Missing visibility is not an uninstall. An incomplete folder must not auto-dissolve. */
final class ProfileRows {
    private final Set<Long> deferred = new HashSet<>();

    void observe(long id, long parent, boolean knownUser) {
        if (!knownUser) deferred.add(parent >= 0 ? parent : id);
    }

    boolean skip(long id, long parent) {
        return deferred.contains(id) || deferred.contains(parent);
    }

    boolean complete() {
        return deferred.isEmpty();
    }

    static boolean canResolve(boolean readable, BooleanSupplier available) {
        if (!readable) return false;
        try {
            return available.getAsBoolean();
        } catch (SecurityException | IllegalStateException | IllegalArgumentException denied) {
            return false;
        }
    }
}
