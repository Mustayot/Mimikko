package com.android.launcher3;

import com.android.launcher3.OldQuickMenuCatalog.Destination;
import com.android.launcher3.OldQuickMenuCatalog.Preset;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Objects;
import java.util.Set;

/** Six numbered Old quick-menu slots, distinct from the New pool and the entire drawer. */
final class OldQuickMenu<T> {
    private static final int SLOT_COUNT = 6;

    static final class Slot {
        final String id, exact;

        private Slot(String id, String exact) {
            this.id = id;
            this.exact = exact;
        }

        @Override public boolean equals(Object other) {
            if (!(other instanceof Slot)) return false;
            Slot slot = (Slot) other;
            return id.equals(slot.id) && Objects.equals(exact, slot.exact);
        }

        @Override public int hashCode() {
            return Objects.hash(id, exact);
        }
    }

    static final class Slots {
        private final List<Slot> order;

        private Slots(List<Slot> order) {
            this.order = Collections.unmodifiableList(order);
        }

        static Slots read(String encoded) {
            List<Slot> parsed = new ArrayList<>();
            Set<String> ids = new HashSet<>(), targets = new HashSet<>();
            if (encoded != null && encoded.length() <= 4096) {
                for (String row : encoded.split("\n", -1)) {
                    String[] item = row.split("\t", -1);
                    Preset preset = OldQuickMenuCatalog.read(item[0]);
                    if (preset == null || item.length > 2 || !ids.add(item[0])) break;
                    if (item.length == 2 && (item[1].isEmpty() || preset.destination != Destination.APP
                            || !targets.add(item[1]))) break;
                    parsed.add(new Slot(item[0], item.length == 2 ? item[1] : null));
                }
                if (parsed.size() == SLOT_COUNT && encoded.split("\n", -1).length == SLOT_COUNT) {
                    return new Slots(parsed);
                }
            }
            parsed.clear();
            for (String id : OldQuickMenuCatalog.DEFAULTS) parsed.add(new Slot(id, null));
            return new Slots(parsed);
        }

        String encoded() {
            List<String> rows = new ArrayList<>();
            for (Slot slot : order) {
                rows.add(slot.exact == null ? slot.id : slot.id + "\t" + slot.exact);
            }
            return String.join("\n", rows);
        }
    }

    static final class Activity<T> {
        final String exact, packageName;
        final T value;

        Activity(String exact, String packageName, T value) {
            this.exact = exact;
            this.packageName = packageName;
            this.value = value;
        }
    }

    static final class Row<T> {
        final int index;
        final Preset preset;
        final Activity<T> activity;
        final Slot slot;

        private Row(int index, Slot slot, Activity<T> activity) {
            this.index = index;
            this.slot = slot;
            preset = OldQuickMenuCatalog.read(slot.id);
            this.activity = activity;
        }

        boolean available() {
            return activity != null || preset.destination == Destination.WALLPAPER
                    || preset.destination == Destination.ROSTER
                    || preset.destination == Destination.SYSTEM_SETTINGS
                    || preset.destination == Destination.MY_ASSISTANT;
        }

        // Default slots are publicly named catalog entries, even when no app is installed.
        // An unavailable *exact* selection must lose both its label and identifying artwork.
        String visibleCatalogId() {
            return slot.exact == null || activity != null ? preset.id : null;
        }

        private String target() {
            return activity == null ? null : activity.exact;
        }
    }

    static final class Picker<T> {
        final Row<T> current;
        final List<Row<T>> options;
        private final Slots saved;

        private Picker(Slots saved, Row<T> current, List<Row<T>> options) {
            this.saved = saved;
            this.current = current;
            this.options = Collections.unmodifiableList(options);
        }

        boolean isCurrent(Row<T> row) {
            return current.slot.id.equals(row.slot.id)
                    && Objects.equals(current.target(), row.target());
        }
    }

    private final List<Activity<T>> visible;

    OldQuickMenu(List<Activity<T>> visible) {
        this.visible = new ArrayList<>(visible);
    }

    List<Row<T>> rows(Slots saved) {
        List<Row<T>> rows = new ArrayList<>();
        for (int i = 0; i < saved.order.size(); i++) rows.add(row(i, saved.order.get(i)));
        return rows;
    }

    Picker<T> offer(Slots saved, Row<T> expected) {
        Row<T> current = resolve(saved, expected);
        if (current == null) return null;
        Set<String> usedIds = new HashSet<>(), usedTargets = new HashSet<>();
        for (Row<T> row : rows(saved)) {
            usedIds.add(row.preset.id);
            if (row.target() != null) usedTargets.add(row.target());
        }
        List<Row<T>> options = new ArrayList<>();
        for (Preset preset : OldQuickMenuCatalog.all()) {
            if (usedIds.contains(preset.id)) continue;
            Row<T> choice = row(-1, new Slot(preset.id, null));
            if (!choice.available() || (choice.target() != null && !usedTargets.add(choice.target()))) {
                continue;
            }
            options.add(choice);
        }
        return new Picker<>(saved, current, options);
    }

    Slots exchange(Slots saved, Picker<T> offer, Row<T> selection) {
        if (!offer.saved.order.equals(saved.order) || !offer.options.contains(selection)) return null;
        Picker<T> current = offer(saved, offer.current);
        if (current == null) return null;
        for (Row<T> next : current.options) {
            if (!next.preset.id.equals(selection.preset.id)
                    || !Objects.equals(next.target(), selection.target())) continue;
            List<Slot> order = new ArrayList<>(saved.order);
            order.set(current.current.index, new Slot(next.preset.id, next.target()));
            return new Slots(order);
        }
        return null;
    }

    Picker<T> afterExchange(Slots changed, Picker<T> offer) {
        int slot = offer.current.index;
        return new Picker<>(changed, row(slot, changed.order.get(slot)), offer.options);
    }

    Row<T> resolve(Slots saved, Row<T> expected) {
        if (expected.index < 0 || expected.index >= saved.order.size()) return null;
        Slot slot = saved.order.get(expected.index);
        if (!slot.equals(expected.slot)) return null;
        Row<T> current = row(expected.index, slot);
        return Objects.equals(current.target(), expected.target()) ? current : null;
    }

    private Row<T> row(int index, Slot slot) {
        Preset preset = OldQuickMenuCatalog.read(slot.id);
        return new Row<>(index, slot, preset.destination == Destination.APP ? activity(preset, slot) : null);
    }

    private Activity<T> activity(Preset preset, Slot slot) {
        Activity<T> matching = null;
        for (Activity<T> app : visible) {
            if (!preset.packages.contains(app.packageName) || (slot.exact != null
                    && !slot.exact.equals(app.exact))) continue;
            if (matching != null && !matching.exact.equals(app.exact)) return null;
            matching = app;
        }
        return matching;
    }
}
