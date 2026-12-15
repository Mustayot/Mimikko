package com.android.launcher3;

import org.junit.Test;

import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

public class DrawerBatchPlanTest {
    @Test public void vacanciesAreInReadingOrderAndExcludeSpans() {
        List<DrawerBatchPlan.Cell> cells = DrawerBatchPlan.available(3, 3,
                (x, y) -> !(x < 2 && y < 2) && !(x == 1 && y == 2));
        assertEquals(4, cells.size());
        assertCell(cells.get(0), 2, 0);
        assertCell(cells.get(1), 2, 1);
        assertCell(cells.get(2), 0, 2);
        assertCell(cells.get(3), 2, 2);
        assertTrue(DrawerBatchPlan.available(3, 3, (x, y) -> false).isEmpty());
    }

    @Test public void profilesStayDistinctAndASubmissionKeepsItsSelectionOrder() {
        Map<String, String> visible = catalog();
        assertEquals(Arrays.asList("Work", "Personal"),
                DrawerBatchPlan.resolve(Arrays.asList("12:pkg/.Main", "0:pkg/.Main"), visible, 2));
    }

    @Test public void staleProfileOrRemovedAppDoesNotProduceAPartialBatch() {
        Map<String, String> visible = catalog();
        visible.remove("12:pkg/.Main");
        assertTrue(DrawerBatchPlan.resolve(Arrays.asList("0:pkg/.Main", "12:pkg/.Main"),
                visible, 2).isEmpty());
    }

    @Test public void duplicatesNoCapacityAndCancelCannotStageItems() {
        Map<String, String> visible = catalog();
        assertTrue(DrawerBatchPlan.resolve(Arrays.asList("0:pkg/.Main", "0:pkg/.Main"),
                visible, 2).isEmpty());
        assertTrue(DrawerBatchPlan.resolve(Arrays.asList("0:pkg/.Main", "12:pkg/.Main"),
                visible, 1).isEmpty());
        assertTrue(DrawerBatchPlan.resolve(Collections.emptyList(), visible, 2).isEmpty());
    }

    private static Map<String, String> catalog() {
        Map<String, String> visible = new LinkedHashMap<>();
        visible.put("0:pkg/.Main", "Personal");
        visible.put("12:pkg/.Main", "Work");
        return visible;
    }

    private static void assertCell(DrawerBatchPlan.Cell cell, int x, int y) {
        assertEquals(x, cell.x);
        assertEquals(y, cell.y);
    }
}
