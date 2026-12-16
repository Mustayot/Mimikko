package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.time.LocalTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;

import org.junit.Test;

public final class ClassicActionTimingTest {
    @Test public void sleepWindowChangesAtSixAndTwentyThreeLocal() {
        assertTrue(ClassicActionTiming.sleeping(LocalTime.MIDNIGHT));
        assertTrue(ClassicActionTiming.sleeping(LocalTime.of(5, 59, 59)));
        assertFalse(ClassicActionTiming.sleeping(LocalTime.of(6, 0)));
        assertFalse(ClassicActionTiming.sleeping(LocalTime.of(22, 59, 59)));
        assertTrue(ClassicActionTiming.sleeping(LocalTime.of(23, 0)));
    }

    @Test public void idleStaysSleepingUntilTwentySecondsAfterWakeRequest() {
        ClassicActionTiming timing = new ClassicActionTiming(Collections.emptyList());
        LocalTime late = LocalTime.of(23, 0);
        assertEquals("sleeping", timing.idleAction(late, 50_000));
        assertEquals("sleeping", timing.idleAction(late, 69_999));
        assertEquals("sleep_idle", timing.idleAction(late, 70_000));
        assertEquals("sleep_idle", timing.idleAction(LocalTime.MIDNIGHT, 80_000));
        timing.noteWakeRequest(100_000);
        assertEquals("sleeping", timing.idleAction(LocalTime.MIDNIGHT, 119_999));
        assertEquals("sleep_idle", timing.idleAction(LocalTime.MIDNIGHT, 120_000));
        assertEquals("idle", timing.idleAction(LocalTime.of(6, 0), 200_000));
        assertEquals("sleeping", timing.idleAction(late, 400_000));
    }

    @Test public void scheduleUsesFirstMatchAndExcludesTheEndpointMinute() {
        ClassicActionTiming.Band first = band("08:30", "13:15", "first");
        ClassicActionTiming.Band next = band("12:00", "16:45", "second");
        ArrayList<ClassicActionTiming.Band> bands = new ArrayList<>(Arrays.asList(first, next));
        ClassicActionTiming timing = new ClassicActionTiming(bands);
        bands.clear();
        assertEquals("", timing.timeCode(LocalTime.parse("08:30:59")));
        assertEquals("first", timing.timeCode(LocalTime.parse("08:31")));
        assertEquals("first", timing.timeCode(LocalTime.parse("12:30")));
        assertEquals("second", timing.timeCode(LocalTime.parse("13:15")));
        assertEquals("", timing.timeCode(LocalTime.parse("16:45")));
    }

    @Test public void doesNotInferAnOvernightRangeFromTwoEndpointHours() {
        ClassicActionTiming timing = new ClassicActionTiming(
                Collections.singletonList(band("23:20", "02:30", "endpoint")));
        assertEquals("endpoint", timing.timeCode(LocalTime.parse("23:21")));
        assertEquals("", timing.timeCode(LocalTime.MIDNIGHT));
        assertEquals("endpoint", timing.timeCode(LocalTime.parse("02:29")));
        assertEquals("", timing.timeCode(LocalTime.parse("02:30")));
    }

    private static ClassicActionTiming.Band band(String start, String end, String code) {
        return new ClassicActionTiming.Band(LocalTime.parse(start), LocalTime.parse(end), code);
    }
    @Test public void readableL3BandsUseSourceOrderAndDoNotInventAnOvernightWrap() {
        ClassicActionTiming timing = new ClassicActionTiming(ClassicActionTiming.l3NamedActionBands());
        assertEquals("", timing.timeCode(LocalTime.of(6, 0)));
        assertEquals("morning", timing.timeCode(LocalTime.of(6, 1)));
        assertEquals("", timing.timeCode(LocalTime.of(9, 0)));
        assertEquals("noon", timing.timeCode(LocalTime.of(12, 0)));
        assertEquals("night", timing.timeCode(LocalTime.of(19, 0)));
        assertEquals("", timing.timeCode(LocalTime.of(23, 0)));
        assertEquals("latenight", timing.timeCode(LocalTime.of(23, 1)));
        assertEquals("", timing.timeCode(LocalTime.of(0, 1)));
        assertTrue(ClassicActionTiming.sleeping(LocalTime.of(0, 1)));
        assertEquals("sleeping", timing.idleAction(LocalTime.of(23, 1), 10));
        assertEquals("sleeping", timing.idleAction(LocalTime.of(23, 1), 20_009));
        assertEquals("sleep_idle", timing.idleAction(LocalTime.of(23, 1), 20_010));
        assertEquals("idle", timing.idleAction(LocalTime.of(6, 0), 21_000));
    }

}
