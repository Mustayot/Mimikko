package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.time.Clock;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.ZoneOffset;
import java.util.HashSet;
import java.util.Set;

import org.junit.Test;

public final class MakeupCalendarTest {
    private static Journal journal(String today) {
        Clock clock = Clock.fixed(LocalDate.parse(today).atStartOfDay().toInstant(ZoneOffset.UTC),
                ZoneOffset.UTC);
        return new Journal(clock, 0, 0, 0, 0);
    }

    @Test public void sharedSundayWeekNeedsOnlyTheNewerPage() {
        // 2026-12-27 (Sun) through 2027-01-01 (Fri).
        MakeupCalendar calendar = new MakeupCalendar(journal("2027-01-02"));
        assertEquals(YearMonth.of(2027, 1), calendar.first);
        assertEquals(calendar.first, calendar.last);
        assertEquals(LocalDate.of(2026, 12, 27), calendar.start(calendar.first));
    }

    @Test public void tailAlreadyVisibleDoesNotAddAnEmptyPage() {
        // 2026-12-26 through 2026-12-31 are in December.
        MakeupCalendar december = new MakeupCalendar(journal("2027-01-01"));
        assertEquals(YearMonth.of(2026, 12), december.last);
        // April 2026 starts on Wednesday; March 29 to April 4 share one row.
        MakeupCalendar calendar = new MakeupCalendar(journal("2026-04-03"));
        assertEquals(YearMonth.of(2026, 3), calendar.first);
        assertEquals(calendar.first, calendar.last);
        assertEquals(35, calendar.cells(calendar.last));
    }

    @Test public void sundayMonthBoundaryNeedsBothPages() {
        MakeupCalendar calendar = new MakeupCalendar(journal("2023-10-03"));
        assertEquals(YearMonth.of(2023, 9), calendar.first);
        assertEquals(YearMonth.of(2023, 10), calendar.last);
        assertEquals(35, calendar.cells(calendar.last));
        assertEquals(LocalDate.of(2023, 10, 1), calendar.start(calendar.last));
    }

    @Test public void onlyMissedPastDatesAreSelectableAndKeepTheirIdentity() {
        Journal journal = journal("2024-03-04");
        journal.stamped.add(journal.stamp(2).target);
        MakeupCalendar calendar = new MakeupCalendar(journal);
        assertNull(calendar.available(journal.today));
        assertNull(calendar.available(journal.today.minusDays(2)));
        assertTrue(calendar.stamped(journal.today.minusDays(2)));
        assertFalse(calendar.stamped(journal.today));
        assertNull(calendar.available(journal.today.minusDays(Journal.WINDOW)));
        assertNull(calendar.available(journal.today.plusDays(1)));
        Journal.Entry february = calendar.available(LocalDate.of(2024, 2, 29));
        assertEquals(Journal.Kind.STAMP, february.kind);
        assertEquals(journal.stamp(4).target, february.target);
        assertFalse(journal("2024-03-07").eligible(february));
        assertEquals(1, journal.stamped.size());
    }

    @Test public void allPastLocalTargetsRemainReachableAcrossMonthLayouts() {
        LocalDate today = LocalDate.of(2024, 1, 1);
        for (int day = 0; day < 1461; day++) {
            Journal journal = journal(today.plusDays(day).toString());
            MakeupCalendar calendar = new MakeupCalendar(journal);
            Set<Long> seen = new HashSet<>();
            for (YearMonth page = calendar.first; !page.isAfter(calendar.last);
                    page = page.plusMonths(1)) {
                LocalDate start = calendar.start(page);
                assertEquals(DayOfWeek.SUNDAY, start.getDayOfWeek());
                assertTrue(calendar.cells(page) == 35 || calendar.cells(page) == 42);
                for (int i = 0; i < calendar.cells(page); i++) {
                    Journal.Entry entry = calendar.available(start.plusDays(i));
                    if (entry != null) seen.add(entry.target);
                }
            }
            assertEquals(Journal.WINDOW - 1, seen.size());
            for (int i = 1; i < Journal.WINDOW; i++) assertTrue(seen.contains(journal.stamp(i).target));
        }
    }
}
