package com.android.launcher3;

import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/** One inline drawer selection; native placement still rechecks the current catalog and page. */
final class DrawerBatchSelection {
    private final int capacity;
    private final Set<String> keys = new LinkedHashSet<>();

    DrawerBatchSelection(int capacity) {
        this.capacity = capacity;
    }

    boolean toggle(String key) {
        if (key == null) return false;
        if (keys.remove(key)) return true;
        return remaining() > 0 && keys.add(key);
    }

    boolean checked(String key) {
        return keys.contains(key);
    }

    int remaining() {
        return capacity - keys.size();
    }

    boolean hasSelection() {
        return !keys.isEmpty();
    }

    List<String> ordered() {
        return new ArrayList<>(keys);
    }
}
