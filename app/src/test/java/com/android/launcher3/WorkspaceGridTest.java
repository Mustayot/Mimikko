package com.android.launcher3;

import static org.junit.Assert.*;

import com.android.launcher3.WorkspaceGrid.Item;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.atomic.AtomicLong;

import org.junit.Test;

public class WorkspaceGridTest {
    private static Item icon(long id, long page, int x, int y) {
        return new Item(id, page, x, y, 1, 1, false);
    }

    @Test public void emptySingletonDuplicatesAndUnavailableProfiles() {
        assertTrue(StarterLayout.resolve(4, (s, p) -> null).isEmpty());
        assertTrue(StarterLayout.resolve(-1, (s, p) -> "bad").isEmpty());
        List<StarterLayout.Group> one = StarterLayout.resolve(4,
                (s, p) -> s == 4 && p.endsWith(".music") ? "one" : null);
        assertEquals(1, one.size());
        assertEquals(Arrays.asList("one"), one.get(0).members);
        assertEquals(1, StarterLayout.resolve(0, (s, p) -> "repeated").size());
        assertTrue(StarterLayout.resolve(1, (s, p) -> s == 0 ? "owner" : null).isEmpty());
    }

    @Test public void fullPresetReservesAllValidCellsBeforeOverflow() {
        List<Item> items = new ArrayList<>();
        for (StarterLayout.Group group : StarterLayout.resolve(0, (s, p) -> p + "/.Main")) {
            int i = group.position;
            assertEquals(2, group.members.size());
            items.add(icon(i, 8, i % 4, i / 4));
        }
        assertEquals(8, items.size());
        new WorkspaceGrid(3, 3, 3, 1, Arrays.asList(0L, 8L), () -> 9).place(items);
        Long[] cells = new Long[9];
        for (Item item : items) {
            assertEquals(8, item.page);
            assertNull(cells[item.y * 3 + item.x]);
            cells[item.y * 3 + item.x] = item.id;
        }
        assertArrayEquals(new Long[]{0L, 1L, 2L, 4L, 5L, 6L, 3L, 7L, null}, cells);
    }

    @Test public void spansManualCompanionDockReservedSlotsAndOverflow() {
        Item manual = icon(1, 0, 1, 0);
        Item duplicate = icon(2, 0, 1, 0);
        Item service = icon(3, -301, 0, 0);
        Item widget = new Item(4, 12, 0, 0, 2, 2, false);
        Item collide = icon(5, 12, 1, 1);
        Item dock = new Item(6, 2, 0, 1, 1, 1, true);
        Item drawer = new Item(7, 1, 1, 0, 1, 1, true);
        Item staleDock = new Item(8, 8, 8, 0, 1, 1, true);
        Item invalid = new Item(9, 12, 0, 0, 4, 1, false);
        AtomicLong next = new AtomicLong(12);
        new WorkspaceGrid(3, 2, 3, 1, Arrays.asList(-301L, 12L, 0L), next::incrementAndGet)
                .place(Arrays.asList(manual, duplicate, service, widget, collide, dock, drawer,
                        staleDock, invalid));
        assertFalse(manual.moved || widget.moved || dock.moved || invalid.moved);
        assertTrue(dock.dock);
        assertEquals(12, duplicate.page);
        assertEquals(2, duplicate.x);
        assertEquals(0, duplicate.y);
        assertEquals(12, service.page);
        assertEquals(2, service.x);
        assertEquals(1, service.y);
        assertEquals(13, collide.page);
        assertEquals(0, collide.x);
        assertEquals(1, drawer.x);
        assertEquals(2, staleDock.x);
        assertFalse(drawer.dock || staleDock.dock);
        assertEquals(13, next.get());
    }

    @Test public void reloadAndExpansionDoNotRepackManualEdits() {
        Item manual = icon(1, 42, 1, 1);
        Item other = icon(2, 8, 2, 2);
        for (int width : new int[]{3, 4, 3}) {
            new WorkspaceGrid(width, 3, 3, 1, Arrays.asList(8L, 42L), () -> 43)
                    .place(Arrays.asList(manual, other));
            assertFalse(manual.moved || other.moved);
        }
    }

    @Test public void narrowGridAllocatesAnotherPageWithoutReusingReservedIds() {
        List<Item> items = new ArrayList<>();
        for (int i = 0; i < 8; i++) items.add(icon(i, 7, i % 4, i / 4));
        AtomicLong pages = new AtomicLong(7);
        new WorkspaceGrid(3, 2, 3, 1, Arrays.asList(7L, 0L), pages::incrementAndGet)
                .place(items);
        for (int i = 0; i < 8; i++) {
            Item item = items.get(i);
            boolean overflow = i % 4 == 3;
            assertEquals(overflow ? 8 : 7, item.page);
            assertEquals(overflow ? i / 4 : i % 4, item.x);
            assertEquals(overflow ? 0 : i / 4, item.y);
        }
        assertEquals(8, pages.get());
    }

    @Test public void clampingWouldLoseTwoPositionsAndAllocatorDoesNot() {
        java.util.Set<Integer> clamped = new java.util.HashSet<>();
        for (int i = 0; i < 8; i++) clamped.add(3 * (i / 4) + Math.min(2, i % 4));
        assertEquals(6, clamped.size());
        for (int width = 2; width <= 6; width++) {
            for (int height = 2; height <= 6; height++) {
                List<Item> items = new ArrayList<>();
                for (int i = 0; i < 80; i++) {
                    int size = i % 3 == 0 ? 2 : 1;
                    items.add(new Item(i, 8, i % 7, i / 7, size, size, false));
                }
                AtomicLong next = new AtomicLong(8);
                new WorkspaceGrid(width, height, 3, 1, Arrays.asList(8L, 0L), next::incrementAndGet)
                        .place(items);
                java.util.Set<String> occupied = new java.util.HashSet<>();
                for (Item item : items) {
                    assertTrue(item.page > 0);
                    for (int y = item.y; y < item.y + item.height; y++) {
                        for (int x = item.x; x < item.x + item.width; x++) {
                            assertTrue(x >= 0 && y >= 0 && x < width && y < height);
                            assertTrue(occupied.add(item.page + ":" + x + ":" + y));
                        }
                    }
                }
                assertEquals(161, occupied.size());
            }
        }
    }
}
