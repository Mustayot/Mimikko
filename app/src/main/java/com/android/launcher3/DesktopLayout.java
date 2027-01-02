package com.android.launcher3;

import com.android.launcher3.DesktopSnapshot.Spot;
import com.android.launcher3.WorkspaceGrid.Item;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.function.LongSupplier;

/** Restore only still-pinned matches. All other occupants have priority, including widgets. */
final class DesktopLayout {
    private DesktopLayout() {}

    static List<Item> plan(DesktopSnapshot desired, List<Item> current, Map<String, Long> matches,
            List<Long> pages, int columns, int rows, int dock, int drawer, LongSupplier newPage) {
        return plan(desired, current, matches, pages, pages, columns, rows, dock, drawer, newPage);
    }

    static List<Item> plan(DesktopSnapshot desired, List<Item> current, Map<String, Long> matches,
            List<Long> reviewedPages, List<Long> availablePages, int columns, int rows,
            int dock, int drawer, LongSupplier newPage) {
        List<Item> order = new ArrayList<>();
        List<Item> changes = new ArrayList<>();
        for (Spot spot : desired.spots.values()) {
            Long id = matches.get(spot.fingerprint);
            if (id == null) continue;
            boolean inDock = spot.page == DesktopSnapshot.DOCK;
            long page = inDock ? spot.x : spot.page < reviewedPages.size() ? reviewedPages.get(spot.page) : -1;
            changes.add(new Item(id, page, spot.x, spot.y, 1, 1, inDock));
        }
        for (Item item : current) {
            if (changes.stream().noneMatch(move -> move.id == item.id)) {
                if (item.width < 1 || item.width > columns || item.height < 1 || item.height > rows) {
                    throw new IllegalStateException("Existing span needs attention");
                }
                order.add(new Item(item.id, item.page, item.x, item.y, item.width, item.height, item.dock));
            }
        }
        int fixed = order.size();
        order.addAll(changes);
        new WorkspaceGrid(columns, rows, dock, drawer, availablePages, newPage).place(order);
        for (int i = 0; i < fixed; i++) {
            if (order.get(i).moved) throw new IllegalStateException("Existing layout needs attention");
        }
        return changes;
    }
}
