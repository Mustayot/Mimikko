package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.time.Clock;
import java.time.Instant;
import java.time.ZoneId;

import org.junit.Test;
import org.mimikko.launcher.companion.Journal.Entry;
import org.mimikko.launcher.companion.Journal.Kind;

public final class JournalTest {
    private static final Clock LAST_SECOND = Clock.fixed(
            Instant.parse("2026-12-31T15:59:59Z"), ZoneId.of("Asia/Shanghai"));

    private static Journal open(Clock clock) {
        return new Journal(clock, 0, 0, 0, 0);
    }

    @Test public void midnightZoneChangeAndRollbackKeepCivilKeys() {
        Journal evening = open(LAST_SECOND);
        Clock midnight = Clock.fixed(LAST_SECOND.instant().plusSeconds(1), LAST_SECOND.getZone());
        Journal morning = open(midnight);
        Journal west = open(midnight.withZone(ZoneId.of("America/Los_Angeles")));
        assertEquals("2027-01-01", morning.today.toString());
        assertEquals(evening.stamp(0).target, morning.stamp(1).target);
        assertEquals(evening.stamp(0).target, west.stamp(0).target);
        assertFalse(west.eligible(morning.stamp(0)));
        west.stamped.add(evening.stamp(0).target);
        assertFalse(west.eligible(west.stamp(0)));
        assertTrue(morning.eligible(evening.stamp(0)));
        assertFalse(morning.eligible(evening.stamp(6)));
        assertTrue(morning.eligible(morning.stamp(6)));
    }

    @Test public void onlyEarnedMilestonesAreClaimableInOrder() {
        Journal before = new Journal(LAST_SECOND, 2, 7, 0, 0);
        assertFalse(before.eligible(before.visitGoal));
        assertTrue(before.eligible(before.playGoal));
        assertFalse(before.eligible(new Entry(Kind.PLAYS, 6)));
        Journal later = new Journal(LAST_SECOND, 3, 7, 0, 1);
        assertTrue(later.eligible(later.visitGoal));
        assertFalse(later.eligible(before.playGoal));
        assertTrue(later.eligible(later.playGoal));
        assertEquals(6, later.playGoal.target);
    }
}
