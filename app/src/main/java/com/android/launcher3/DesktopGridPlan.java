package com.android.launcher3;

import static org.mimikko.launcher.companion.HomePages.COMPANION;

import com.android.launcher3.WorkspaceGrid.Item;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.LongSupplier;

/** Validate the existing layout before using the established allocator for a selected grid. */
final class DesktopGridPlan {
    private static final class InvalidLayout extends RuntimeException {
        private static final long serialVersionUID = 1L;
    }

    private DesktopGridPlan() {}

    static List<Item> reflow(int columns, int rows, ClassicGridProfile chosen,
            int dockSize, int drawerRank, List<Long> pages, List<Item> original, LongSupplier addPage) {
        return reflow(columns, rows, chosen, dockSize, drawerRank, pages, original, addPage, -1);
    }

    static List<Item> reflow(int columns, int rows, ClassicGridProfile chosen,
            int dockSize, int drawerRank, List<Long> pages, List<Item> original,
            LongSupplier addPage, long typedCompanion) {
        return reflow(columns, rows, chosen, dockSize, drawerRank, pages, original, addPage,
                typedCompanion, java.util.Collections.emptyList());
    }

    /** Allocate fixed rows and saved matched pins together: all exact claims precede overflow. */
    static List<Item> reflow(int columns, int rows, ClassicGridProfile chosen,
            int dockSize, int drawerRank, List<Long> pages, List<Item> original,
            LongSupplier addPage, long typedCompanion, List<Item> restoredPins) {
        Map<Long, Item> saved = new LinkedHashMap<>();
        for (Item pin : restoredPins) {
            if (saved.put(pin.id, pin) != null || pin.width != 1 || pin.height != 1
                    || (!pin.dock && pin.page == typedCompanion && typedCompanion >= 0)) return null;
        }
        Map<Long, Item> before = new LinkedHashMap<>();
        Set<Long> screenIds = new HashSet<>(pages);
        if (screenIds.size() != pages.size() || !screenIds.contains(COMPANION)
                || (typedCompanion >= 0 && !screenIds.contains(typedCompanion))) return null;
        Set<Long> itemIds = new HashSet<>();
        List<Item> validation = new ArrayList<>();
        for (Item item : original) {
            boolean restored = saved.containsKey(item.id);
            if (!itemIds.add(item.id) || !fits(item, columns, rows, typedCompanion)
                    || (restored && (item.width != 1 || item.height != 1
                            || (!item.dock && item.page == typedCompanion)))
                    || (!restored && !fits(item, chosen.columns, chosen.rows, typedCompanion))) return null;
            if (!item.dock && (!screenIds.contains(item.page) || item.page < 0)) return null;
            before.put(item.id, item);
            validation.add(copy(item));
        }

        if (!itemIds.containsAll(saved.keySet())) return null;

        // Reject conflicting source rows. They may be temporarily hidden; choosing a
        // grid must not attempt unrelated layout repair.
        WorkspaceGrid source = new WorkspaceGrid(columns, rows, dockSize, drawerRank,
                pages, () -> { throw new InvalidLayout(); });
        try {
            source.place(validation);
        } catch (InvalidLayout invalid) {
            return null;
        }
        for (Item item : validation) {
            if (item.moved) return null;
        }

        List<Long> targets = new ArrayList<>(pages);
        if (typedCompanion >= 0) targets.remove(Long.valueOf(typedCompanion));
        List<Item> next = new ArrayList<>(original.size());
        List<Item> ordinary = new ArrayList<>(original.size());
        for (Item item : original) {
            if (saved.containsKey(item.id)) continue;
            Item planned = copy(item);
            next.add(planned);
            if (item.dock || item.page != typedCompanion) ordinary.add(planned);
        }
        // The existing allocator claims every exact rectangle before any overflow.
        // Fixed current occupants take precedence, then reviewed saved pins; forced
        // unmatched overflow searches before conflicting saved-pin fallback.
        for (Item pin : saved.values()) {
            Item planned = copy(pin);
            next.add(planned);
            ordinary.add(planned);
        }
        // Typed role items remain outside the ordinary allocation.
        new WorkspaceGrid(chosen.columns, chosen.rows, dockSize, drawerRank, targets, addPage)
                .place(ordinary);
        for (Item item : next) {
            Item prior = before.get(item.id);
            item.moved = prior.dock != item.dock || prior.page != item.page
                    || prior.x != item.x || prior.y != item.y;
        }
        return next;
    }

    private static Item copy(Item item) {
        return new Item(item.id, item.page, item.x, item.y, item.width, item.height, item.dock);
    }

    private static boolean fits(Item item, int columns, int rows, long typedCompanion) {
        if (item.dock) return item.width == 1 && item.height == 1;
        if (item.width < 1 || item.height < 1 || item.width > columns || item.height > rows) {
            return false; // Never shrink or defer a widget beyond the selected grid.
        }
        return (item.page != COMPANION && item.page != typedCompanion)
                || (item.x >= 0 && item.y >= 0
                && item.x <= columns - item.width && item.y <= rows - item.height);
    }
}
