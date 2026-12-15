package com.android.launcher3;

import org.junit.Test;
import java.util.List;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

public class DrawerBatchSelectionTest {
    @Test public void appRowsShareCapacityAndCanReleaseASelection() {
        DrawerBatchSelection rows = new DrawerBatchSelection(2);
        assertEquals(2, rows.remaining());
        assertTrue(rows.toggle("personal/app"));
        assertTrue(rows.toggle("work/app"));
        assertEquals(0, rows.remaining());
        assertFalse(rows.toggle("personal/other"));
        assertTrue(rows.checked("personal/app"));
        assertTrue(rows.checked("work/app"));
        assertTrue(rows.toggle("personal/app"));
        assertFalse(rows.checked("personal/app"));
        assertTrue(rows.toggle("personal/other"));
        assertEquals(List.of("work/app", "personal/other"), rows.ordered());
    }

    @Test public void absentOrUnidentifiedRowsCannotConsumeSpace() {
        DrawerBatchSelection rows = new DrawerBatchSelection(1);
        assertFalse(rows.toggle(null));
        assertEquals(1, rows.remaining());
        assertTrue(rows.ordered().isEmpty());
        assertTrue(rows.toggle("same"));
        assertTrue(rows.toggle("same"));
        assertEquals(1, rows.remaining());
        assertTrue(rows.ordered().isEmpty());
    }

    @Test public void dismissingAndReopeningCannotReuseASelection() {
        DrawerBatchSelection closed = new DrawerBatchSelection(3);
        assertTrue(closed.toggle("first"));
        DrawerBatchSelection reopened = new DrawerBatchSelection(1);
        assertFalse(reopened.checked("first"));
        assertTrue(reopened.ordered().isEmpty());
        assertEquals(1, reopened.remaining());
    }
}
