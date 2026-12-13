package org.mimikko.launcher.planner;

import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

/** Visible one-shot subset of the v19 schedule screens. No implicit recurrence or system alarm. */
final class Roster {
    // ScheduleNewTaskActivity.aca(): first twelve ScheduleTypes, in declaration order.
    enum Template {
        GOOD_MORNING(8, 0), GOOD_EVENING(22, 0), BREAKFAST(8, 30),
        LUNCH(12, 0), DINNER(18, 30), SCHOOL(7, 30),
        JOB(8, 0), WORK(16, 0), HOMEWORK(18, 0),
        DATE(11, 0), CUSTOM(8, 0), BIRTHDAY(9, 0);

        final LocalTime time;

        Template(int hour, int minute) {
            time = LocalTime.of(hour, minute);
        }

        ZonedDateTime suggestion(ZonedDateTime now) {
            ZonedDateTime today = now.with(time);
            return today.isAfter(now) ? today : today.plusDays(1);
        }
    }

    static final int DAYS = 28;

    static LocalDate firstDay(LocalDate today) {
        // Calendar.DAY_OF_WEEK uses Sunday = 1; java.time uses Sunday = 7.
        return today.minusDays(today.getDayOfWeek().getValue() % 7);
    }

    static List<Reminder> entries(List<Reminder> items, LocalDate day, ZoneId zone) {
        List<Reminder> result = new ArrayList<>();
        for (Reminder item : items) {
            if (!Reminder.timed(item.kind)) continue;
            if (day == null || local(item, zone).toLocalDate().equals(day)) result.add(item);
        }
        // bkr.axh() orders enabled rows first, then local hour/minute, NOT absolute instants.
        // Its equal-minute branch returns -1 both ways. Preserve input order on ties instead.
        result.sort(Comparator.comparingInt((Reminder r) -> r.pending() ? 0 : 1)
                .thenComparingInt(r -> {
                    ZonedDateTime time = local(r, zone);
                    return time.getHour() * 100 + time.getMinute();
                }));
        return result;
    }

    static ZonedDateTime local(Reminder item, ZoneId zone) {
        return Instant.ofEpochMilli(item.due).atZone(zone);
    }

    /** bgs.a(Long,Long): show seconds only when there is no minute component. */
    static String distance(Reminder item, long now, String[] units) {
        if (item.state != Reminder.State.REQUESTED || item.due <= now) return "";
        long seconds = (item.due - now) / 1000;
        if (seconds == 0) return "";
        long days = seconds / 86400;
        long hours = seconds / 3600 % 24;
        long minutes = seconds / 60 % 60;
        StringBuilder time = new StringBuilder();
        if (days > 0) time.append(days).append(units[0]);
        if (hours > 0) time.append(hours).append(units[1]);
        if (minutes > 0) time.append(minutes).append(units[2]);
        else if (seconds % 60 > 0) time.append(seconds % 60).append(units[3]);
        return time.toString();
    }

    static Reminder toggle(Reminder item, long now) {
        if (!Reminder.timed(item.kind) || (!item.pending() && item.due <= now)) {
            throw new IllegalArgumentException();
        }
        // LOCAL keeps a disabled one-shot in the existing journal without marking it completed.
        // A new generation invalidates the old PendingIntent even if platform cancellation fails.
        return new Reminder(item.id, item.version + 1, item.kind, item.text, item.due,
                item.pending() ? Reminder.State.LOCAL : Reminder.State.WAITING);
    }

    private Roster() {}
}
