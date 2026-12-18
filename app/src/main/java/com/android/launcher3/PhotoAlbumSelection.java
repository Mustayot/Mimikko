package com.android.launcher3;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.function.Predicate;

/** Selection order is independent of the current album filter and original picker order. */
final class PhotoAlbumSelection<T> {
    private final List<T> sources;
    private final Set<T> chosen = new LinkedHashSet<>();
    private boolean closed;

    PhotoAlbumSelection(List<T> granted) {
        sources = Collections.unmodifiableList(new ArrayList<>(new LinkedHashSet<>(granted)));
    }

    List<T> sources() { return sources; }

    boolean toggle(T item) {
        if (closed || !sources.contains(item)) return false;
        if (!chosen.remove(item)) chosen.add(item);
        return true;
    }

    int order(T item) {
        int index = 0;
        for (T current : chosen) {
            index++;
            if (current.equals(item)) return index;
        }
        return 0;
    }

    int count() { return chosen.size(); }

    void drop(T item) { chosen.remove(item); }

    List<T> finish(Predicate<T> stillAvailable) {
        if (closed || chosen.isEmpty()) return Collections.emptyList();
        // A revoked item must not cause an implicit commit of the remaining subset.
        // Remove it from the selection and require the user to confirm again.
        if (chosen.removeIf(item -> !stillAvailable.test(item))) return Collections.emptyList();
        return Collections.unmodifiableList(new ArrayList<>(chosen));
    }

    void cancel() {
        closed = true;
        chosen.clear();
    }
}
