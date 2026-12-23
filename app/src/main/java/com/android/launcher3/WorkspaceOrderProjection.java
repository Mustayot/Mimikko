package com.android.launcher3;

import java.util.ArrayList;
import java.util.Collection;
import java.util.HashSet;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/** Ordinary UI order changes cannot create or resurrect a missing desktop screen. */
final class WorkspaceOrderProjection {
    private WorkspaceOrderProjection() {}

    static ArrayList<Long> resolve(List<Long> requested, Collection<Long> persisted,
            Collection<Long> newlyCreated) {
        return resolve(requested, persisted, newlyCreated, false);
    }

    static ArrayList<Long> resolve(List<Long> requested, Collection<Long> persisted,
            Collection<Long> newlyCreated, boolean loaderSnapshot) {
        Set<Long> admitted = new HashSet<>(persisted);
        admitted.addAll(newlyCreated);
        Set<Long> projection = new LinkedHashSet<>();
        for (long id : requested) {
            // Custom content, Overview Add and drag destinations are never rows.
            if (id >= 0 && admitted.contains(id)) projection.add(id);
        }
        if (!loaderSnapshot) {
            // An order-only request is not permission to remove pages that the
            // UI had not yet bound. Background additions keep their relative order.
            for (long id : persisted) {
                if (id >= 0) projection.add(id);
            }
        }
        return new ArrayList<>(projection);
    }
}
