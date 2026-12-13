package org.mimikko.launcher.planner;

import java.time.LocalDate;

/** Four independently browsable week strips and 28 linked daily task pages. */
final class SchedulePages {
    private final LocalDate first;
    private final int today;
    private int selected;
    private int week;
    private boolean positioning;

    SchedulePages(LocalDate date) {
        first = Roster.firstDay(date);
        today = date.getDayOfWeek().getValue() % 7;
        selected = today;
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
        if (positioning) return;
        if (page < 0 || page >= Roster.DAYS / 7) throw new IllegalArgumentException();
        week = page;
    }

    int today() {
        return today;
    }

    void select(int index, Runnable display) {
        // RecyclerView.scrollToPosition stops a drag/fling first and can synchronously
        // report IDLE with the old page still fully visible on either pager.
        if (positioning) return;
        date(index);
        selected = index;
        week = index / 7;
        positioning = true;
        try {
            display.run();
        } finally {
            positioning = false;
        }
    }
}
