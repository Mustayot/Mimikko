package com.android.launcher3;

import org.junit.Test;
import static org.junit.Assert.*;

public class NotesEdgeSessionTest {
    private NotesEdgeSession stream = new NotesEdgeSession();

    @Test public void neutralPeekRequiresCurrentTicketAndNeverCommitsOnTap() {
        long ticket = stream.start(1, 6, 30, 360, 8, 1, false, 200, true);
        assertFalse(stream.peek(ticket, 359, true));
        assertTrue(stream.peek(ticket, 360, true));
        assertEquals(20f / 360, stream.offset(), 0f);
        assertFalse(stream.release(1, 6, 30, 700, true));
        assertEquals(0f, stream.offset(), 0f);
        assertFalse(stream.peek(ticket, 500, true));
    }

    @Test public void disabledRoleAndVerticalOwnerClearPeekAndNeverOpen() {
        long first = stream.start(1, 6, 40, 360, 8, 1, false, 0, true);
        assertFalse(stream.move(1, 16, 105, true));
        assertFalse(stream.peek(first, 160, true));
        assertEquals(-1, stream.start(1, 6, 40, 360, 8, 1, false, 0, false));
        long second = stream.start(1, 6, 40, 360, 8, 1, false, 200, true);
        assertFalse(stream.peek(second, 360, false));
        assertFalse(stream.move(1, 205, 40, true));
    }

    @Test public void pointerReplacementAndObsoleteTimersDoNotTakeAnIndependentStream() {
        long stale = stream.start(1, 6, 40, 360, 8, 1, false, 0, true);
        assertFalse(stream.move(2, 20, 40, true));
        long live = stream.start(2, 6, 40, 360, 8, 1, false, 200, true);
        assertFalse(stream.peek(stale, 360, false));
        assertTrue(stream.peek(live, 360, true));
        assertTrue(stream.move(2, 16, 40, true));
        assertTrue(stream.release(2, 18, 40, 400, true));
    }

    @Test public void peekHandoffAndCancellationPreserveVisualAndOwnershipState() {
        long ticket = stream.start(1, 6, 40, 360, 8, 1, false, 0, true);
        assertTrue(stream.peek(ticket, 160, true));
        float peek = stream.offset();
        assertTrue(stream.move(1, 16, 40, true));
        assertEquals(peek, stream.offset(), 0f);
        assertTrue(stream.move(1, 196, 40, true));
        assertTrue(stream.offset() > .5f);
        stream.cancel();
        assertFalse(stream.release(1, 196, 40, 4000, true));
        assertEquals(0f, stream.offset(), 0f);
    }

    @Test public void rtlTakesInwardMotionAndAClosingFlingWinsEvenPastHalf() {
        stream.start(7, 356, 30, 360, 8, 1, true, 0, true);
        assertTrue(stream.move(7, 160, 30, true));
        assertTrue(stream.offset() > .5f);
        assertFalse(stream.release(7, 160, 30, 400, true));
        stream.start(7, 356, 30, 360, 8, 1, true, 0, true);
        assertTrue(stream.move(7, 345, 30, true));
        assertTrue(stream.release(7, 344, 30, -400, true));
    }

    @Test public void exactHalfOrLostHomeCannotCommit() {
        stream.start(7, 5, 30, 360, 8, 1, false, 0, true);
        assertTrue(stream.move(7, 185, 30, true));
        assertEquals(.5f, stream.offset(), 0f);
        assertFalse(stream.release(7, 185, 30, 0, true));
        stream.start(7, 5, 30, 360, 8, 1, false, 0, true);
        assertTrue(stream.move(7, 205, 30, true));
        assertFalse(stream.release(7, 205, 30, 400, false));
    }
}
