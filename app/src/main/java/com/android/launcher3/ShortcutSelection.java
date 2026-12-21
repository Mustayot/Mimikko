package com.android.launcher3;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.Objects;
import java.util.Set;
import java.util.function.Predicate;
import java.util.regex.Pattern;

/** Ordered packed shortcut selections, outside the workspace and legacy preferences. */
final class ShortcutSelection {
    static final int COLUMNS = 4;
    static final int CAPACITY = 4 * COLUMNS;
    private static final int MAX_INPUT = 8192;
    private final ArrayList<Pin> ordered = new ArrayList<>();

    static ShortcutSelection read(String saved, List<Pin> defaults, Predicate<String> known) {
        ShortcutSelection list = new ShortcutSelection();
        if (saved == null) {
            if (defaults == null) return list;
            for (Pin pin : defaults) if (known.test(pin.id)) list.appendDistinct(pin);
            return list;
        }
        if (saved.length() > MAX_INPUT) return list;
        for (String line : saved.split("\n", -1)) {
            String[] key = line.split("\t", -1);
            if (key.length == 0 || key.length > 2 || !Pin.validId(key[0]) || !known.test(key[0])) continue;
            if (key.length == 1) list.appendDistinct(Pin.preset(key[0]));
            else if (Pin.validKey(key[1])) list.appendDistinct(Pin.exact(key[0], key[1]));
        }
        return list;
    }

    static ShortcutSelection read(String saved, List<Pin> defaults) {
        return read(saved, defaults, id -> true);
    }

    private void appendDistinct(Pin pin) {
        // Reading a valid pin is not an edit. Preserve capacity overflow for explicit repair.
        if (find(pin.id) < 0) ordered.add(pin);
    }

    // The slot following this tile; a tile never crosses a four-cell row.
    static int nextSlot(int used, int span) {
        int column = used % COLUMNS;
        return used + (column + span <= COLUMNS ? 0 : COLUMNS - column) + span;
    }

    private static int packed(List<Pin> pins) {
        int used = 0;
        for (Pin pin : pins) used = nextSlot(used, ShortcutPresets.span(pin.id));
        return used;
    }

    int occupied() { return packed(ordered); }

    boolean fitsCapacity() { return occupied() <= CAPACITY; }

    /** Only the fitting prefix is mounted. The rest remains reserved in pins() and encode(). */
    List<Pin> placedPins() {
        int used = 0;
        List<Pin> result = new ArrayList<>();
        for (Pin pin : ordered) {
            used = nextSlot(used, ShortcutPresets.span(pin.id));
            if (used > CAPACITY) break;
            result.add(pin);
        }
        return Collections.unmodifiableList(result);
    }

    boolean canPin(Pin pin) { return fits(find(pin.id), pin); }

    boolean canReplace(String id, Pin pin) {
        int index = find(id);
        int duplicate = find(pin.id);
        return index >= 0 && (duplicate < 0 || duplicate == index) && fits(index, pin);
    }

    private boolean fits(int replace, Pin proposal) {
        List<Pin> next = new ArrayList<>(ordered);
        if (replace < 0) next.add(proposal);
        else next.set(replace, proposal);
        return packed(next) <= CAPACITY;
    }

    List<Pin> pins() {
        return Collections.unmodifiableList(new ArrayList<>(ordered));
    }

    int find(String id) {
        for (int i = 0; i < ordered.size(); i++) if (ordered.get(i).id.equals(id)) return i;
        return -1;
    }

    Pin byId(String id) {
        int index = find(id);
        return index < 0 ? null : ordered.get(index);
    }

    boolean pin(Pin pin) {
        int index = find(pin.id);
        if (!fits(index, pin)) return false;
        if (index == -1) {
            return ordered.add(pin);
        }
        if (ordered.get(index).equals(pin)) return false;
        ordered.set(index, pin);
        return true;
    }

    boolean replace(String id, Pin replacement) {
        int index = find(id);
        if (!canReplace(id, replacement) || ordered.get(index).equals(replacement)) return false;
        ordered.set(index, replacement);
        return true;
    }

    boolean remove(String id) {
        int index = find(id);
        if (index < 0) return false;
        ordered.remove(index);
        return true;
    }

    boolean removeIfUnchanged(Pin pin) {
        int index = find(pin.id);
        if (index < 0 || !ordered.get(index).equals(pin)) return false;
        ordered.remove(index);
        return true;
    }

    int size() { return ordered.size(); }

    boolean swapVisible(String firstId, String secondId) {
        int a = find(firstId), b = find(secondId);
        if (a < 0 || b < 0 || a == b) return false;
        List<Pin> next = new ArrayList<>(ordered);
        Collections.swap(next, a, b);
        if (packed(next) > CAPACITY) return false;
        Collections.swap(ordered, a, b);
        return true;
    }

    /** Permute only the exact visible slots, retaining every unavailable slot at its old index. */
    boolean reorderVisible(List<String> expected, List<String> desired) {
        if (expected.size() != desired.size() || expected.equals(desired)) return false;
        Set<String> ids = new HashSet<>(expected);
        if (ids.size() != expected.size() || !ids.equals(new HashSet<>(desired))) return false;
        List<Integer> positions = new ArrayList<>();
        List<String> current = new ArrayList<>();
        for (int i = 0; i < ordered.size(); i++) {
            if (!ids.contains(ordered.get(i).id)) continue;
            positions.add(i);
            current.add(ordered.get(i).id);
        }
        if (!current.equals(expected)) return false;
        List<Pin> replacement = new ArrayList<>();
        for (String id : desired) replacement.add(byId(id));
        List<Pin> next = new ArrayList<>(ordered);
        for (int i = 0; i < positions.size(); i++) next.set(positions.get(i), replacement.get(i));
        if (packed(next) > CAPACITY) return false;
        ordered.clear();
        ordered.addAll(next);
        return true;
    }

    String encode() {
        StringBuilder result = new StringBuilder();
        for (Pin pin : ordered) {
            if (result.length() > 0) result.append('\n');
            result.append(pin.id);
            if (pin.target != null) result.append('\t').append(pin.target);
        }
        return result.toString();
    }

    static final class Pin {
        private static final Pattern ID = Pattern.compile("[a-zA-Z0-9_]{1,48}");
        private static final Pattern KEY = Pattern.compile(
                "[0-9]{1,19}:[a-zA-Z0-9_.]{1,160}/[a-zA-Z0-9_.$]{1,220}");

        final String id;
        final String target;

        private Pin(String id, String target) {
            if (!validId(id) || (target != null && !validKey(target))) {
                throw new IllegalArgumentException("Invalid shortcut selection");
            }
            this.id = id;
            this.target = target;
        }

        static Pin preset(String id) { return new Pin(id, null); }

        static Pin exact(String id, String target) {
            return new Pin(id, Objects.requireNonNull(target));
        }

        static boolean validId(String id) {
            return id != null && ID.matcher(id).matches();
        }

        static boolean validKey(String key) {
            if (key == null || !KEY.matcher(key).matches()) return false;
            try {
                Long.parseLong(key.substring(0, key.indexOf(':')));
                return true;
            } catch (NumberFormatException invalidSerial) {
                return false;
            }
        }

        @Override public boolean equals(Object other) {
            if (!(other instanceof Pin)) return false;
            Pin pin = (Pin) other;
            return id.equals(pin.id) && Objects.equals(target, pin.target);
        }

        @Override public int hashCode() {
            return Objects.hash(id, target);
        }
    }
}
