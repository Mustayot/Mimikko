package org.mimikko.launcher.planner;

import static org.junit.Assert.*;
import static org.mimikko.launcher.planner.Reminder.State.*;

import java.time.Instant;
import java.util.TimeZone;

import org.junit.Test;

public class AlarmActionTest {
    private final long now = Instant.parse("2027-03-14T06:55:30.125Z").toEpochMilli();

    private Reminder alert(int week) {
        return AlarmAction.claim(new Reminder(4, 5, Reminder.Kind.EVENT, "task", now,
                REQUESTED, week == 0 ? null : Roster.Template.CUSTOM, week), now);
    }

    @Test public void delayStartsAtTheActionNotTheAlarmAndCrossesTheDstGap() {
        TimeZone zone = TimeZone.getTimeZone("America/New_York");
        assertEquals(Instant.parse("2027-03-14T07:05:30.125Z").toEpochMilli(),
                AlarmAction.tenMinutesAfter(now, zone));
        Reminder fired = alert(0);
        Reminder later = AlarmAction.SNOOZE.replacement(fired, now + 123);
        assertEquals(fired.version + 1, later.version);
        assertEquals(fired.due, later.due);
        assertEquals(now + 123 + 600000, later.deliveryTime());
        assertFalse(later.claimable(fired.version, Long.MAX_VALUE));
        assertFalse(later.claimable(later.version, later.deliveryTime() - 1));
        assertTrue(later.claimable(later.version, later.deliveryTime()));
        assertFalse(later.alertOpen);
        assertThrows(IllegalArgumentException.class, () -> AlarmAction.SNOOZE.replacement(later, now));
    }

    @Test public void cancelingADelayConsumesTheSingleButRestoresTheStoredWeeklyClock() {
        for (int week : new int[]{0, Recurrence.EVERY_DAY}) {
            Reminder fired = alert(week);
            Reminder later = AlarmAction.SNOOZE.replacement(fired, now);
            Reminder restored = AlarmAction.CANCEL_DELAY.replacement(later, now + 1);
            assertEquals(fired.due, restored.due);
            assertEquals(week == 0 ? CONSUMED : WAITING, restored.state);
            assertFalse(restored.alertOpen);
            assertEquals(0, restored.snoozeUntil);
            assertFalse(restored.claimable(later.version, Long.MAX_VALUE));
            assertThrows(IllegalArgumentException.class, () -> AlarmAction.CANCEL_DELAY.replacement(restored, now));
            assertThrows(IllegalArgumentException.class, () -> AlarmAction.SNOOZE.replacement(restored, now));
        }
    }

    @Test public void snoozedDeliveryDoesNotAdvanceTheNextWeeklyOccurrenceTwice() {
        Reminder fired = alert(Recurrence.EVERY_DAY);
        Reminder later = AlarmAction.SNOOZE.replacement(fired, now);
        assertThrows(IllegalArgumentException.class, () -> AlarmAction.claim(later, now));
        Reminder again = AlarmAction.claim(later, later.snoozeUntil);
        assertTrue(again.alertOpen);
        assertEquals(0, again.snoozeUntil);
        assertEquals(fired.due, again.due);
        assertEquals(fired.week, again.week);
        assertFalse(again.claimable(later.version, Long.MAX_VALUE));
        assertTrue(again.pending());
    }

    @Test public void onlyAnIssuedAlertAcceptsClearAndOnlyADelayAcceptsCancellation() {
        Reminder fired = alert(Recurrence.EVERY_DAY);
        assertTrue(AlarmAction.CLEAR.allowed(fired));
        assertFalse(AlarmAction.CANCEL_DELAY.allowed(fired));
        Reminder delayed = AlarmAction.SNOOZE.replacement(fired, now);
        assertFalse(AlarmAction.CLEAR.allowed(delayed));
        assertTrue(AlarmAction.CANCEL_DELAY.allowed(delayed));
        Reminder restored = AlarmAction.CANCEL_DELAY.replacement(delayed, now);
        for (AlarmAction action : AlarmAction.values()) assertFalse(action.allowed(restored));
        assertThrows(IllegalArgumentException.class, () -> new Reminder(1, 4, Reminder.Kind.NOTE,
                "note", 0, LOCAL, null, 0, now, false));
        assertThrows(IllegalArgumentException.class, () -> new Reminder(1, 5, Reminder.Kind.ALARM,
                "alarm", now, CONSUMED, null, 0, now, true));
    }

    @Test public void oneShotCanBeSnoozedAgainOnlyAfterANewClaim() {
        Reminder first = alert(0);
        assertEquals(CONSUMED, first.state);
        Reminder later = AlarmAction.SNOOZE.replacement(first, now);
        Reminder again = AlarmAction.claim(later, later.deliveryTime());
        assertTrue(again.alertOpen);
        assertFalse(again.pending());
        Reminder second = AlarmAction.SNOOZE.replacement(again, later.deliveryTime());
        assertEquals(now + 1200000, second.deliveryTime());
        assertFalse(second.claimable(later.version, Long.MAX_VALUE));
    }
}
