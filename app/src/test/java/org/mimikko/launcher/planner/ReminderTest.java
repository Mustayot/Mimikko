package org.mimikko.launcher.planner;

import static org.junit.Assert.*;
import static org.mimikko.launcher.planner.Reminder.Kind.*;
import static org.mimikko.launcher.planner.Reminder.State.*;

import org.junit.Test;

public class ReminderTest {
    @Test public void generationAndDueTimeMustBothMatch() {
        for (Reminder.Kind kind : new Reminder.Kind[]{EVENT, ALARM}) {
            Reminder item = new Reminder(1, 4, kind, "fixture", 99, REQUESTED);
            assertFalse(item.claimable(3, 100));
            assertFalse(item.claimable(4, 98));
            assertTrue(item.claimable(4, 99));
            assertTrue(item.claimable(4, 110));
        }
    }

    @Test public void noReplayAfterClaimOrCompletionAndDenialIsRecoverable() {
        for (Reminder.State state : new Reminder.State[]{CONSUMED, DONE, BLOCKED}) {
            Reminder item = new Reminder(1, 4, ALARM, "fixture", 99, state);
            assertFalse(item.claimable(4, 100));
            assertEquals(state == BLOCKED, item.pending());
        }
        for (Reminder.Kind kind : new Reminder.Kind[]{NOTE, TODO}) {
            assertFalse(new Reminder(1, 4, kind, "local", 0, LOCAL).pending());
        }
    }
}
