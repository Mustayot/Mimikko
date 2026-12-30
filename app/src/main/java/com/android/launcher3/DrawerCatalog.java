package com.android.launcher3;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** An in-memory projection of Launcher3 callbacks. Only explicit hide choices are persisted. */
final class DrawerCatalog<T> {
    private final Map<String, T> entries = new LinkedHashMap<>();
    private final Set<String> hidden;

    DrawerCatalog(Set<String> saved) {
        hidden = new HashSet<>(saved);
    }

    static String key(long serial, String component) {
        return serial < 0 || component == null ? null : serial + ":" + component;
    }

    void clear() {
        entries.clear();
    }

    void update(String key, T value) {
        if (key == null) return;
        if (value == null) entries.remove(key);
        else entries.put(key, value);
    }

    List<T> visible() {
        List<T> result = new ArrayList<>();
        for (Map.Entry<String, T> entry : entries.entrySet()) {
            if (!hidden.contains(entry.getKey())) result.add(entry.getValue());
        }
        return result;
    }

    /** Only the exact current visible catalog object may authorize a native explicit copy. */
    boolean ownsVisible(String key, T value) {
        return key != null && value != null && entries.get(key) == value && !hidden.contains(key);
    }

    List<T> editable() {
        return new ArrayList<>(entries.values());
    }

    Set<String> snapshot() {
        return new HashSet<>(hidden);
    }

    void hide(String key, boolean hide) {
        if (!entries.containsKey(key)) return;
        if (hide) hidden.add(key);
        else hidden.remove(key);
    }
}
