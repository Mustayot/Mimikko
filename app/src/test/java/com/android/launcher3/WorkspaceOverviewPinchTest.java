package com.android.launcher3;

import static com.android.launcher3.WorkspaceOverviewPinch.Mode.HOME;
import static com.android.launcher3.WorkspaceOverviewPinch.Mode.OVERVIEW;
import static com.android.launcher3.WorkspaceOverviewPinch.Mode.UNAVAILABLE;
import static org.junit.Assert.*;

import org.junit.Test;

public class WorkspaceOverviewPinchTest {
    private final Object page = new Object();
    private final WorkspaceOverviewPinch pinch = new WorkspaceOverviewPinch();

    private void pair(WorkspaceOverviewPinch.Mode mode, float initial) {
        pinch.begin(mode, page, 3);
        pinch.pair(mode, page, 3, 11, initial);
    }

    @Test public void overviewUsesStrictRatioAndOnlyRequestsOnce() {
        pair(HOME, 100);
        assertTrue(pinch.move(HOME, page, 3, 11, 70, 8, true, false));
        assertTrue(pinch.takeNewCapture());
        assertEquals(UNAVAILABLE, pinch.takeRequest());
        assertTrue(pinch.move(HOME, page, 11, 3, 69, 8, true, false));
        assertFalse(pinch.takeNewCapture());
        assertEquals(OVERVIEW, pinch.takeRequest());
        assertTrue(pinch.move(HOME, page, 3, 11, 30, 8, true, false));
        assertEquals(UNAVAILABLE, pinch.takeRequest());
    }

    @Test public void spreadUsesStrictRatioAndOnlyFromOverview() {
        pair(OVERVIEW, 100);
        assertTrue(pinch.move(OVERVIEW, page, 3, 11, 250, 8, true, false));
        assertEquals(UNAVAILABLE, pinch.takeRequest());
        assertTrue(pinch.move(OVERVIEW, page, 3, 11, 251, 8, true, false));
        assertEquals(HOME, pinch.takeRequest());

        pair(HOME, 100);
        assertTrue(pinch.move(HOME, page, 3, 11, 300, 8, true, false));
        assertEquals(UNAVAILABLE, pinch.takeRequest());
        pair(OVERVIEW, 100);
        assertTrue(pinch.move(OVERVIEW, page, 3, 11, 30, 8, true, false));
        assertEquals(UNAVAILABLE, pinch.takeRequest());
    }

    @Test public void descendantsNeedStrictSlopButDirectTouchUsesItsOwnRatio() {
        pair(HOME, 20);
        assertFalse(pinch.move(HOME, page, 3, 11, 12, 8, true, false));
        assertEquals(UNAVAILABLE, pinch.takeRequest());
        assertTrue(pinch.move(HOME, page, 3, 11, 11, 8, true, false));
        assertEquals(OVERVIEW, pinch.takeRequest());

        pair(OVERVIEW, 4);
        assertTrue(pinch.move(OVERVIEW, page, 3, 11, 11, 8, false, true));
        assertEquals(HOME, pinch.takeRequest());
    }

    @Test public void reservedChildIsNeverInterceptedButWorkspaceOwnedTouchMayAct() {
        pair(HOME, 100);
        assertFalse(pinch.move(HOME, page, 3, 11, 40, 8, false, false));
        assertFalse(pinch.takeNewCapture());
        assertEquals(UNAVAILABLE, pinch.takeRequest());
        assertTrue(pinch.move(HOME, page, 3, 11, 40, 8, false, true));
        assertEquals(OVERVIEW, pinch.takeRequest());
    }

    @Test public void childOwnershipAndPointerLiftRequireNewPhysicalDown() {
        pair(HOME, 100);
        pinch.stop();
        pinch.pair(HOME, page, 3, 11, 100);
        assertFalse(pinch.move(HOME, page, 3, 11, 40, 8, true, false));
        assertTrue(pinch.hadPair());

        pair(HOME, 100);
        assertTrue(pinch.move(HOME, page, 3, 11, 80, 8, true, false));
        pinch.stop();
        pinch.pair(HOME, page, 3, 11, 100);
        assertTrue(pinch.move(HOME, page, 3, 11, 40, 8, true, false));
        assertEquals(UNAVAILABLE, pinch.takeRequest());
        pinch.reset();
        assertFalse(pinch.isCaptured());
        assertFalse(pinch.hadPair());
        assertFalse(pinch.move(OVERVIEW, page, 3, 11, 300, 8, true, false));
    }

    @Test public void modePageOrPointerReplacementCannotReplayAnIntention() {
        pair(HOME, 100);
        assertFalse(pinch.move(HOME, new Object(), 3, 11, 40, 8, true, false));
        assertFalse(pinch.move(HOME, page, 3, 11, 40, 8, true, false));

        pair(HOME, 100);
        assertFalse(pinch.move(OVERVIEW, page, 3, 11, 300, 8, true, false));
        assertFalse(pinch.move(HOME, page, 3, 11, 40, 8, true, false));

        pair(HOME, 100);
        assertFalse(pinch.move(HOME, page, 3, 12, 40, 8, true, false));
        assertFalse(pinch.move(HOME, page, 3, 11, 40, 8, true, false));
    }

    @Test public void nonFiniteZeroAndUnarmedPairsCannotRequestTransitions() {
        for (float malformed : new float[] {0, Float.NaN, Float.POSITIVE_INFINITY}) {
            pair(HOME, malformed);
            assertFalse(pinch.move(HOME, page, 3, 11, 40, 8, true, false));
            assertEquals(UNAVAILABLE, pinch.takeRequest());
        }
        pinch.begin(UNAVAILABLE, page, 3);
        pinch.pair(HOME, page, 3, 11, 100);
        assertFalse(pinch.move(HOME, page, 3, 11, 40, 8, true, false));

        pair(HOME, 100);
        assertFalse(pinch.move(HOME, page, 3, 11, Float.NaN, 8, true, false));
        assertEquals(UNAVAILABLE, pinch.takeRequest());
    }

    @Test public void cancelRevokesQueuedRequestButDoesNotReleaseAnOwnedStream() {
        pair(HOME, 100);
        assertTrue(pinch.move(HOME, page, 3, 11, 40, 8, true, false));
        pinch.stop();
        assertEquals(UNAVAILABLE, pinch.takeRequest());
        assertTrue(pinch.isCaptured());
        assertFalse(pinch.isLive(HOME, page));
        pinch.reset();
        assertFalse(pinch.isCaptured());
    }
}
