package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.*;

public class NotesEdgeGestureTest {
    @Test public void logicalStartEdgeIsStrictAfterAndroidCoordinateTruncation() {
        assertTrue(NotesEdgeGesture.startEdge(19.99f, 0, 360, 1, false));
        assertFalse(NotesEdgeGesture.startEdge(20, 0, 360, 1, false));
        assertFalse(NotesEdgeGesture.startEdge(340.99f, 0, 360, 1, true));
        assertTrue(NotesEdgeGesture.startEdge(341, 0, 360, 1, true));
        assertFalse(NotesEdgeGesture.startEdge(19.99f, 0, 360, 1, true));
        assertTrue(NotesEdgeGesture.startEdge(29.99f, 0, 360, 1.5f, false));
        assertFalse(NotesEdgeGesture.startEdge(30, 0, 360, 1.5f, false));
    }

    @Test public void sourceHorizontalSlopAndCurrentHomePriorityAreSeparate() {
        assertFalse(NotesEdgeGesture.meetsSourceSlop(8, 8));
        assertTrue(NotesEdgeGesture.meetsSourceSlop(-8.01f, 8));
        assertTrue(NotesEdgeGesture.mayTakeUnclaimedMove(9, 4, 8, false));
        assertTrue(NotesEdgeGesture.mayTakeUnclaimedMove(-9, 4, 8, true));
        assertFalse(NotesEdgeGesture.mayTakeUnclaimedMove(-9, 4, 8, false));
        assertFalse(NotesEdgeGesture.mayTakeUnclaimedMove(9, 40, 8, false));
    }

    @Test public void offsetMustBeStrictlyAboveHalfBelowMinimumFling() {
        assertFalse(NotesEdgeGesture.settleOpen(.5f, 399.99f, 1, false));
        assertTrue(NotesEdgeGesture.settleOpen(.5001f, -399.99f, 1, false));
        assertFalse(NotesEdgeGesture.settleOpen(.5f, -599.99f, 1.5f, true));
        assertTrue(NotesEdgeGesture.settleOpen(.5001f, 599.99f, 1.5f, true));
    }

    @Test public void exactMinimumFlingSurvivesClampAndDirectionSwapsInRtl() {
        assertTrue(NotesEdgeGesture.settleOpen(.1f, 400, 1, false));
        assertFalse(NotesEdgeGesture.settleOpen(.9f, -400, 1, false));
        assertTrue(NotesEdgeGesture.settleOpen(.1f, -600, 1.5f, true));
        assertFalse(NotesEdgeGesture.settleOpen(.9f, 600, 1.5f, true));
        assertEquals(160, NotesEdgeGesture.PEEK_DELAY_MS);
    }

    @Test public void shellOffsetsAreClippedWithoutUsingNoteContent() {
        assertEquals(0f, NotesEdgeGesture.offset(-240, 360, false), 0f);
        assertEquals(.25f, NotesEdgeGesture.offset(90, 360, false), 0f);
        assertEquals(.25f, NotesEdgeGesture.offset(-90, 360, true), 0f);
        assertEquals(1f, NotesEdgeGesture.offset(500, 360, false), 0f);
        assertEquals(0f, NotesEdgeGesture.offset(100, 0, false), 0f);
    }
}
