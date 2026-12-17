package org.mimikko.launcher;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;
import static org.mimikko.launcher.GuidePresenter.Action.EMPTY_NAME;
import static org.mimikko.launcher.GuidePresenter.Action.SHOW;
import static org.mimikko.launcher.GuidePresenter.Page.BIRTHDAY;
import static org.mimikko.launcher.GuidePresenter.Page.CAREER;
import static org.mimikko.launcher.GuidePresenter.Page.DEFAULT;
import static org.mimikko.launcher.GuidePresenter.Page.NAME;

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

    @Test public void adjacentReturnRetainsNextTimingWithoutBlockingBack() {
        GuidePresenter guide = new GuidePresenter(new GregorianCalendar(), "initial");
        for (int i = 0; i < 4; i++) guide.next("", false, 0);
        GuideClickGate.Pager pager = new GuideClickGate.Pager();
        GuideClickGate.Pager.Binding name = pager.show(NAME);
        assertTrue(name.accept(false, 5000));
        assertEquals(EMPTY_NAME, guide.next(" ", false, 5000));
        assertFalse(name.accept(false, 5899));
        assertTrue(name.accept(true, 5900));
        assertTrue(guide.back());

        GuideClickGate.Pager.Binding birthday = pager.show(BIRTHDAY);
        assertTrue(birthday.accept(false, 5900));
        assertEquals(SHOW, guide.next("", false, 5900));
        GuideClickGate.Pager.Binding returned = pager.show(NAME);
        assertFalse(returned.accept(false, 5900));
        assertFalse(returned.accept(false, 5999));
        assertTrue(returned.accept(false, 6000));
        assertEquals(SHOW, guide.next("fox", false, 6000));
        assertEquals(DEFAULT, guide.page());
    }

    @Test public void staleListenersCannotSpendTheCurrentBindingWindow() {
        GuideClickGate.Pager pager = new GuideClickGate.Pager();
        GuideClickGate.Pager.Binding oldName = pager.show(NAME);
        GuideClickGate.Pager.Binding birthday = pager.show(BIRTHDAY);
        assertFalse(oldName.accept(true, 10));

        GuideClickGate.Pager.Binding name = pager.show(NAME);
        assertFalse(oldName.accept(true, 20));
        assertFalse(birthday.accept(false, 20));
        assertTrue(name.accept(true, 20));
        assertTrue(name.accept(false, 20));
        assertFalse(name.accept(true, 1019));
        assertTrue(name.accept(true, 1020));
    }

    @Test public void leavingNeighborRangeAndClearingRetireControlTiming() {
        GuideClickGate.Pager pager = new GuideClickGate.Pager();
        GuideClickGate.Pager.Binding oldName = pager.show(NAME);
        assertTrue(oldName.accept(false, 0));
        pager.show(BIRTHDAY);
        pager.show(CAREER);
        pager.show(BIRTHDAY);
        GuideClickGate.Pager.Binding newName = pager.show(NAME);
        assertFalse(oldName.accept(true, 1));
        assertTrue(newName.accept(false, 1));

        pager.clear();
        assertFalse(newName.accept(true, 2));
        GuideClickGate.Pager.Binding reopened = pager.show(NAME);
        assertTrue(reopened.accept(false, 2));
        assertFalse(newName.accept(false, 2));
    }
}
