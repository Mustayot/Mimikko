package org.mimikko.launcher.planner;

import java.time.LocalDate;

/** Four independently browsable week strips and 28 linked daily task pages. */
final class SchedulePages {
    private final LocalDate first;
    private final int today;
    private int selected;
    private int week;

    SchedulePages(LocalDate date) {
        first = Roster.firstDay(date);
        today = date.getDayOfWeek().getValue() % 7;
        today();
    }

    int selected() {
        return selected;
    }

    int week() {
        return week;
    }

    LocalDate date() {
        return date(selected);
    }

    LocalDate date(int index) {
        if (index < 0 || index >= Roster.DAYS) throw new IllegalArgumentException();
        return first.plusDays(index);
    }

    void browse(int page) {
        if (page < 0 || page >= Roster.DAYS / 7) throw new IllegalArgumentException();
        week = page;
    }

    void select(int index) {
        date(index);
        selected = index;
        browse(index / 7);
    }

    void today() {
        select(today);
    }
}
