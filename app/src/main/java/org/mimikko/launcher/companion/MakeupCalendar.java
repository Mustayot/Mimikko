package org.mimikko.launcher.companion;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.temporal.TemporalAdjusters;

/** Provisional L3 ReSignCalendarView paging over locally recorded civil dates. */
final class MakeupCalendar {
    final YearMonth first, last;
    private final Journal journal;

    MakeupCalendar(Journal journal) {
        this.journal = journal;
        LocalDate oldest = journal.today.minusDays(Journal.WINDOW - 1);
        LocalDate newest = journal.today.minusDays(1);
        YearMonth from = YearMonth.from(oldest);
        YearMonth to = YearMonth.from(newest);
        // Suppress an edge page only if its dates fit in the adjacent boundary week.
        if (from.isBefore(to) && !oldest.isBefore(start(from.plusMonths(1)))) {
            from = from.plusMonths(1);
        }
        if (from.isBefore(to) && !newest.isAfter(to.minusMonths(1).atEndOfMonth()
                .with(TemporalAdjusters.nextOrSame(DayOfWeek.SATURDAY)))) {
            to = to.minusMonths(1);
        }
        first = from;
        last = to;
    }

    LocalDate start(YearMonth page) {
        return page.atDay(1).with(TemporalAdjusters.previousOrSame(DayOfWeek.SUNDAY));
    }

    int cells(YearMonth page) {
        return start(page).plusDays(34).isBefore(page.atEndOfMonth()) ? 42 : 35;
    }

    Journal.Entry available(LocalDate date) {
        if (!date.isBefore(journal.today)) return null;
        Journal.Entry entry = new Journal.Entry(Journal.Kind.STAMP, date.toEpochDay());
        return journal.eligible(entry) ? entry : null;
    }

    boolean stamped(LocalDate date) {
        return date.isBefore(journal.today) && journal.stamped.contains(date.toEpochDay());
    }
}
