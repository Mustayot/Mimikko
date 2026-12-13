package com.android.launcher3;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

public final class FloatingBoundsTest {
    private final FloatingBounds area = new FloatingBounds(360, 720, 69, 2);

    @Test public void grabOffsetIsRemovedBeforeTruncationAndClamping() {
        assertEquals(2, area.x(-25.5f, 20f));
        assertEquals(110, area.x(131.9f, 21.5f));
        assertEquals(289, area.x(420, 0));
        assertEquals(0, area.y(10, 21.5f));
        assertEquals(112, area.y(153.3f, 40.6f));
        assertEquals(651, area.y(820, 30));
    }

    @Test public void topLeftNotCenterDeterminesSideAndTiesStayLeft() {
        assertEquals(2, area.rail(180));
        assertEquals(289, area.rail(181));
        assertEquals(2, area.rail(160));
        assertEquals(2, new FloatingBounds(73, 69, 69, 2).rail(65));
        assertEquals(1, new FloatingBounds(71, 69, 69, 2).rail(0));
        assertEquals(0, new FloatingBounds(69, 69, 69, 2).rail(27));
    }

    @Test public void thresholdIsStrictPerAxisAndFlooredBeforeComparison() {
        assertFalse(FloatingBounds.drag(4, -4, 9));
        assertTrue(FloatingBounds.drag(-4.1f, 0, 9));
        assertTrue(FloatingBounds.drag(0, 4.5f, 9));
    }

    @Test public void snapTruncatesTheCoordinateRatherThanTheDelta() {
        assertEquals(145, FloatingBounds.step(289, 2, .5f));
        assertEquals(145, FloatingBounds.step(2, 289, .5f));
        assertEquals(2, FloatingBounds.step(289, 2, 1f));
        assertEquals(289, FloatingBounds.step(289, 2, 0f));
    }
}
