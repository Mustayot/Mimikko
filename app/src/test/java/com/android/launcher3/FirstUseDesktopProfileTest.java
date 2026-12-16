package com.android.launcher3;

import com.android.launcher3.WorkspaceGrid.Item;

import org.junit.Test;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;

import static com.android.launcher3.ClassicGridProfile.*;
import static org.junit.Assert.*;

public class FirstUseDesktopProfileTest {
    @Test public void firstUseSelectionRequiresNativeEmptyFlagAndBothTablesEmpty() {
        AtomicInteger reads = new AtomicInteger();
        assertEquals(4, startupId(4, true, () -> { throw new AssertionError("Already selected"); }));
        assertEquals(0, startupId(0, false, () -> { throw new AssertionError("Not first use"); }));
        assertEquals(0, startupId(0, true, () -> { reads.incrementAndGet(); return false; }));
        assertEquals(FIRST_USE, startupId(0, true, () -> { reads.incrementAndGet(); return true; }));
        assertEquals(2, reads.get());
    }

    @Test public void partnerAndEstablishedStockPathsDoNotAdoptTheFirstUseProfile() {
        assertNull(resolveStartupProfile(FIRST_USE, true));
        assertNull(resolveStartupProfile(0, false));
        assertNull(resolveStartupProfile(0, true));
        assertSame(R5C4, resolveStartupProfile(FIRST_USE, false));
        assertSame(R4C5, resolveStartupProfile(3, true));
    }

    @Test public void narrowFirstUseKeepsPresetOrderAndTheClassicDock() {
        ClassicGridProfile profile = resolveStartupProfile(FIRST_USE, false);
        Map<String, Boolean> visible = new LinkedHashMap<>();
        Map<StarterLayout.Role, String> dockHandlers = new LinkedHashMap<>();
        for (StarterLayout.Role role : StarterLayout.Role.values()) {
            String key = "fixture/" + role.name();
            dockHandlers.put(role, key);
            visible.put(key, true);
        }
        for (String[] group : ClassicPresets.GROUPS) {
            visible.put(group[0], false);
        }
        StarterLayout defaults = StarterLayout.resolve(0, 5, 2,
                visible, dockHandlers::get, pkg -> null);
        assertEquals(Arrays.asList(0, 1, 3, 4), new ArrayList<>(defaults.dock.keySet()));
        assertEquals(Arrays.asList("fixture/DIAL", "fixture/MESSAGES", "fixture/BROWSER",
                "fixture/CAMERA"), new ArrayList<>(defaults.dock.values()));

        List<Item> rows = new ArrayList<>();
        for (StarterLayout.Group group : defaults.groups) {
            int pos = group.position;
            rows.add(new Item(pos, 4, pos % 4, pos / 4, 1, 1, false));
        }
        WorkspaceGrid grid = new WorkspaceGrid(profile.columns, profile.rows, 5, 2,
                Arrays.asList(0L, 4L), () -> { throw new AssertionError("Unexpected overflow"); });
        grid.place(rows);
        WorkspaceGrid.Vacancy next = grid.compactFirstUse();
        assertEquals(8, rows.size());
        for (int i = 0; i < rows.size(); i++) {
            Item row = rows.get(i);
            assertEquals(i, row.id);
            assertEquals(4L, row.page);
            assertEquals(i % 4, row.x);
            assertEquals(i / 4, row.y);
            assertFalse(row.moved);
        }
        assertEquals(4L, next.page);
        assertEquals(0, next.x);
        assertEquals(2, next.y);
    }

    @Test public void aLegacyNarrowProfileStillSupportsLosslessOverflowAndReopen() {
        assertNull(resolveStartupProfile(0, false));
        List<Item> rows = new ArrayList<>();
        for (int i = 0; i < 8; i++) rows.add(new Item(i, 4, i % 4, i / 4, 1, 1, false));
        WorkspaceGrid before = new WorkspaceGrid(3, 2, 3, 1,
                Arrays.asList(0L, 4L), () -> 5L);
        before.place(rows);
        assertEquals(5L, rows.get(3).page);
        assertEquals(5L, rows.get(7).page);

        List<Item> cold = new ArrayList<>();
        for (Item row : rows) {
            cold.add(new Item(row.id, row.page, row.x, row.y, 1, 1, false));
        }
        new WorkspaceGrid(3, 2, 3, 1, Arrays.asList(0L, 4L, 5L),
                () -> { throw new AssertionError("Second overflow"); }).place(cold);
        assertFalse(cold.stream().anyMatch(row -> row.moved));
    }
}
