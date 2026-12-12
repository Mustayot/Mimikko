package com.android.launcher3;

import static org.junit.Assert.*;

import com.android.launcher3.DesktopSnapshot.Spot;
import com.android.launcher3.WorkspaceGrid.Item;

import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import org.junit.Test;

public class DesktopLayoutTest {
    @Test public void gridChangeRespectsWidgetAndSkipsUnavailableAndReplays() throws Exception {
        DesktopSnapshot snapshot = new DesktopSnapshot(0, true);
        Spot app = new Spot("app", 1, 0, 0);
        snapshot.add(app);
        snapshot.add(new Spot("gone", 0, 0, 0));
        List<Item> local = Arrays.asList(new Item(1, 3, 0, 0, 2, 1, false),
                new Item(2, 0, 1, 0, 1, 1, false));
        for (int i = 0; i < 2; i++) {
            List<Item> moves = DesktopLayout.plan(snapshot, local, Collections.singletonMap(
                    app.fingerprint, 2L), Arrays.asList(0L, 3L), 2, 2, 3, 1, () -> 5);
            assertEquals(1, moves.size());
            assertEquals(3, moves.get(0).page);
            assertEquals(1, moves.get(0).y);
            local.set(1, moves.get(0));
        }
    }

    @Test public void allocationFailureLeavesOriginalObjectsUntouched() throws Exception {
        DesktopSnapshot snapshot = new DesktopSnapshot(0, false);
        Spot app = new Spot("app", -1, 1, 0);
        snapshot.add(app);
        Item item = new Item(2, 0, 0, 0, 1, 1, false);
        assertThrows(IllegalStateException.class, () -> DesktopLayout.plan(snapshot,
                Collections.singletonList(item), Collections.singletonMap(app.fingerprint, 2L),
                Collections.singletonList(0L), 1, 1, 3, 1, () -> 0));
        assertEquals(0, item.page);
        assertFalse(item.moved);
    }
}
