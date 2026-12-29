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

    long[] save() {
        return new long[]{date().toEpochDay(), date(week * 7).toEpochDay()};
    }

    boolean restore(long[] saved) {
        if (saved.length != 2) return false;
        long start = first.toEpochDay();
        long end = start + Roster.DAYS;
        if (saved[0] < start || saved[0] >= end || saved[1] < start || saved[1] >= end
                || (saved[1] - start) % 7 != 0) return false;
        selected = (int) (saved[0] - start);
        // Donor ViewPager restores after the strip. A later-week page callback
        // moves its strip to that week; a current-week day leaves its anchor alone.
        week = selected < 7 ? (int) (saved[1] - start) / 7 : selected / 7;
        return true;
    }

    int today() {
        return today;
    }

    void select(int index, Runnable display) {
        // RecyclerView.scrollToPosition stops a drag/fling first and can synchronously
        // report IDLE before the week strip reaches its new position.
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
