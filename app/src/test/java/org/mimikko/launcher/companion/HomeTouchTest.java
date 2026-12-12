package org.mimikko.launcher.companion;

import static org.junit.Assert.*;
import static org.mimikko.launcher.companion.HomeTouch.Result.*;
import org.mimikko.launcher.companion.ReactionController.Hit;

import org.junit.Test;

public class HomeTouchTest {
    private final HomeTouch touch = new HomeTouch(8, 500);

    @Test public void missDeclinesAndTapHasOneTerminalResult() {
        assertFalse(touch.down(Hit.MISS, 1, 2, 0));
        assertEquals(NONE, touch.up(1, 2, 10));
        assertTrue(touch.down(Hit.HEAD, 30, 20, 10));
        assertEquals(HEAD, touch.up(38, 20, 30));
        assertEquals(NONE, touch.up(38, 20, 60));
        touch.down(Hit.BODY, 10, 10, 100);
        assertEquals(BODY, touch.up(9, 9, 180));
    }

    @Test public void pageDragFlingAndCancelNeverBecomeReactions() {
        touch.down(Hit.HEAD, 10, 10, 0);
        touch.move(20, 10);
        assertEquals(NONE, touch.up(10, 10, 100));
        touch.down(Hit.BODY, 10, 10, 0);
        assertEquals(NONE, touch.up(100, 10, 50));
        touch.down(Hit.BODY, 10, 10, 0);
        touch.cancel();
        assertEquals(NONE, touch.hold());
        assertEquals(NONE, touch.up(10, 10, 100));
    }

    @Test public void longHoldGoesToEditingOnly() {
        touch.down(Hit.BODY, 10, 10, 0);
        assertEquals(EDIT, touch.hold());
        assertEquals(NONE, touch.hold());
        assertEquals(NONE, touch.up(10, 10, 550));
    }

    @Test public void pinchCommitsOneColorOnFinalUpOrNothingOnCancel() {
        touch.down(Hit.HEAD, 10, 10, 0);
        touch.secondPointer(20);
        touch.scale(50);
        assertEquals(NONE, touch.hold());
        assertEquals(TEAL, touch.up(120, 180, 700));
        assertEquals(NONE, touch.up(120, 180, 720));
        touch.down(Hit.BODY, 10, 10, 0);
        touch.secondPointer(50);
        touch.scale(20);
        assertEquals(PLUM, touch.up(100, 100, 200));
        touch.down(Hit.HEAD, 10, 10, 0);
        touch.secondPointer(20);
        touch.scale(50);
        touch.cancel();
        assertEquals(NONE, touch.up(10, 10, 100));
    }

    @Test public void smallPinchAndExtraPointerAreNotTaps() {
        touch.down(Hit.HEAD, 0, 0, 0);
        touch.secondPointer(30);
        touch.scale(40);
        assertEquals(NONE, touch.up(0, 0, 80));
        touch.down(Hit.HEAD, 0, 0, 0);
        touch.secondPointer(50);
        touch.scale(20);
        touch.secondPointer(60);
        assertEquals(NONE, touch.up(0, 0, 80));
    }
}
