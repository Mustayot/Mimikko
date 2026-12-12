package com.android.launcher3;

import static org.mimikko.launcher.companion.HomePages.COMPANION;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.LongSupplier;

/** One load, one allocation. Rows are in stable screen, cell, then item-ID order. */
final class WorkspaceGrid {
    static final class Item {
        final long id;
        final int width, height;
        long page;
        int x, y;
        boolean dock;
        boolean moved;

        Item(long id, long page, int x, int y, int width, int height, boolean dock) {
            this.id = id;
            this.page = page;
            this.x = x;
            this.y = y;
            this.width = width;
            this.height = height;
            this.dock = dock;
        }
    }

    private final int columns, rows;
    private final boolean[] dock;
    private final Map<Long, boolean[][]> pages = new LinkedHashMap<>();
    private final LongSupplier newPage;

    WorkspaceGrid(int columns, int rows, int dockSize, int drawerRank, List<Long> screens,
            LongSupplier newPage) {
        if (columns < 1 || rows < 1) throw new IllegalArgumentException("Empty grid");
        this.columns = columns;
        this.rows = rows;
        this.newPage = newPage;
        dock = new boolean[dockSize];
        if (drawerRank >= 0) dock[drawerRank] = true;
        pages.put(COMPANION, new boolean[rows][columns]);
        for (long page : screens) {
            if (page > 0) pages.put(page, new boolean[rows][columns]);
        }
    }

    void place(List<Item> items) {
        List<Item> overflow = new ArrayList<>();
        for (Item item : items) {
            // Never silently shrink a widget, discard it or open unbounded new pages.
            if (item.width < 1 || item.height < 1 || item.width > columns || item.height > rows) {
                continue;
            }
            if (item.dock) {
                // Launcher3 uses screen, not x, as the orientation-independent hotseat rank.
                if (item.width == 1 && item.height == 1 && item.page >= 0
                        && item.page < dock.length && !dock[(int) item.page]) {
                    dock[(int) item.page] = true;
                    continue;
                }
            } else if (claim(item, item.page, item.x, item.y)) {
                continue;
            }
            overflow.add(item);
        }

        for (Item item : overflow) {
            item.moved = true;
            item.dock = false;
            if (findSlot(item)) continue;
            long id = newPage.getAsLong();
            if (id <= 0 || pages.containsKey(id)) throw new IllegalStateException("Not a new page");
            pages.put(id, new boolean[rows][columns]);
            claim(item, id, 0, 0);
        }
    }

    private boolean findSlot(Item item) {
        for (long page : pages.keySet()) {
            if (page == COMPANION) continue; // Manual placements survive, overflow never lands here.
            for (int y = 0; y <= rows - item.height; y++) {
                for (int x = 0; x <= columns - item.width; x++) {
                    if (claim(item, page, x, y)) return true;
                }
            }
        }
        return false;
    }

    private boolean claim(Item item, long page, int x, int y) {
        boolean[][] grid = pages.get(page);
        if (grid == null || x < 0 || y < 0 || x > columns - item.width || y > rows - item.height) {
            return false;
        }
        for (int r = y; r < y + item.height; r++) {
            for (int c = x; c < x + item.width; c++) if (grid[r][c]) return false;
        }
        for (int r = y; r < y + item.height; r++) {
            for (int c = x; c < x + item.width; c++) grid[r][c] = true;
        }
        item.page = page;
        item.x = x;
        item.y = y;
        return true;
    }
}
