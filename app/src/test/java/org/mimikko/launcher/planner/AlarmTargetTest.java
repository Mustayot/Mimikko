package org.mimikko.launcher.planner;

import org.junit.Test;

import java.util.Arrays;
import java.util.Collections;

import static org.junit.Assert.*;

public final class AlarmTargetTest {
    @Test public void identityCarriesNoJournalPayloadAndKeepsGenerationsSeparate() {
        AlarmTarget first = new AlarmTarget(45, 1);
        AlarmTarget next = new AlarmTarget(45, 2);
        assertEquals("mimikko-reminder://local/alert/45/1", first.uri());
        assertNotEquals(first.uri(), next.uri());
        AlarmTarget parsed = AlarmTarget.parse(next.uri());
        assertEquals(45, parsed.id);
        assertEquals(2, parsed.version);
    }

    @Test public void onlyCanonicalPositiveIdentityIsAValidDetailRoute() {
        String prefix = "mimikko-reminder://local/alert/";
        for (String wrong : Arrays.asList(null, "", prefix, prefix + "0/1", prefix + "1/-1",
                prefix + "01/2", prefix + "2/+1", prefix + "1/2/",
                prefix + "1/2?item=something", prefix + "9223372036854775808/1",
                "mimikko-reminder://local/1/2", "mimikko-reminder://local/1/2/CLEAR")) {
            assertNull(wrong, AlarmTarget.parse(wrong));
        }
    }

    @Test public void neverSwitchToNewOccurrenceClosedNoticeOrDifferentTask() {
        Reminder matched = claimed(12, 3);
        Reminder next = claimed(12, 4);
        Reminder different = claimed(13, 3);
        Reminder closed = new Reminder(12, 3, Reminder.Kind.ALARM, "closed", 1234, Reminder.State.CONSUMED);
        AlarmTarget due = new AlarmTarget(12, 3);
        assertSame(matched, due.find(Arrays.asList(next, different, matched)));
        assertNull(due.find(Arrays.asList(next, closed, different)));
        assertNull(due.find(Collections.emptyList()));
    }

    private static Reminder claimed(long id, long version) {
        return new Reminder(id, version, Reminder.Kind.ALARM, "synthetic text", 1234,
                Reminder.State.CONSUMED, null, 0, 0, true);
    }
}
