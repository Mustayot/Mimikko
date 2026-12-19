package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.*;

public final class OverviewPageDropTest {
    @Test public void onlyOneMatchingReleaseOverTargetProducesThatExactScreen() {
        OverviewPageDrop state = new OverviewPageDrop();
        state.begin();
        assertTrue(state.move(42, 2, 1, true, true));
        state.release(42, 2, 1, true, true);
        assertEquals(42, state.finish());
        assertEquals(-1, state.finish());
    }

    @Test public void anOwnedReleaseMayBeTheFirstSampleInsideTheTarget() {
        OverviewPageDrop state = new OverviewPageDrop();
        state.begin();
        assertFalse(state.move(42, 2, 1, false, true));
        state.release(42, 2, 1, true, true);
        assertEquals(42, state.finish());
        assertEquals(-1, state.finish());
    }

    @Test public void releaseCannotSubstituteForAnEligibleMoveOwner() {
        OverviewPageDrop state = new OverviewPageDrop();
        state.begin();
        state.release(42, 2, 1, true, true);
        assertEquals(-1, state.finish());
        state.begin();
        assertFalse(state.move(42, 2, 1, false, true));
        assertFalse(state.move(42, 2, 1, false, false));
        state.release(42, 2, 1, true, true);
        assertEquals(-1, state.finish());
    }

    @Test public void hoverIsNotACommitAndReleaseRechecksTheTargetAndEligibility() {
        OverviewPageDrop state = new OverviewPageDrop();
        state.begin();
        assertTrue(state.move(42, 2, 1, true, true));
        assertEquals(-1, state.finish());
        state.begin();
        assertTrue(state.move(42, 2, 1, true, true));
        state.release(42, 2, 1, false, true);
        assertEquals(-1, state.finish());
        state.begin();
        assertTrue(state.move(42, 2, 1, true, true));
        state.release(42, 2, 1, true, false);
        assertEquals(-1, state.finish());
    }

    @Test public void rebindCancelOrSecondPointerCannotLaterDeleteThePage() {
        for (boolean lifecycle : new boolean[]{false, true}) {
            OverviewPageDrop state = new OverviewPageDrop();
            state.begin();
            assertTrue(state.move(42, 2, 1, true, true));
            if (lifecycle) state.cancel();
            else assertFalse(state.move(42, 2, 2, true, true));
            assertFalse(state.move(42, 2, 1, true, true));
            state.release(42, 2, 1, true, true);
            assertEquals(-1, state.finish());
        }
    }

    @Test public void protectedPagesAndReplacedPointerOrScreenCannotCommit() {
        OverviewPageDrop state = new OverviewPageDrop();
        for (long reserved : new long[]{0, -301, -201}) {
            state.begin();
            assertFalse(state.move(reserved, 1, 1, true, true));
            state.release(reserved, 1, 1, true, true);
            assertEquals(-1, state.finish());
        }
        state.begin();
        assertTrue(state.move(9, 2, 1, true, true));
        state.release(10, 2, 1, true, true);
        assertEquals(-1, state.finish());
        state.begin();
        assertTrue(state.move(9, 2, 1, true, true));
        state.release(9, 3, 1, true, true);
        assertEquals(-1, state.finish());
    }
}
