package org.mimikko.launcher.planner;

import static org.junit.Assert.*;

import java.time.LocalDate;

import org.junit.Test;

public class ScheduleNavigationTest {
    private static final int SUN = Recurrence.bit(0);
    private static final int MON = Recurrence.bit(1);
    private static final int TUE = Recurrence.bit(2);
    private static final int WED = Recurrence.bit(3);
    private static final int THU = Recurrence.bit(4);

    private WeekSweep start(int mask, int index) {
        WeekSweep sweep = new WeekSweep(mask);
        for (int i = 0; i < 7; i++) sweep.bounds(i, 30 * i, 30 * i + 24);
        sweep.down(index, 30 * index + 12, 12);
        return sweep;
    }

    @Test public void draggingInvertsMixedDaysRetractsAndCommitsOnlyOnRelease() {
        WeekSweep sweep = start(MON | WED, 1);
        assertEquals(WED, sweep.preview());
        sweep.move(121, 12, 24);
        assertEquals(TUE | THU, sweep.preview());
        assertEquals(MON | WED, sweep.committed());
        sweep.move(87, 11, 24);
        assertEquals(TUE | WED, sweep.preview());
        sweep.up();
        assertEquals(TUE | WED, sweep.committed());
        sweep.toggle(1);
        assertEquals(MON | TUE | WED, sweep.committed());
    }

    @Test public void crossingTheOriginFlipsTheAnchorAndCancelRollsEverythingBack() {
        WeekSweep sweep = start(0, 2);
        sweep.move(121, 12, 24);
        sweep.move(10, 12, 24);
        assertEquals(SUN | MON, sweep.preview());
        sweep.move(72, 12, 24);
        assertEquals(TUE, sweep.preview());
        sweep.cancel();
        sweep.up();
        assertEquals(0, sweep.preview());
        assertEquals(0, sweep.committed());
    }

    @Test public void exactEdgesDoNotAddANeighborAndTheReleaseDoesNotSampleANewPosition() {
        WeekSweep sweep = start(0, 0);
        sweep.move(30, 12, 24);
        assertEquals(SUN, sweep.preview());
        sweep.move(30.01f, 12, 24);
        assertEquals(SUN | MON, sweep.preview());
        sweep.up();
        assertEquals(SUN | MON, sweep.committed());
        assertThrows(IllegalArgumentException.class, () -> new WeekSweep(2));
    }

    @Test public void browsingWeekDoesNotSelectADayUntilTappedAndDayPagesRetargetTheStrip() {
        LocalDate today = LocalDate.of(2024, 2, 29);
        SchedulePages pages = new SchedulePages(today);
        assertEquals(4, pages.selected());
        pages.browse(3);
        assertEquals(today, pages.date());
        pages.select(25, () -> {});
        assertEquals(today.plusWeeks(3), pages.date());
        pages.select(20, () -> {});
        assertEquals(2, pages.week());
        assertEquals(LocalDate.of(2024, 3, 16), pages.date());
        pages.select(pages.today(), () -> {});
        assertEquals(today, pages.date());
        assertEquals(0, pages.week());
    }

    @Test public void interruptedPagersCannotReportTheOldVisiblePageOverTodayOrATab() {
        LocalDate today = LocalDate.of(2026, 12, 31);
        SchedulePages pages = new SchedulePages(today);
        pages.select(27, () -> {});
        Runnable oldIdle = () -> {
            pages.browse(3);
            pages.select(27, () -> fail("stale daily IDLE reached the heading"));
        };
        pages.select(pages.today(), oldIdle);
        assertEquals(today, pages.date());
        assertEquals(0, pages.week());
        pages.select(8, oldIdle);
        assertEquals(8, pages.selected());
        assertEquals(1, pages.week());
        pages.select(27, () -> assertEquals(3, pages.week()));
        assertEquals(27, pages.selected());
        pages.browse(1);
        assertEquals(1, pages.week());
        assertEquals(27, pages.selected());
    }

    @Test public void interruptedDisplayCannotSuppressSubsequentGenuineSwipes() {
        SchedulePages pages = new SchedulePages(LocalDate.of(2026, 12, 31));
        assertThrows(IllegalStateException.class, () -> pages.select(27, () -> {
            pages.browse(1);
            throw new IllegalStateException();
        }));
        assertEquals(3, pages.week());
        pages.browse(2);
        assertEquals(2, pages.week());
        pages.select(0, () -> assertEquals(0, pages.week()));
        assertEquals(0, pages.selected());
    }

    @Test public void allTwentyEightDaysRemainInRangeAcrossTheYear() {
        SchedulePages pages = new SchedulePages(LocalDate.of(2026, 12, 31));
        for (int i = 0; i < 28; i++) {
            pages.select(i, () -> {});
            assertEquals(i / 7, pages.week());
            assertEquals(LocalDate.of(2026, 12, 27).plusDays(i), pages.date());
        }
        assertThrows(IllegalArgumentException.class, () -> pages.select(-1, () -> {}));
        assertThrows(IllegalArgumentException.class, () -> pages.select(28, () -> {}));
        assertThrows(IllegalArgumentException.class, () -> pages.browse(4));
    }
}
