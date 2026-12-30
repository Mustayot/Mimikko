package org.mimikko.launcher.companion;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/** A read-only page of civil dates, distinct from the mixed receipt log and make-up eligibility. */
final class CheckInRecords {
    // SignRecordActivity requests 30. Locally page by date, not by the number of stamps.
    static final int DAYS = 30;

    static final class Window {
        final long first, today, throughSequence;
        final long start, end;

        Window(long first, long today, long throughSequence) {
            this(first, today, throughSequence, today);
        }

        private Window(long first, long today, long throughSequence, long end) {
            this.first = first;
            this.today = today;
            this.throughSequence = throughSequence;
            this.end = end;
            start = Math.max(first, end - DAYS + 1);
        }

        Window older() {
            return start <= first ? null : new Window(first, today, throughSequence, start - 1);
        }

        Window newer() {
            return end >= today ? null : new Window(first, today, throughSequence, end + DAYS);
        }
    }

    static final class Day {
        final LocalDate date;
        // Null means no local stamp, never a failed server request. No exact time was stored.
        final LocalDate recorded;

        Day(long target, Long recorded) {
            date = LocalDate.ofEpochDay(target);
            this.recorded = recorded == null ? null : LocalDate.ofEpochDay(recorded);
        }

        boolean makeup() { return recorded != null && !recorded.equals(date); }
    }

    final Window window, older, newer;
    final List<Day> days;

    CheckInRecords(Window window, Map<Long, Long> recorded) {
        this.window = window;
        older = window.older();
        newer = window.newer();
        List<Day> rows = new ArrayList<>();
        for (long date = window.end; date >= window.start; date--) {
            rows.add(new Day(date, recorded.get(date)));
        }
        days = Collections.unmodifiableList(rows);
    }
}
