package org.mimikko.launcher.planner;

import static org.junit.Assert.*;
import static org.mimikko.launcher.planner.Reminder.State.*;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.ZonedDateTime;
import java.util.Arrays;
import java.util.List;

import org.junit.Test;

public class RosterTest {
    private final ZoneId zone = ZoneId.of("Asia/Shanghai");
    private final LocalDate today = LocalDate.of(2026, 12, 31);

    private Reminder entry(long id, int day, int hour, int minute, Reminder.State state) {
        return new Reminder(id, 1, Reminder.Kind.EVENT, "fixture",
                today.plusDays(day).atTime(hour, minute).atZone(zone).toInstant().toEpochMilli(), state);
    }

    @Test public void enabledBeforeInactiveThenByLocalClockNotDateWithStableTies() {
        Reminder later = entry(1, 0, 22, 45, REQUESTED);
        Reminder earlier = entry(2, 2, 6, 12, REQUESTED);
        Reminder equal = entry(3, 1, 6, 12, REQUESTED);
        Reminder blocked = entry(4, 0, 8, 0, BLOCKED);
        Reminder done = entry(5, 0, 0, 0, DONE);
        Reminder note = new Reminder(6, 1, Reminder.Kind.NOTE, "private", 0, LOCAL);
        Reminder todo = new Reminder(7, 1, Reminder.Kind.TODO, "private", 0, LOCAL);
        List<Reminder> source = Arrays.asList(done, later, note, earlier, equal, blocked, todo);
        assertEquals(Arrays.asList(earlier, equal, blocked, later, done),
                Roster.entries(source, null, zone));
        assertEquals(Arrays.asList(blocked, later, done), Roster.entries(source, today, zone));
        assertEquals(done, source.get(0));
    }

    @Test public void sundayFirstFourWeeksCrossYearAndFilterByTheDisplayZone() {
        LocalDate first = Roster.firstDay(today);
        assertEquals(LocalDate.of(2026, 12, 27), first);
        assertEquals(first, Roster.firstDay(first));
        assertEquals(LocalDate.of(2027, 1, 23), first.plusDays(Roster.DAYS - 1));
        Reminder midnight = entry(1, 1, 0, 15, REQUESTED);
        List<Reminder> source = Arrays.asList(midnight);
        assertTrue(Roster.entries(source, today, zone).isEmpty());
        assertEquals(source, Roster.entries(source, today, ZoneId.of("UTC")));
        assertEquals(source, Roster.entries(source, today.plusDays(1), zone));
    }

    @Test public void distanceTruncatesAndDoesNotImplyDeliveryIfBlocked() {
        String[] units = {"d", "h", "m", "s"};
        Reminder entry = entry(1, 0, 0, 0, REQUESTED);
        assertEquals("1d2h3m", Roster.distance(entry, entry.due - 93784000, units));
        assertEquals("1h4s", Roster.distance(entry, entry.due - 3604000, units));
        assertEquals("59s", Roster.distance(entry, entry.due - 59999, units));
        assertEquals("", Roster.distance(entry, entry.due - 999, units));
        assertEquals("", Roster.distance(entry, entry.due, units));
        assertEquals("", Roster.distance(entry(2, 0, 0, 0, BLOCKED), 1, units));
    }

    @Test public void disablingAndReenablingPreservesTheEditAndInvalidatesEarlierGenerations() {
        for (Reminder.State state : Arrays.asList(WAITING, REQUESTED, BLOCKED)) {
            Reminder old = entry(12, 0, 16, 35, state);
            Reminder off = Roster.toggle(old, old.due - 500);
            assertEquals(LOCAL, off.state);
            assertFalse(off.pending());
            assertFalse(off.claimable(old.version, old.due));
            assertFalse(off.claimable(off.version, off.due));
            Reminder on = Roster.toggle(off, old.due - 1);
            assertEquals(old.id, on.id);
            assertEquals(old.kind, on.kind);
            assertEquals(old.text, on.text);
            assertEquals(old.due, on.due);
            assertEquals(old.version + 2, on.version);
            assertEquals(WAITING, on.state);
            assertFalse(on.claimable(old.version, old.due));
            assertTrue(on.claimable(on.version, on.due));
        }
    }

    @Test public void expiredAndUntimedRowsCannotBeSilentlyArmed() {
        Reminder consumed = entry(1, 0, 8, 0, CONSUMED);
        assertThrows(IllegalArgumentException.class, () -> Roster.toggle(consumed, consumed.due));
        Reminder note = new Reminder(1, 1, Reminder.Kind.NOTE, "note", 0, LOCAL);
        assertThrows(IllegalArgumentException.class, () -> Roster.toggle(note, 1));
    }

    @Test public void pickerHasTwelveSlotsAndSeparatesOneTimeDatesFromWeeklySuggestions() {
        int[] times = {800, 2200, 830, 1200, 1830, 730, 800, 1600, 1800, 1100, 800, 900};
        assertEquals(times.length, Roster.Template.values().length);
        ZonedDateTime now = today.atTime(8, 0).atZone(zone);
        for (Roster.Template type : Roster.Template.values()) {
            int hhmm = times[type.ordinal()];
            assertEquals(LocalTime.of(hhmm / 100, hhmm % 100), type.time);
            // M221 seeds today's date for the visible DATE, CUSTOM and BIRTHDAY
            // forms. In particular, changing Custom to Once must not preselect tomorrow.
            boolean keepsToday = type == Roster.Template.DATE || type == Roster.Template.CUSTOM
                    || type == Roster.Template.BIRTHDAY;
            assertEquals(type.name(), !keepsToday && hhmm <= 800 ? today.plusDays(1) : today,
                    type.suggestion(now).toLocalDate());
        }
    }

    @Test public void newOneTimeCapableTemplatesKeepTodayBeforeAtAndAfterTheirHours() {
        for (Roster.Template type : Arrays.asList(Roster.Template.DATE, Roster.Template.CUSTOM,
                Roster.Template.BIRTHDAY)) {
            ZonedDateTime templateMinute = today.atTime(type.time).atZone(zone);
            for (long offset : new long[]{-1, 0, 1, 60}) {
                ZonedDateTime clock = templateMinute.plusMinutes(offset);
                assertEquals(type.name(), templateMinute, type.suggestion(clock));
                ScheduleDraft form = new ScheduleDraft(type, "Preset", type.suggestion(clock), type.week);
                form.repeat(false);
                assertFalse(form.weekly());
                if (offset < 0) {
                    assertEquals(templateMinute.toInstant().toEpochMilli(), form.submit("Preset", 0, clock).time);
                } else {
                    assertEquals(ScheduleDraft.Problem.PAST, assertThrows(ScheduleDraft.Invalid.class,
                            () -> form.submit("Preset", 0, clock)).problem);
                }
                form.setDate(today.plusDays(1));
                assertEquals(templateMinute.plusDays(1).toInstant().toEpochMilli(),
                        form.submit("Preset", 0, clock).time);
                if (type == Roster.Template.CUSTOM) {
                    form.repeat(true);
                    assertEquals(Recurrence.WORK_DAYS,
                            form.submit("", Recurrence.WORK_DAYS, clock).weekdays);
                    form.repeat(false);
                    assertEquals(templateMinute.plusDays(1).toInstant().toEpochMilli(),
                            form.submit("", 0, clock).time);
                }
            }
        }
    }
}
