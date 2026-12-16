package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import org.junit.Test;

import java.time.LocalDate;
import java.util.HashMap;
import java.util.Map;

public final class CheckInRecordsTest {
    @Test public void noDatesBeforeFirstLocalStampOrAfterToday() {
        long end = LocalDate.parse("2024-03-01").toEpochDay();
        Map<Long, Long> dates = new HashMap<>();
        dates.put(end - 3, end - 3);
        dates.put(end - 1, end);
        dates.put(end, end);
        dates.put(end + 1, end + 1);
        CheckInRecords page = new CheckInRecords(
                new CheckInRecords.Window(end - 3, end, 10), dates);
        assertNull(page.older);
        assertNull(page.newer);
        assertEquals(4, page.days.size());
        assertFalse(page.days.get(0).makeup());
        assertEquals("2024-02-29", page.days.get(1).date.toString());
        assertTrue(page.days.get(1).makeup());
        assertEquals(page.days.get(0).date, page.days.get(1).recorded);
        assertNull(page.days.get(2).recorded);
        assertFalse(page.days.get(2).makeup());
        assertEquals("2024-02-27", page.days.get(3).date.toString());
    }

    @Test public void sparsePagesRoundTripAtEveryBoundaryWithoutReanchoring() {
        for (int length = 1; length <= 367; length++) {
            long end = LocalDate.parse("2027-01-01").toEpochDay();
            long first = end - length + 1;
            CheckInRecords.Window window = new CheckInRecords.Window(first, end, 99);
            int remaining = length;
            while (window != null) {
                assertEquals(99, window.throughSequence);
                assertEquals(end, window.today);
                assertEquals(first + remaining - 1, window.end);
                assertEquals(Math.min(remaining, 30), window.end - window.start + 1);
                CheckInRecords.Window older = window.older();
                if (older != null) {
                    assertEquals(window.start, older.newer().start);
                    assertEquals(window.end, older.newer().end);
                }
                remaining -= window.end - window.start + 1;
                window = older;
            }
            assertEquals(0, remaining);
        }
    }
}
