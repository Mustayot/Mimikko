package com.android.launcher3;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.BiPredicate;

/** Plan one batch against the current page and catalog without changing either. */
final class DrawerBatchPlan {
    static final class Cell {
        final int x;
        final int y;

        Cell(int x, int y) {
            this.x = x;
            this.y = y;
        }
    }

    private DrawerBatchPlan() {}

    static List<Cell> available(int columns, int rows, BiPredicate<Integer, Integer> empty) {
        List<Cell> cells = new ArrayList<>();
        for (int y = 0; y < rows; y++) {
            for (int x = 0; x < columns; x++) {
                if (empty.test(x, y)) cells.add(new Cell(x, y));
            }
        }
        return cells;
    }

    static <T> List<T> resolveFolder(List<String> chosen, Map<String, T> visible, int freeCells) {
        return freeCells > 0 ? resolve(chosen, visible, visible.size()) : Collections.emptyList();
    }

    /** Drop nothing on a stale query, duplicate key or insufficient space. */
    static <T> List<T> resolve(List<String> chosen, Map<String, T> visible, int capacity) {
        if (chosen.isEmpty() || chosen.size() > capacity) return Collections.emptyList();
        Set<String> distinct = new LinkedHashSet<>();
        List<T> resolved = new ArrayList<>(chosen.size());
        for (String key : chosen) {
            T value = visible.get(key);
            if (value == null || !distinct.add(key)) return Collections.emptyList();
            resolved.add(value);
        }
        return resolved;
    }
}
