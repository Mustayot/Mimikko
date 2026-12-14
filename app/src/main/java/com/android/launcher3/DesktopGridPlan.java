package com.android.launcher3;

import static org.mimikko.launcher.companion.HomePages.COMPANION;

import com.android.launcher3.WorkspaceGrid.Item;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.function.LongSupplier;

/** Validate the existing layout before using the established allocator for a selected grid. */
final class DesktopGridPlan {
    private static final class InvalidLayout extends RuntimeException {}

    private DesktopGridPlan() {}

    static List<Item> reflow(int columns, int rows, ClassicGridProfile chosen,
            int dockSize, int drawerRank, List<Long> pages, List<Item> original, LongSupplier addPage) {
        Set<Long> screenIds = new HashSet<>(pages);
        if (screenIds.size() != pages.size() || !screenIds.contains(COMPANION)) return null;
        Set<Long> itemIds = new HashSet<>();
        List<Item> validation = new ArrayList<>();
        for (Item item : original) {
            if (!itemIds.add(item.id) || !fits(item, columns, rows)
                    || !fits(item, chosen.columns, chosen.rows)) return null;
            if (!item.dock && (!screenIds.contains(item.page) || item.page < 0)) return null;
            validation.add(copy(item));
        }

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

        List<Item> next = new ArrayList<>(original.size());
        for (Item item : original) next.add(copy(item));
        new WorkspaceGrid(chosen.columns, chosen.rows, dockSize, drawerRank, pages, addPage)
                .place(next);
        return next;
    }

    private static Item copy(Item item) {
        return new Item(item.id, item.page, item.x, item.y, item.width, item.height, item.dock);
    }

    private static boolean fits(Item item, int columns, int rows) {
        if (item.dock) return item.width == 1 && item.height == 1;
        if (item.width < 1 || item.height < 1 || item.width > columns || item.height > rows) {
            return false; // Never shrink or defer a widget beyond the selected grid.
        }
        return item.page != COMPANION || (item.x >= 0 && item.y >= 0
                && item.x <= columns - item.width && item.y <= rows - item.height);
    }
}
