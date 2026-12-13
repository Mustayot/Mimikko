package com.android.launcher3;

import static com.android.launcher3.HomeMenuGesture.Decision.*;
import static org.junit.Assert.assertEquals;

import org.junit.Test;

public final class HomeMenuGestureTest {
    private final HomeMenuGesture gesture = new HomeMenuGesture(2, 16);

    @Test public void bothDirectionsWaitBeyondDrawerSlopAndCommitOnce() {
        for (int sign : new int[]{-1, 1}) {
            gesture.start(100, 200);
            assertEquals(DEFER_DRAWER, gesture.move(100, 200 + 16 * sign, 0));
            assertEquals(DEFER_DRAWER, gesture.move(100, 200 + 50 * sign, 900 * sign));
            assertEquals(CAPTURE, gesture.move(125, 200 + 51 * sign, 801 * sign));
            assertEquals(sign < 0 ? UP : DOWN, gesture.release(125, 200 + 51 * sign, 801 * sign));
            assertEquals(PASS, gesture.release(125, 200 + 51 * sign, 801 * sign));
        }
    }

    @Test public void slowDiagonalOrPagingStreamCannotBeStolenLater() {
        for (int[] sample : new int[][]{{0, -100, -800}, {30, 60, 1200}, {20, -1, -900}}) {
            gesture.start(0, 0);
            assertEquals(PASS, gesture.move(sample[0], sample[1], sample[2]));
            assertEquals(PASS, gesture.move(0, -120, -1000));
            assertEquals(PASS, gesture.release(0, -130, -1000));
        }
    }

    @Test public void noTapUnclaimedReleaseOrCancelledGestureOpensMenu() {
        assertEquals(PASS, gesture.move(0, -120, -1000));
        gesture.start(0, 0);
        assertEquals(PASS, gesture.release(0, 0, 0));
        gesture.start(0, 0);
        assertEquals(PASS, gesture.release(0, -120, -1000));
        gesture.start(0, 0);
        assertEquals(CAPTURE, gesture.move(0, 60, 1000));
        gesture.cancel();
        assertEquals(PASS, gesture.release(0, 70, 1000));
    }

    @Test public void releaseChecksDistanceSpeedAndAngleAgain() {
        for (int[] end : new int[][]{{0, 50, 1200}, {0, 100, -800}, {50, 100, 801}}) {
            gesture.start(0, 0);
            assertEquals(CAPTURE, gesture.move(0, 60, 1000));
            assertEquals(PASS, gesture.release(end[0], end[1], end[2]));
        }
    }

    @Test public void platformSlopCanBeLargerThanDensityThreshold() {
        HomeMenuGesture wide = new HomeMenuGesture(1.25f, 40);
        wide.start(0, 0);
        assertEquals(DEFER_DRAWER, wide.move(0, 40, 501));
        assertEquals(CAPTURE, wide.move(0, 41, 501));
        assertEquals(DOWN, wide.release(0, 42, -501));
    }
}
