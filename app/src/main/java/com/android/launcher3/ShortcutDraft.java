package com.android.launcher3;

import com.android.launcher3.ShortcutProjection.Item;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Predicate;

/** New shortcut menu's mode-3 preview. Only a deliberate return can consume the final choice. */
final class ShortcutDraft<T> {
    enum Result { SAVED, STALE, NO_CHANGE }

    final Item<T> original;
    final List<Item<T>> options;
    private final List<ShortcutSelection.Pin> baseline;
    private final List<Item<T>> available;
    private Item<T> pending;
    private boolean open = true;

    private ShortcutDraft(ShortcutSelection state, Item<T> original, List<Item<T>> choices) {
        this.original = original;
        pending = original;
        available = choices;
        options = Collections.unmodifiableList(available);
        baseline = state.pins();
    }

    static <T> ShortcutDraft<T> begin(ShortcutSelection state, ShortcutProjection<T> catalog,
            Item<T> expected) {
        Item<T> original = expected == null ? null : catalog.stillPinned(state, expected);
        if (expected != null ? original == null : state.occupied() >= ShortcutSelection.CAPACITY) return null;

        List<Item<T>> pinned = catalog.pinned(state);
        Map<String, Item<T>> unique = new LinkedHashMap<>();
        for (Item<T> option : catalog.options()) {
            boolean sameId = original != null && original.preset.id.equals(option.preset.id);
            if (containsTarget(pinned, option) || (!sameId && state.find(option.preset.id) >= 0)) {
                continue;
            }
            if (original == null ? !state.canPin(option.explicitPin())
                    : !state.canReplace(original.preset.id, option.explicitPin())) continue;
            if (sameId) unique.put(option.target(), option);
            else unique.putIfAbsent(option.target(), option);
        }
        return new ShortcutDraft<>(state, original, new ArrayList<>(unique.values()));
    }

    boolean stage(Item<T> offered) {
        return exchange(available.indexOf(offered), offered);
    }

    // L3 ShortcutMenuContainer.f: swap the last preview into this very cell.
    // A virtual Add has no previous target. Reject taps from a recycled or stale view.
    boolean exchange(int index, Item<T> offered) {
        if (!open || index < 0 || index >= available.size() || available.get(index) != offered) return false;
        if (pending == null) available.remove(index);
        else available.set(index, pending);
        pending = offered;
        return true;
    }

    Item<T> preview() {
        return pending;
    }

    void cancel() {
        open = false;
        pending = null;
    }

    Result finish(ShortcutSelection state, ShortcutProjection<T> catalog, Predicate<T> launchable) {
        if (!open) return Result.NO_CHANGE;
        Item<T> chosen = pending;
        cancel();
        if (chosen == null || chosen == original) return Result.NO_CHANGE;
        if (!state.pins().equals(baseline)) return Result.STALE;
        Item<T> current = catalog.stillAvailable(chosen);
        if (current == null || (current.activity != null && !launchable.test(current.activity.value))
                || containsTarget(catalog.pinned(state), current)) return Result.STALE;
        if (original == null) {
            // A virtual Add tile never takes over an unavailable reserved slot.
            if (state.find(current.preset.id) >= 0 || !state.canPin(current.explicitPin())) {
                return Result.STALE;
            }
            return state.pin(current.explicitPin()) ? Result.SAVED : Result.NO_CHANGE;
        }
        Item<T> currentOwner = catalog.stillPinned(state, original);
        if (currentOwner == null || (currentOwner.activity != null
                && !launchable.test(currentOwner.activity.value))) return Result.STALE;
        return state.replace(original.preset.id, current.explicitPin()) ? Result.SAVED : Result.STALE;
    }

    private static <T> boolean containsTarget(List<Item<T>> items, Item<T> candidate) {
        for (Item<T> item : items) if (item.target().equals(candidate.target())) return true;
        return false;
    }
}
