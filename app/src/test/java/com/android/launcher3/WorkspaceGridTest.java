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
        StarterLayout layout = defaults(4, apps);
        assertTrue(layout.system.members.isEmpty());
        List<StarterLayout.Group> one = layout.groups;
        assertEquals(1, one.size()); // No duplicate under System apps.
        assertEquals(Arrays.asList(late), one.get(0).members);
        assertEquals(7, one.get(0).position);
        assertFalse(one.get(0).needsFolder());
        Item singleton = icon(7, 8, 3, 1);
        WorkspaceGrid grid = new WorkspaceGrid(4, 5, 5, 2, Arrays.asList(0L, 8L), () -> 9);
        grid.place(Arrays.asList(singleton));
        assertFalse(singleton.moved);
        WorkspaceGrid.Vacancy next = grid.compactFirstUse();
        assertTrue(singleton.moved);
        assertEquals(0, singleton.x);
        assertEquals(0, singleton.y);
        assertEquals(1, next.x);
        assertEquals(0, next.y);
        // n/o's resolve groups each insert their own favorite at the exact XML rank;
        // the exact F component independently retains its preset position. Only the
        // residual System-app pass excludes already represented components.
        String residual = "system/other";
        apps.put(residual, true);
        StarterLayout dock = StarterLayout.resolve(4, 5, 2, apps, role -> late, pkg -> null);
        assertEquals(Arrays.asList(0, 1, 3, 4), new ArrayList<>(dock.dock.keySet()));
        assertEquals(Arrays.asList(late, late, late, late), new ArrayList<>(dock.dock.values()));
        assertEquals(1, dock.groups.size());
        assertEquals(7, dock.groups.get(0).position);
        assertEquals(Arrays.asList(late), dock.groups.get(0).members);
        assertFalse(dock.groups.get(0).needsFolder());
        assertEquals(8, dock.system.position);
        assertEquals(Arrays.asList(residual), dock.system.members);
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
            items.add(icon(i, 8, i % 4, i / 4));
        }
        assertEquals(8, items.size());
        WorkspaceGrid grid = new WorkspaceGrid(3, 3, 3, 1, Arrays.asList(0L, 8L), () -> 9);
        grid.place(items);
        WorkspaceGrid.Vacancy next = grid.compactFirstUse();
        assertEquals(8, next.page);
        assertEquals(2, next.x);
        assertEquals(2, next.y);
        Long[] cells = new Long[9];
        for (Item item : items) {
            assertEquals(8, item.page);
            assertNull(cells[item.y * 3 + item.x]);
            cells[item.y * 3 + item.x] = item.id;
        }
        assertArrayEquals(new Long[]{0L, 1L, 2L, 4L, 5L, 6L, 3L, 7L, null}, cells);
    }

    @Test public void aSparsePresetPacksBeforeTheSystemDestinationOnWideAndNarrowGrids() {
        for (int width : new int[]{3, 4, 5}) {
            WorkspaceGrid grid = new WorkspaceGrid(width, 3, 5, 2, Arrays.asList(0L, 8L), () -> 9);
            Item first = icon(1, 8, 1, 0);
            Item second = icon(2, 8, 0, 1);
            Item last = icon(3, 8, 1, 1);
            grid.place(Arrays.asList(first, second, last));
            WorkspaceGrid.Vacancy next = grid.compactFirstUse();
            assertEquals(0, first.x);
            assertEquals(1, second.x);
            assertEquals(2, last.x);
            assertEquals(0, first.y + second.y + last.y);
            assertEquals(3 % width, next.x);
            assertEquals(3 / width, next.y);
        }
    }

    @Test public void compactionIsStablePageLocalAndNeverPullsSpansOrReservedItems() {
        Item companion = icon(1, 0, 2, 1);
        Item dock = new Item(2, 1, 1, 0, 1, 1, true);
        Item widget = new Item(3, 12, 1, 0, 2, 2, false);
        Item early = icon(4, 12, 0, 1);
        Item late = icon(5, 12, 2, 2);
        Item lastPage = icon(6, 7, 2, 2);
        WorkspaceGrid grid = new WorkspaceGrid(3, 3, 5, 2, Arrays.asList(0L, 12L, 7L, 9L), () -> 13);
        grid.place(Arrays.asList(late, companion, dock, widget, early, lastPage));
        WorkspaceGrid.Vacancy next = grid.compactFirstUse();
        assertFalse(companion.moved || dock.moved || widget.moved);
        assertTrue(early.moved && late.moved && lastPage.moved);
        assertEquals(0, early.x);
        assertEquals(0, early.y);
        assertEquals(0, late.x);
        assertEquals(1, late.y);
        assertEquals(7, lastPage.page);
        assertEquals(0, lastPage.x);
        assertEquals(0, lastPage.y);
        assertEquals(7, next.page); // Screen order, not numeric ID or the trailing empty page.
        assertEquals(1, next.x);
        assertEquals(0, next.y);
    }

    @Test public void unmappedOrFullLastPageNeverReturnsAnOccupiedOrigin() {
        WorkspaceGrid grid = new WorkspaceGrid(2, 2, 5, 2, Arrays.asList(0L, 8L, 9L), () -> 10);
        grid.place(Arrays.asList(icon(1, 0, 1, 0)));
        assertNull(grid.compactFirstUse());
        grid.place(Arrays.asList(icon(2, 8, 0, 0), new Item(3, 9, 0, 0, 2, 2, false)));
        assertNull(grid.compactFirstUse());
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
