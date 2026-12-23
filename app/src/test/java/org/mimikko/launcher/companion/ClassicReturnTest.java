package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.time.LocalTime;
import java.time.ZonedDateTime;
import java.util.Arrays;
import java.util.Collections;
import java.util.Random;

import org.junit.Test;

public final class ClassicReturnTest {
    private static final long HOUR = 3_600_000;
    private static final ZonedDateTime DAY = ZonedDateTime.parse("2026-06-10T12:00:00+08:00");
    private int draw;
    private int draws;
    private final ClassicReturn returns = new ClassicReturn(new Random() {
        @Override public int nextInt(int bound) {
            assertEquals(1000, bound);
            draws++;
            return draw;
        }
    });

    private String choose(ZonedDateTime now, ZonedDateTime last, long away, String date) {
        return returns.choose(now, last.toInstant().toEpochMilli(),
                now.toInstant().toEpochMilli() - away, () -> date, () -> "STUDENT", () -> 0, 20_000);
    }

    @Test public void oncePerActualResumeNotPerWindowAndShortPauseDoesNotLeak() {
        assertNull(returns.takeFrame());
        returns.resume(1000, false, () -> DAY);
        returns.resume(1250, false, () -> { throw new AssertionError("duplicate sampled a new time"); });
        ClassicReturn.Visit visit = returns.takeFrame();
        assertSame(DAY, visit.wallTime);
        assertEquals(1000L, visit.elapsed);
        assertNull(returns.takeFrame());
        assertTrue(returns.pause(2000));
        returns.resume(2149, false, () -> { throw new AssertionError("short pause sampled time"); });
        assertNull(returns.takeFrame());
        assertTrue(returns.pause(3000));
        returns.resume(3150, false, () -> DAY);
        assertSame(DAY, returns.takeFrame().wallTime);
        assertTrue(returns.pause(4000));
        returns.resume(5000, true, () -> { throw new AssertionError("muted resume sampled time"); });
        assertNull(returns.takeFrame());
        assertTrue(returns.pause(6000));
        returns.resume(7000, false, () -> DAY);
        assertFalse(returns.pause(7100)); // No qualified window in this interval.
        assertNull(returns.takeFrame());
    }

    @Test public void sleepingSuppressesBirthdayAndAbsenceButSixAmCanGreet() {
        for (int hour : new int[]{0, 5, 23}) {
            assertNull(choose(DAY.withHour(hour), DAY.minusDays(1), 8 * HOUR, "2000年06月10日"));
        }
        assertEquals("birthday", choose(DAY.withHour(6), DAY.withHour(5), 6 * HOUR, "2000年06月10日"));
        assertEquals("morning_resume", choose(DAY, DAY.minusDays(1), 6 * HOUR, "2000年06月11日"));
        assertEquals("morning_resume", choose(DAY, DAY.minusDays(1), 2 * HOUR, "unavailable"));
        assertEquals("morning_resume", choose(DAY, DAY.minusDays(1), 2 * HOUR, null));
        assertEquals("resume_short", choose(DAY, DAY.withHour(6), 2 * HOUR, "2000年06月10日"));
        assertEquals(0, draws);
    }

    @Test public void localDayIsTakenInCurrentZoneNotUtc() {
        ZonedDateTime morning = DAY.withHour(6);
        assertEquals("morning_resume", choose(morning, morning.minusHours(7), 6 * HOUR, ""));
        assertNull(choose(DAY, DAY.withHour(7), HOUR, ""));
    }

    @Test public void absenceUsesOriginalFloatRangesNotAnAssumedContinuousBand() {
        assertNull(choose(DAY, DAY, HOUR, ""));
        assertEquals("resume_short", choose(DAY, DAY, HOUR + 1000, ""));
        assertEquals("resume_short", choose(DAY, DAY, 3 * HOUR, ""));
        assertNull(choose(DAY, DAY, 3 * HOUR + 1000, ""));
        assertNull(choose(DAY, DAY, 5 * HOUR, ""));
        assertEquals("resume_long", choose(DAY, DAY, 5 * HOUR + 1000, ""));
        assertNull(choose(DAY, DAY, -HOUR, ""));
        assertEquals(0, draws);
    }

    @Test public void schedulePreservesSourceOrderStrictMinutesCareerFlagsAndFallback() {
        assertEquals(Arrays.asList("ban_update", "outdoor", "buy", "eat", "birthday_friend",
                "schedule", "random_ask", "random_cute"), ClassicReturn.pool(LocalTime.NOON, "SOHO", 59));
        assertEquals(Arrays.asList("schedule", "random_ask", "random_cute"),
                ClassicReturn.pool(LocalTime.of(11, 30, 59), "STUDENT", 59));
        assertEquals(Arrays.asList("ban_update", "random_homework", "random_cute"),
                ClassicReturn.pool(LocalTime.of(18, 1), "STUDENT", 9));
        assertEquals(Arrays.asList("ban_update", "random_work", "random_cute"),
                ClassicReturn.pool(LocalTime.of(18, 1), "OFFICE", 9));
        assertEquals(Collections.singletonList("random_cute"), ClassicReturn.pool(LocalTime.of(18, 0), "OFFICE", 9));
        assertEquals(Collections.emptyList(), ClassicReturn.pool(LocalTime.of(19, 0), "SOHO", 1));
        assertEquals(Collections.emptyList(), ClassicReturn.pool(LocalTime.NOON, "STUDENT", 4));
        assertEquals(Collections.singletonList("random_work"), ClassicReturn.pool(LocalTime.NOON, "OFFICE", 1));
    }

    private String notice(long time) {
        long now = DAY.toInstant().toEpochMilli();
        return returns.choose(DAY, now, now, () -> null, () -> "OFFICE", () -> 59, time);
    }

    @Test public void randomProbabilityIndexAndCooldownUseOneDrawPerEligibleReturn() {
        draw = 249;
        assertNull(notice(10_000));
        assertEquals("outdoor", notice(10_001)); // 249 % 8, not another draw.
        assertNull(notice(20_001));
        draw = 250;
        assertNull(notice(20_002));
        draw = 4;
        assertEquals("birthday_friend", notice(20_003));
        assertEquals(5, draws);
    }
}
