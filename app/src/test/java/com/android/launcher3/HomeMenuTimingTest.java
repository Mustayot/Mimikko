package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.*;

public class HomeMenuTimingTest {
    @Test public void newSpeedChoicesUseRecoveredScaledDurations() {
        assertArrayEquals(new int[]{400, 300}, durations(0));
        assertArrayEquals(new int[]{300, 225}, durations(1));
        assertArrayEquals(new int[]{240, 180}, durations(2));
        assertArrayEquals(durations(0), durations(-1));
        assertArrayEquals(durations(0), durations(3));
    }

    private int[] durations(int speed) {
        return new int[]{HomeMenuTiming.duration(true, speed), HomeMenuTiming.duration(false, speed)};
    }

    @Test public void directionSelectsTheSignedDistanceForEnterAndExit() {
        assertEquals(70, HomeMenuTiming.offset(true, 1));
        assertEquals(-70, HomeMenuTiming.offset(false, 1));
        assertEquals(149, HomeMenuTiming.offset(true, 2.125f));
    }

    @Test public void openingAndClosingReverseTraversalForTheSameDirection() {
        assertEquals(160, HomeMenuTiming.delay(400, 0, 0, 8, 4, true, false));
        assertEquals(0, HomeMenuTiming.delay(400, 7, 0, 8, 4, true, false));
        assertEquals(0, HomeMenuTiming.delay(400, 0, 0, 8, 4, true, true));
        assertEquals(160, HomeMenuTiming.delay(400, 7, 0, 8, 4, true, true));
        assertEquals(0, HomeMenuTiming.delay(300, 0, 0, 8, 4, false, false));
        assertEquals(120, HomeMenuTiming.delay(300, 7, 0, 8, 4, false, false));
        assertEquals(120, HomeMenuTiming.delay(300, 0, 0, 8, 4, false, true));
        assertEquals(0, HomeMenuTiming.delay(300, 7, 0, 8, 4, false, true));
    }

    @Test public void clippedRowsKeepTheirRealColumnAndVisibleRowOrder() {
        assertEquals(60, HomeMenuTiming.delay(300, 0, 5, 2, 4, false, true));
        assertEquals(60, HomeMenuTiming.delay(300, 1, 5, 2, 4, false, false));
        assertEquals(30, HomeMenuTiming.delay(300, 3, 5, 4, 4, false, false));
        assertEquals(80, HomeMenuTiming.delay(400, 5, 0, 8, 4, true, false));
    }
}
