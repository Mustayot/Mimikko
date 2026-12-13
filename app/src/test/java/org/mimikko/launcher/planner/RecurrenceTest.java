package org.mimikko.launcher.planner;

import static org.junit.Assert.*;
import static org.mimikko.launcher.planner.Recurrence.*;

import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneId;
import java.util.Collections;
import java.util.TimeZone;

import org.junit.Test;

public class RecurrenceTest {
    private static final TimeZone CHINA = TimeZone.getTimeZone("Asia/Shanghai");
    private static final TimeZone NEW_YORK = TimeZone.getTimeZone("America/New_York");

    private long at(String iso) { return Instant.parse(iso).toEpochMilli(); }

    @Test public void sourceTemplateDefaultsAndCustomSingleAreDistinctFromLegacyOneShots() {
        int[] weeks = {EVERY_DAY, EVERY_DAY, EVERY_DAY, EVERY_DAY, EVERY_DAY,
                WORK_DAYS, WORK_DAYS, WORK_DAYS, WORK_DAYS, 0, EVERY_DAY, 0};
        assertEquals(0x1111111, EVERY_DAY);
        assertEquals(0x0111110, WORK_DAYS);
        for (Roster.Template type : Roster.Template.values()) {
            assertEquals(weeks[type.ordinal()], type.week);
            assertEquals(type == Roster.Template.CUSTOM, type.flexible());
        }
        assertEquals(0, reminder(null, 0).week);
        assertEquals(0, reminder(Roster.Template.CUSTOM, 0).week);
        assertThrows(IllegalArgumentException.class, () -> reminder(Roster.Template.SCHOOL, 0));
        assertThrows(IllegalArgumentException.class, () -> reminder(Roster.Template.DATE, EVERY_DAY));
        assertThrows(IllegalArgumentException.class, () -> reminder(null, EVERY_DAY));
    }

    private Reminder reminder(Roster.Template type, int week) {
        return new Reminder(8, 3, Reminder.Kind.EVENT, "task", at("2027-01-01T00:15:00Z"),
                Reminder.State.REQUESTED, type, week);
    }

    @Test public void allMasksAtAndJustAfterTheMinuteAcrossNewYear() {
        long sunday = at("2026-12-27T00:15:00Z");
        long day = 86400000;
        for (int selected = 1; selected <= 127; selected++) {
            int mask = 0;
            for (int i = 0; i < 7; i++) if ((selected & (1 << i)) != 0) mask |= 1 << ((6 - i) * 4);
            for (int i = 0; i < 7; i++) {
                long saved = sunday + i * day;
                for (int delay : new int[]{0, 1}) {
                    int d = i + delay;
                    while ((selected & (1 << (d % 7))) == 0) d++;
                    assertEquals(sunday + d * day, next(saved + 59999, saved + delay, mask, false, CHINA));
                    if (delay == 1) assertEquals(sunday + d * day, next(saved, saved - day, mask, true, CHINA));
                }
            }
        }
    }

    @Test public void rejectEmptyAndNonSourceBitsInsteadOfLooping() {
        for (int bad : new int[]{0, 2, 0x1111113, -1, 0x10000000}) {
            assertThrows(IllegalArgumentException.class, () -> next(0, 0, bad, true, CHINA));
        }
    }

    @Test public void calendarDayAdditionIsNotFixedDurationOrJavaTimeGapResolution() {
        // Host Calendar.add through the New York gap retains 01:30 instead of choosing 03:30.
        long march = at("2027-03-09T07:30:00Z");
        assertEquals(at("2027-03-14T06:30:00Z"), next(march, march, bit(0), true, NEW_YORK));
        long november = at("2027-11-06T05:30:00Z");
        assertEquals(at("2027-11-07T05:30:00Z"), next(november, november, bit(0), true, NEW_YORK));
        long second = at("2027-11-07T06:30:00Z");
        assertEquals(second, next(november, second, EVERY_DAY, false, NEW_YORK));
    }

    @Test public void claimAndSkipReplaceTheGenerationButOnlySkipStartsAtTheSavedDay() {
        Reminder item = reminder(Roster.Template.CUSTOM, EVERY_DAY);
        Reminder skipped = Roster.skip(item, item.due - 2 * 86400000L);
        assertTrue(skipped.due > item.due);
        assertEquals(item.version + 1, skipped.version);
        assertEquals(item.week, skipped.week);
        assertTrue(skipped.pending());
        assertThrows(IllegalArgumentException.class, () -> Roster.afterDelivery(item, item.due - 1));
        Reminder next = Roster.afterDelivery(item, item.due);
        assertTrue(next.due > item.due);
        assertEquals(item.id, next.id);
        assertEquals(item.version + 1, next.version);
        assertFalse(next.claimable(item.version, next.due));
        assertTrue(next.claimable(next.version, next.due));
        assertThrows(IllegalArgumentException.class, () -> Roster.afterDelivery(reminder(null, 0), item.due));
    }

    @Test public void calendarProjectsSelectedWeekdaysEvenWhenDisabledAndAvoidsDuplicates() {
        Reminder item = reminder(Roster.Template.JOB, WORK_DAYS);
        ZoneId zone = CHINA.toZoneId();
        LocalDate friday = LocalDate.of(2027, 1, 1);
        Reminder disabled = Roster.toggle(item, item.due - 1000);
        assertEquals(WORK_DAYS, disabled.week);
        assertFalse(disabled.pending());
        for (int i = 0; i < 14; i++) {
            assertEquals(i % 7 == 1 || i % 7 == 2 ? 0 : 1,
                    Roster.entries(Collections.singletonList(disabled), friday.plusDays(i), zone).size());
        }
        assertThrows(IllegalArgumentException.class, () -> Roster.skip(disabled, item.due));
        assertThrows(IllegalArgumentException.class, () -> Roster.skip(reminder(null, 0), item.due));
    }
}
