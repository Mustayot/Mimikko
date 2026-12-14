package org.mimikko.launcher;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.mimikko.launcher.GuidePresenter.Action.EMPTY_NAME;
import static org.mimikko.launcher.GuidePresenter.Action.SHOW;
import static org.mimikko.launcher.GuidePresenter.Page.DEFAULT;

import org.junit.Test;

import java.util.GregorianCalendar;

public final class GuideClickGateTest {
    @Test public void firstTapWinsAndDroppedTapsDoNotExtendTheWindow() {
        GuideClickGate next = new GuideClickGate();
        assertTrue(next.accept(0));
        assertFalse(next.accept(1));
        assertFalse(next.accept(999));
        assertTrue(next.accept(1000));
        assertFalse(next.accept(1999));
        assertTrue(next.accept(2000));
    }

    @Test public void emptyNameFeedbackDoesNotBlockBackOrANewControl() {
        GuidePresenter guide = new GuidePresenter(new GregorianCalendar(), "initial");
        for (int i = 0; i < 4; i++) guide.next("", false, 0);
        GuideClickGate next = new GuideClickGate();
        GuideClickGate back = new GuideClickGate();
        assertTrue(next.accept(5000));
        assertEquals(EMPTY_NAME, guide.next(" ", false, 5000));
        assertFalse(next.accept(5900));
        assertTrue(back.accept(5900));
        assertTrue(guide.back());
        assertEquals(SHOW, guide.next("", false, 5900));
        // A reconstructed page has new bindings. Enter and system Back are not one global lock.
        assertTrue(new GuideClickGate().accept(5900));
        assertEquals(SHOW, guide.next("fox", false, 5900));
        assertEquals(DEFAULT, guide.page());
    }
}
