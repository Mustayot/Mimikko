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

    @Test public void openingAndClosingTravelTheSameDirectionAsTheSwipe() {
        assertEquals(70, HomeMenuTiming.offset(true, true, 1));
        assertEquals(-70, HomeMenuTiming.offset(false, true, 1));
        assertEquals(-70, HomeMenuTiming.offset(true, false, 1));
        assertEquals(70, HomeMenuTiming.offset(false, false, 1));
        assertEquals(149, HomeMenuTiming.offset(true, true, 2.125f));
    }

    @Test public void upwardTraversalCountsBothFirstAndLastSpanOfAFullRow() {
        assertArrayEquals(new int[]{0, 80, 120, 160, 80, 160, 200, 240},
                delays(400, true, new int[]{0, 1, 2, 3, 0, 1, 2, 3}, new int[]{1, 1, 1, 1, 1, 1, 1, 1}));
        assertArrayEquals(new int[]{0, 60, 90, 120},
                delays(300, true, new int[]{0, 1, 2, 3}, new int[]{1, 1, 1, 1}));
    }

    @Test public void downwardTraversalCountsFirstSpansWithMirroredColumns() {
        assertArrayEquals(new int[]{0, 40, 80, 120, 40, 80, 120, 160},
                delays(400, false, new int[]{3, 2, 1, 0, 3, 2, 1, 0},
                        new int[]{1, 1, 1, 1, 1, 1, 1, 1}));
        assertArrayEquals(new int[]{0, 30, 60, 90},
                delays(300, false, new int[]{3, 2, 1, 0}, new int[]{1, 1, 1, 1}));
    }

    @Test public void mixedSpansAndClippedRowsKeepSourceColumnAndBoundaryRules() {
        assertArrayEquals(new int[]{0, 120, 80, 240},
                delays(400, true, new int[]{0, 2, 0, 3}, new int[]{2, 2, 3, 1}));
        assertArrayEquals(new int[]{0, 80, 40, 80},
                delays(400, false, new int[]{2, 0, 3, 0}, new int[]{2, 2, 1, 3}));
        assertArrayEquals(new int[]{40, 80, 120, 40},
                delays(400, true, new int[]{1, 2, 3, 0}, new int[]{1, 1, 1, 1}));
    }

    private int[] delays(int duration, boolean up, int[] spans, int[] widths) {
        HomeMenuTiming.Stagger traversal = new HomeMenuTiming.Stagger(duration, 4, up);
        int[] times = new int[spans.length];
        for (int i = 0; i < spans.length; i++) times[i] = traversal.next(spans[i], widths[i]);
        return times;
    }
}
