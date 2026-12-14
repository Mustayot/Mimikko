package com.android.launcher3;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import org.junit.Before;
import org.junit.Test;

public class HiddenAppRowGestureTest {
    private static final int SLOP = 6;
    private static final int WIDTH = 60;
    private static final int FLING = 50;
    private final HiddenAppRowGesture row = new HiddenAppRowGesture();

    @Before public void startClosed() {
        row.down(100, 50, false);
    }

    @Test public void onlyLeftwardHorizontalMovementClaimsClosedRow() {
        assertFalse(row.move(94, 50, SLOP));
        assertTrue(row.move(93, 55, SLOP));
        assertEquals(7f, row.offset(93, WIDTH), 0f);
    }

    @Test public void verticalOrTiedAxisDoesNotStealScrollOrReconsider() {
        assertFalse(row.move(91, 59, SLOP));
        assertFalse(row.move(10, 61, SLOP));
        assertFalse(row.isDragging());
    }

    @Test public void parentScrollWaitsOnlyUntilAxisIsDecided() {
        assertTrue(row.waitingForAxis());
        assertFalse(row.move(95, 45, SLOP));
        assertTrue(row.waitingForAxis());
        assertFalse(row.move(93, 40, SLOP));
        assertFalse(row.waitingForAxis());
        row.down(100, 50, false);
        assertTrue(row.move(85, 40, SLOP));
        assertFalse(row.waitingForAxis());
    }

    @Test public void tapRequiresPendingAxisAndSlopOnBothCoordinates() {
        assertTrue(row.allowsTap(96, 55, SLOP));
        assertTrue(row.allowsTap(94, 56, SLOP));
        assertFalse(row.allowsTap(100, 58, SLOP));
        assertFalse(row.allowsTap(110, 50, SLOP));
        assertFalse(row.move(108, 58, SLOP));
        assertFalse(row.allowsTap(100, 50, SLOP));
        row.down(100, 50, true);
        assertTrue(row.allowsTap(100, 50, SLOP));
        assertTrue(row.move(90, 50, SLOP));
        assertFalse(row.allowsTap(100, 50, SLOP));
    }

    @Test public void wrongDirectionDoesNotClaimClosedRow() {
        assertFalse(row.move(109, 51, SLOP));
        assertFalse(row.isDragging());
    }

    @Test public void snapUsesHalfOfActualActionWidthAndDoesNotArmFullSwipe() {
        assertTrue(row.move(70, 50, SLOP));
        assertFalse(row.release(71, 0, WIDTH, FLING));
        assertTrue(row.release(70, 0, WIDTH, FLING));
        assertEquals(60f, row.offset(0, WIDTH), 0f);
        assertTrue(row.release(0, 0, WIDTH, FLING));
    }

    @Test public void flingUsesHorizontalVelocityAndThreshold() {
        assertTrue(row.move(90, 50, SLOP));
        assertFalse(row.release(90, -FLING, WIDTH, FLING));
        assertTrue(row.release(90, -FLING - 1, WIDTH, FLING));
        assertFalse(row.release(65, FLING + 1, WIDTH, FLING));
    }

    @Test public void cancelledGestureCannotOpenOrCloseOnRelease() {
        assertTrue(row.move(30, 50, SLOP));
        row.cancel();
        assertFalse(row.release(30, -100, WIDTH, FLING));
        row.down(100, 50, true);
        assertTrue(row.move(170, 50, SLOP));
        row.cancel();
        assertTrue(row.release(170, 100, WIDTH, FLING));
    }

    @Test public void openRowCanCloseButNeverMovesPastItsBounds() {
        row.down(100, 50, true);
        assertTrue(row.move(107, 50, SLOP));
        assertEquals(0f, row.offset(200, WIDTH), 0f);
        assertEquals(60f, row.offset(10, WIDTH), 0f);
        assertTrue(row.release(130, 0, WIDTH, FLING));
        assertFalse(row.release(131, 0, WIDTH, FLING));
    }
}
