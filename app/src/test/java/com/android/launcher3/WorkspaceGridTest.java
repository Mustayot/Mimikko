package com.android.launcher3;

import static org.junit.Assert.*;

import com.android.launcher3.WorkspaceGrid.Item;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicLong;

import org.junit.Test;

public class WorkspaceGridTest {
    private static Item icon(long id, long page, int x, int y) {
        return new Item(id, page, x, y, 1, 1, false);
    }

    private static StarterLayout defaults(long serial, Map<String, Boolean> apps) {
        return StarterLayout.resolve(serial, 5, 2, apps, role -> null, pkg -> null);
    }

    @Test public void emptySingletonDuplicatesAndUnavailableProfiles() {
        Map<String, Boolean> apps = new LinkedHashMap<>();
        assertTrue(defaults(4, apps).groups.isEmpty());
        String late = "com.baidu.netdisk/com.baidu.netdisk.ui.Navigate";
        apps.put(late, true);
        assertTrue(defaults(-1, apps).groups.isEmpty());
        List<StarterLayout.Group> one = defaults(4, apps).groups;
        assertEquals(1, one.size()); // No duplicate under System apps.
        assertEquals(Arrays.asList(late), one.get(0).members);
        assertEquals(7, one.get(0).position);
        assertEquals(0, one.get(0).column(0, 4));
        assertEquals(0, one.get(0).row(0, 4));
        StarterLayout dock = StarterLayout.resolve(4, 5, 2, apps, role -> late, pkg -> null);
        assertEquals(1, dock.dock.size());
        assertTrue(dock.groups.isEmpty());
    }

    @Test public void fullPresetReservesAllValidCellsBeforeOverflow() {
        List<Item> items = new ArrayList<>();
        Map<String, Boolean> apps = new LinkedHashMap<>();
        for (String[] group : ClassicPresets.GROUPS) {
            apps.put(group[1], false);
            apps.put(group[0], false);
        }
        for (StarterLayout.Group group : defaults(0, apps).groups) {
            int i = group.position;
            assertEquals(2, group.members.size());
            assertEquals(ClassicPresets.GROUPS[i][0], group.members.get(0));
            items.add(icon(i, 8, group.column(i, 3), group.row(i, 3)));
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
