package com.android.launcher3;

import com.android.launcher3.WorkspaceGrid.Item;

import org.junit.Test;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Random;
import java.util.concurrent.atomic.AtomicLong;

import static com.android.launcher3.ClassicGridProfile.*;
import static org.junit.Assert.*;

public class DesktopGridPlanTest {
    @Test public void chooserOrderAndTallBoundaryMatchM163InBothOrientations() {
        assertEquals(Arrays.asList(R4C4, R5C4, R4C5, R5C5), ClassicGridProfile.offered(427, 853));
        assertEquals(Arrays.asList(ClassicGridProfile.values()), ClassicGridProfile.offered(427, 854));
        assertEquals(Arrays.asList(ClassicGridProfile.values()), ClassicGridProfile.offered(854, 427));
        assertEquals(Arrays.asList(R4C4, R5C4, R4C5, R5C5), ClassicGridProfile.offered(0, 854));
        assertSame(R5C4, ClassicGridProfile.forId(2));
        assertNull(ClassicGridProfile.forId(7));
        assertSame(R4C5, ClassicGridProfile.forSize(4, 5));
    }

    @Test public void completeTargetKeepsStableRowsAndMovesWholeWidgetToAnOrdinaryPage() {
        List<Item> items = new ArrayList<>();
        for (int row = 0, id = 1; row < 4; row++) {
            for (int col = 0; col < 4; col++) {
                if (col == 3 && row == 3) continue;
                items.add(new Item(id++, 7, col, row, 1, 1, false));
            }
        }
        Item widget = new Item(31, 7, 3, 3, 2, 2, false);
        items.add(widget);
        items.add(new Item(32, 0, 2, 2, 1, 1, false));
        items.add(new Item(33, 1, 3, 0, 1, 1, true));
        AtomicLong pages = new AtomicLong(10);
        List<Item> next = DesktopGridPlan.reflow(5, 5, R4C4, 5, 2,
                Arrays.asList(0L, 7L), items, pages::incrementAndGet);
        assertNotNull(next);
        assertEquals(items.size(), next.size());
        assertEquals(11, pages.get());
        assertEquals(7, widget.page);
        assertFalse(widget.moved);
        for (int i = 0; i < next.size(); i++) {
            Item a = items.get(i), b = next.get(i);
            assertNotSame(a, b);
            assertEquals(a.id, b.id);
            assertEquals(a.width, b.width);
            assertEquals(a.height, b.height);
            assertEquals(a.dock, b.dock);
            if (a.id == 31) {
                assertEquals(11, b.page);
                assertEquals(0, b.x);
                assertEquals(0, b.y);
                assertTrue(b.moved);
            } else {
                assertEquals(a.page, b.page);
                assertEquals(a.x, b.x);
                assertEquals(a.y, b.y);
                assertFalse(b.moved);
            }
        }
    }

    @Test public void unsafeRolesOrBadSourceNeverAllocateAnOverflowPage() {
        assertBlocked(Collections.singletonList(new Item(91, 0, 4, 0, 1, 1, false)));
        assertBlocked(Collections.singletonList(new Item(91, 7, 0, 0, 5, 1, false)));
        assertBlocked(Collections.singletonList(new Item(91, 2, 2, 0, 1, 1, true)));
        assertBlocked(Collections.singletonList(new Item(91, -301, 0, 0, 1, 1, false)));
        assertBlocked(Arrays.asList(new Item(91, 7, 0, 0, 2, 2, false),
                new Item(92, 7, 1, 1, 1, 1, false)));
    }

    @Test public void everyProfilePairPreservesEveryGeneratedRectangleAndOriginalObject() {
        Random rng = new Random(163);
        for (ClassicGridProfile from : ClassicGridProfile.values()) {
            for (ClassicGridProfile to : ClassicGridProfile.values()) {
                for (int sample = 0; sample < 12; sample++) {
                    List<Item> original = new ArrayList<>();
                    List<Long> screens = Arrays.asList(0L, 7L, 9L);
                    original.add(new Item(1, 0, 0, 0, 1, 1, false));
                    original.add(new Item(2, 1, 1, 0, 1, 1, true));
                    for (long screen : screens.subList(1, 3)) {
                        boolean[][] used = new boolean[from.rows][from.columns];
                        for (int attempt = 0; attempt < 80; attempt++) {
                            int x = rng.nextInt(from.columns), y = rng.nextInt(from.rows);
                            int w = Math.min(1 + rng.nextInt(3), from.columns - x);
                            int h = Math.min(1 + rng.nextInt(3), from.rows - y);
                            boolean free = true;
                            for (int r = y; r < y + h; r++) {
                                for (int c = x; c < x + w; c++) free &= !used[r][c];
                            }
                            if (!free) continue;
                            for (int r = y; r < y + h; r++) {
                                for (int c = x; c < x + w; c++) used[r][c] = true;
                            }
                            original.add(new Item(original.size() + 1, screen, x, y, w, h, false));
                        }
                    }
                    AtomicLong count = new AtomicLong(20);
                    List<Item> plan = DesktopGridPlan.reflow(from.columns, from.rows, to, 5, 2,
                            screens, original, count::incrementAndGet);
                    assertNotNull(plan);
                    assertEquals(original.size(), plan.size());
                    for (int i = 0; i < plan.size(); i++) {
                        Item before = original.get(i), after = plan.get(i);
                        assertFalse(before.moved);
                        assertEquals(before.id, after.id);
                        assertEquals(before.width, after.width);
                        assertEquals(before.height, after.height);
                        assertEquals(before.dock, after.dock);
                        if (before.dock || before.page == 0
                                || (before.x + before.width <= to.columns && before.y + before.height <= to.rows)) {
                            assertEquals(before.page, after.page);
                            assertEquals(before.x, after.x);
                            assertEquals(before.y, after.y);
                        }
                        if (after.dock) continue;
                        assertTrue(after.x >= 0 && after.x + after.width <= to.columns);
                        assertTrue(after.y >= 0 && after.y + after.height <= to.rows);
                        for (Item prior : plan.subList(0, i)) {
                            assertFalse(!prior.dock && prior.page == after.page
                                    && prior.x < after.x + after.width && after.x < prior.x + prior.width
                                    && prior.y < after.y + after.height && after.y < prior.y + prior.height);
                        }
                    }
                }
            }
        }
    }

    private void assertBlocked(List<Item> items) {
        assertNull(DesktopGridPlan.reflow(5, 5, R4C4, 5, 2,
                Arrays.asList(0L, 7L), items, () -> { throw new AssertionError("Unexpected page"); }));
    }
}
