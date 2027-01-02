package org.mimikko.launcher.planner;

import java.time.DateTimeException;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.ZoneOffset;
import java.time.ZonedDateTime;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.TimeZone;

import static org.mimikko.launcher.planner.Recurrence.EVERY_DAY;
import static org.mimikko.launcher.planner.Recurrence.WORK_DAYS;

/** Visible v19 schedule types and weekday projection, not a system alarm clock. */
final class Roster {
    // ScheduleNewTaskActivity.aca(): first twelve ScheduleTypes, in declaration order.
    enum Template {
        GOOD_MORNING(8, 0, EVERY_DAY), GOOD_EVENING(22, 0, EVERY_DAY), BREAKFAST(8, 30, EVERY_DAY),
        LUNCH(12, 0, EVERY_DAY), DINNER(18, 30, EVERY_DAY), SCHOOL(7, 30, WORK_DAYS),
        JOB(8, 0, WORK_DAYS), WORK(16, 0, WORK_DAYS), HOMEWORK(18, 0, WORK_DAYS),
        DATE(11, 0, 0), CUSTOM(8, 0, EVERY_DAY), BIRTHDAY(9, 0, 0);

        final LocalTime time;
        final int week;

        Template(int hour, int minute, int week) {
            this.week = week;
            time = LocalTime.of(hour, minute);
        }

        boolean flexible() { return this == CUSTOM; }

        boolean accepts(int selected) {
            return flexible() || (week == 0) == (selected == 0);
        }

        ZonedDateTime suggestion(ZonedDateTime now) {
            ZonedDateTime today = now.with(time);
            // M221 seeds today's wall date; switching Custom to Once keeps that date.
            // Weekly delivery is still calculated separately by Recurrence.next.
            if (week == 0 || flexible()) return today;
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
            if (day == null || local(item, zone).toLocalDate().equals(day)
                    || (item.week & Recurrence.bit(day.getDayOfWeek().getValue() % 7)) != 0) {
                result.add(item);
            }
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
        if (item.state != Reminder.State.REQUESTED || item.deliveryTime() <= now) return "";
        long seconds = (item.deliveryTime() - now) / 1000;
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

    static ZonedDateTime birthdayRearmDate(Reminder item, ZonedDateTime now) {
        if (item.template != Template.BIRTHDAY || item.week != 0 || item.alertOpen
                || (item.state != Reminder.State.LOCAL && item.state != Reminder.State.CONSUMED)
                || item.due > now.toInstant().toEpochMilli()) return null;
        ZoneId zone = now.getZone();
        ZonedDateTime saved = local(item, zone);
        try {
            // L3 sets YEAR to this year before adding one. Either civil minute can
            // normalize in Calendar even if the final calendar day alone looks valid.
            LocalDateTime intermediate = birthdayMinute(saved, now.getYear());
            if (zone.getRules().getValidOffsets(intermediate).size() != 1) return null;
            LocalDateTime date = birthdayMinute(saved, now.getYear() + 1);
            List<ZoneOffset> offsets = zone.getRules().getValidOffsets(date);
            if (offsets.size() != 1) return null;
            ZonedDateTime proposed = ZonedDateTime.ofStrict(date, offsets.get(0), zone);
            // Compare against the literal donor under the same zone/locale. Never
            // use its rolled date as a proposal or accept a changed local minute.
            Calendar legacy = Calendar.getInstance(TimeZone.getTimeZone(zone), Locale.getDefault());
            Calendar today = (Calendar) legacy.clone();
            today.setTimeInMillis(now.toInstant().toEpochMilli());
            legacy.setTimeInMillis(item.due);
            legacy.set(Calendar.SECOND, 0);
            legacy.set(Calendar.MILLISECOND, 0);
            if (legacy.before(today)) {
                legacy.set(Calendar.YEAR, today.get(Calendar.YEAR));
                legacy.add(Calendar.YEAR, 1);
            }
            return legacy.getTimeInMillis() == proposed.toInstant().toEpochMilli() ? proposed : null;
        } catch (DateTimeException unsupported) {
            return null;
        }
    }

    private static LocalDateTime birthdayMinute(ZonedDateTime saved, int year) {
        return LocalDateTime.of(year, saved.getMonth(), saved.getDayOfMonth(), saved.getHour(), saved.getMinute());
    }

    static Reminder toggle(Reminder item, long now) {
        if (!Reminder.timed(item.kind) || (!item.pending() && item.week == 0 && item.due <= now)) {
            throw new IllegalArgumentException();
        }
        if (!item.pending() && item.week != 0) return advance(item, now, false);
        return new Reminder(item.id, item.version + 1, item.kind, item.text, item.due,
                item.pending() ? Reminder.State.LOCAL : Reminder.State.WAITING, item.template, item.week);
    }

    static Reminder skip(Reminder item, long now) {
        if (!item.pending() || item.week == 0) throw new IllegalArgumentException();
        return advance(item, now, true);
    }

    static Reminder afterDelivery(Reminder item, long now) {
        if (item.week == 0 || !item.claimable(item.version, now)) throw new IllegalArgumentException();
        // getNextTime accepts equality. A claimed minute must not be its own successor.
        return advance(item, Math.max(now, item.due + 1), false);
    }

    private static Reminder advance(Reminder item, long now, boolean skip) {
        long next = Recurrence.next(item.due, now, item.week, skip, TimeZone.getDefault());
        return new Reminder(item.id, item.version + 1, item.kind, item.text, next,
                Reminder.State.WAITING, item.template, item.week);
    }

    private Roster() {}
}
