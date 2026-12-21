package com.android.launcher3;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** Resolves names in the recovered catalog only against the caller's visible drawer projection. */
final class ShortcutProjection<T> {
    static final class Activity<T> {
        final String key;
        final String packageName;
        final boolean currentUser;
        final T value;

        Activity(String key, String packageName, boolean currentUser, T value) {
            this.key = key;
            this.packageName = packageName;
            this.currentUser = currentUser;
            this.value = value;
        }
    }

    static final class Item<T> {
        final ShortcutPresets.Preset preset;
        final Activity<T> activity;

        Item(ShortcutPresets.Preset preset, Activity<T> activity) {
            this.preset = preset;
            this.activity = activity;
        }

        String target() {
            return activity == null ? "local:" + preset.id : activity.key;
        }

        ShortcutSelection.Pin explicitPin() {
            return activity == null ? ShortcutSelection.Pin.preset(preset.id)
                    : ShortcutSelection.Pin.exact(preset.id, activity.key);
        }
    }

    private final Map<String, Activity<T>> visible = new LinkedHashMap<>();

    ShortcutProjection(List<Activity<T>> source) {
        for (Activity<T> app : source) {
            if (ShortcutSelection.Pin.validKey(app.key) && app.value != null
                    && componentPackage(app.key).equals(app.packageName)) {
                visible.putIfAbsent(app.key, app);
            }
        }
    }

    List<Item<T>> pinned(ShortcutSelection state) {
        List<Item<T>> result = new ArrayList<>();
        Set<String> used = new HashSet<>();
        for (ShortcutSelection.Pin pin : state.placedPins()) {
            Item<T> item = resolve(pin);
            if (item != null && used.add(item.target())) result.add(item);
        }
        return result;
    }

    List<Item<T>> options() {
        List<Item<T>> result = new ArrayList<>();
        for (ShortcutPresets.Preset preset : ShortcutPresets.all()) {
            if (preset.local != null) {
                result.add(new Item<>(preset, null));
                continue;
            }
            for (String pkg : preset.packages) {
                for (Activity<T> app : visible.values()) {
                    if (pkg.equals(app.packageName)) result.add(new Item<>(preset, app));
                }
            }
        }
        return result;
    }

    Item<T> stillPinned(ShortcutSelection state, Item<T> stale) {
        for (Item<T> item : pinned(state)) {
            if (item.preset.id.equals(stale.preset.id) && item.target().equals(stale.target())) return item;
        }
        return null;
    }

    Item<T> stillAvailable(Item<T> selected) {
        Item<T> item = resolve(selected.explicitPin());
        return item != null && item.target().equals(selected.target()) ? item : null;
    }

    private Item<T> resolve(ShortcutSelection.Pin pin) {
        ShortcutPresets.Preset preset = ShortcutPresets.get(pin.id);
        if (preset == null) return null;
        if (preset.local != null) return pin.target == null ? new Item<>(preset, null) : null;
        if (pin.target != null) {
            Activity<T> target = visible.get(pin.target);
            return target != null && preset.packages.contains(target.packageName)
                    ? new Item<>(preset, target) : null;
        }
        for (String pkg : preset.packages) {
            Activity<T> only = null;
            for (Activity<T> app : visible.values()) {
                if (!app.currentUser || !pkg.equals(app.packageName)) continue;
                if (only != null) return null; // Do not guess between launcher components.
                only = app;
            }
            if (only != null) return new Item<>(preset, only);
        }
        return null;
    }

    private static String componentPackage(String key) {
        return key.substring(key.indexOf(':') + 1, key.indexOf('/'));
    }
}
