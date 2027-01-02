package org.mimikko.launcher.planner;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneOffset;
import java.time.ZonedDateTime;
import java.util.List;
import java.util.Objects;

/** The M221 local form draft. Picker confirmations adjust fields, never the journal. */
final class ScheduleDraft {
    enum Problem { TITLE, WEEK, PAST, CLOCK }

    static final class Invalid extends IllegalArgumentException {
        final Problem problem;

        Invalid(Problem problem) {
            this.problem = problem;
        }
    }

    static final class Submit {
        final String label;
        final long time;
        final int weekdays;

        Submit(String label, long time, int weekdays) {
            this.label = label;
            this.time = time;
            this.weekdays = weekdays;
        }
    }

    final Roster.Template template;
    final String initialLabel;
    final int defaultWeek;
    private final ZoneOffset preferredOffset;
    private LocalDate date;
    private LocalTime time;
    private boolean weekly;

    ScheduleDraft(Roster.Template template, String initialLabel, ZonedDateTime suggested, int week) {
        if ((week & ~Recurrence.EVERY_DAY) != 0
                || (template == null ? week != 0 : !template.accepts(week))) {
            throw new IllegalArgumentException();
        }
        this.template = template;
        this.initialLabel = Objects.requireNonNull(initialLabel);
        weekly = week != 0;
        defaultWeek = template == null ? 0 : week == 0 ? template.week : week;
        preferredOffset = suggested.getOffset();
        date = suggested.toLocalDate();
        setTime(suggested.toLocalTime());
    }

    boolean editableTitle() {
        return template == null || template.flexible();
    }

    boolean flexible() {
        return template != null && template.flexible();
    }

    int titleLimit() {
        // be.xml a3i: ten UTF-16 units. Keep longer custom labels from previous local builds.
        return flexible() ? Math.min(1024, Math.max(10, initialLabel.length())) : 1024;
    }

    void repeat(boolean selected) {
        if (flexible()) weekly = selected;
    }

    boolean weekly() {
        return weekly;
    }

    LocalDate date() {
        return date;
    }

    LocalTime time() {
        return time;
    }

    void setDate(LocalDate selected) {
        date = Objects.requireNonNull(selected);
    }

    void setTime(LocalTime selected) {
        time = selected.withSecond(0).withNano(0);
    }

    Submit submit(String title, int mask, ZonedDateTime now) {
        String input = editableTitle() ? title : initialLabel;
        if (input == null || input.length() > titleLimit()) throw new Invalid(Problem.TITLE);
        // M221 stores the Custom editor's document, not a normalized journal title.
        String label = flexible() ? input : input.trim();
        if (!flexible() && label.isEmpty()) throw new Invalid(Problem.TITLE);
        if (!weekly) return once(label, now);
        if (mask == 0 || (mask & ~Recurrence.EVERY_DAY) != 0) throw new Invalid(Problem.WEEK);

        // Planner/Recurrence uses this anchor's local hour and minute, not its day.
        // Do not normalize a nonexistent hour on a DST change into a new weekly time.
        LocalDate today = now.toLocalDate();
        for (int i = 0; i < 7; i++) {
            LocalDateTime wall = today.plusDays(i).atTime(time);
            List<ZoneOffset> offsets = now.getZone().getRules().getValidOffsets(wall);
            if (!offsets.isEmpty()) return new Submit(label, millis(wall, offsets, preferredOffset), mask);
        }
        throw new Invalid(Problem.CLOCK);
    }

    private Submit once(String label, ZonedDateTime now) {
        LocalDateTime wall = date.atTime(time);
        List<ZoneOffset> offsets = now.getZone().getRules().getValidOffsets(wall);
        if (offsets.isEmpty()) throw new Invalid(Problem.CLOCK);
        long millis = millis(wall, offsets, preferredOffset);
        if (!Instant.ofEpochMilli(millis).isAfter(now.toInstant())) throw new Invalid(Problem.PAST);
        return new Submit(label, millis, 0);
    }

    private static long millis(LocalDateTime wall, List<ZoneOffset> choices, ZoneOffset preferred) {
        ZoneOffset offset = choices.contains(preferred) ? preferred : choices.get(choices.size() - 1);
        return wall.toInstant(offset).toEpochMilli();
    }
}
