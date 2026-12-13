package org.mimikko.launcher;

import static org.junit.Assert.*;

import java.util.Calendar;
import java.util.GregorianCalendar;
import org.junit.Test;

public final class BirthdayWheelTest {
    @Test public void dayFollowsTheLastValidDateAndRehydratesAfterBack() {
        GuidePresenter guide = new GuidePresenter(new GregorianCalendar(2024, 0, 31), "A");
        for (int i = 0; i < 3; i++) guide.next("", false, 0);
        BirthdayWheel wheel = new BirthdayWheel(guide, 2024);
        assertEquals(2024, wheel.value(Calendar.YEAR));
        assertEquals(1, wheel.value(Calendar.MONTH));
        assertEquals(31, wheel.value(Calendar.DAY_OF_MONTH));
        wheel.select(Calendar.MONTH, 2);
        assertEquals(29, wheel.value(Calendar.DAY_OF_MONTH));
        wheel.select(Calendar.YEAR, 1899);
        assertEquals(1900, wheel.value(Calendar.YEAR));
        assertEquals(28, wheel.value(Calendar.DAY_OF_MONTH));
        wheel.select(Calendar.YEAR, 2000);
        assertEquals(28, wheel.value(Calendar.DAY_OF_MONTH));
        wheel.select(Calendar.DAY_OF_MONTH, 31);
        assertEquals(29, wheel.value(Calendar.DAY_OF_MONTH));
        guide.next("", false, 0);
        assertTrue(guide.back());
        wheel = new BirthdayWheel(guide, 2024);
        assertEquals(2000, wheel.value(Calendar.YEAR));
        assertEquals(2, wheel.value(Calendar.MONTH));
        assertEquals(29, wheel.value(Calendar.DAY_OF_MONTH));
        guide.next("", false, 0);
        guide.next("A", false, 0);
        guide.select(false);
        guide.next("", false, 0);
        guide.next("", false, 0);
        assertTrue(guide.finish(5000, (name, career, date) -> assertEquals("2000年02月29日", date)));
    }

    @Test public void releasePrecedesEditingOrRapidForwardAndBack() {
        GuidePresenter guide = new GuidePresenter(new GregorianCalendar(2000, 0, 31), "A");
        for (int i = 0; i < 3; i++) guide.next("", false, 0);
        BirthdayWheel wheel = new BirthdayWheel(guide, 2024);
        wheel.release(Calendar.MONTH, 1, BirthdayWheel.snap(-17, 20, -220, 0), 20);
        // The native editor reads this same calendar even before the first scroll frame.
        assertEquals(1, guide.birthday().get(Calendar.MONTH));
        assertEquals(29, guide.birthday().get(Calendar.DAY_OF_MONTH));
        guide.next("", false, 0);
        guide.next("A", false, 0);
        assertEquals(GuidePresenter.Page.DEFAULT, guide.page());
        assertTrue(guide.back());
        assertTrue(guide.back());
        assertEquals(GuidePresenter.Page.BIRTHDAY, guide.page());
        wheel = new BirthdayWheel(guide, 2024);
        assertEquals(29, wheel.value(Calendar.DAY_OF_MONTH));
        wheel.release(Calendar.YEAR, 2000, 2000, 20);
        assertEquals(1900, wheel.value(Calendar.YEAR));
        assertEquals(28, wheel.value(Calendar.DAY_OF_MONTH));
    }

    @Test public void boundariesNeverWrapAndCurrentYearIncludesDecember() {
        GuidePresenter guide = new GuidePresenter(new GregorianCalendar(2025, 4, 5), "A");
        BirthdayWheel wheel = new BirthdayWheel(guide, 2025);
        wheel.select(Calendar.YEAR, 2028);
        wheel.select(Calendar.MONTH, 13);
        wheel.select(Calendar.DAY_OF_MONTH, 32);
        assertEquals(2025, guide.birthday().get(Calendar.YEAR));
        assertEquals(11, guide.birthday().get(Calendar.MONTH));
        assertEquals(31, guide.birthday().get(Calendar.DAY_OF_MONTH));
        wheel.select(Calendar.MONTH, 0);
        wheel.select(Calendar.DAY_OF_MONTH, -1);
        assertEquals(0, guide.birthday().get(Calendar.MONTH));
        assertEquals(1, guide.birthday().get(Calendar.DAY_OF_MONTH));
    }

    @Test public void symmetricSnapKeepsHalfStepsAndClipsBothEdges() {
        assertEquals(0, BirthdayWheel.snap(10, 20, -40, 60));
        assertEquals(0, BirthdayWheel.snap(-10, 20, -40, 60));
        assertEquals(20, BirthdayWheel.snap(11, 20, -40, 60));
        assertEquals(-20, BirthdayWheel.snap(-11, 20, -40, 60));
        assertEquals(60, BirthdayWheel.snap(400, 20, -40, 60));
        assertEquals(-40, BirthdayWheel.snap(-400, 20, -40, 60));
    }

    @Test public void cylinderUsesMeasuredMetricsAndFadesFromTheBaseline() {
        assertEquals(100, BirthdayWheel.height(22, 12, 120));
        assertEquals(120, BirthdayWheel.height(30, 12, 120));
        assertEquals(0f, BirthdayWheel.angle(0, 60), 0.001f);
        assertEquals(-30f, BirthdayWheel.angle(20, 60), 0.001f);
        assertEquals(90f, BirthdayWheel.angle(-80, 60), 0.001f);
        assertEquals(255, BirthdayWheel.alpha(0, 60));
        assertEquals(170, BirthdayWheel.alpha(-20, 60));
        assertEquals(85, BirthdayWheel.alpha(40, 60));
        assertEquals(0, BirthdayWheel.alpha(80, 60));
        assertEquals(35, BirthdayWheel.rise(45.8f, 50));
        assertEquals(-35, BirthdayWheel.rise(-45.8f, 50));
        assertEquals(14, BirthdayWheel.depth(45.8f, 50));
    }

    @Test public void narrowOrAssistedInputKeepsTheEditableSpinner() {
        assertFalse(BirthdayWheel.useEditor(230, 230, false, false, false));
        assertTrue(BirthdayWheel.useEditor(230, 229, false, false, false));
        assertTrue(BirthdayWheel.useEditor(230, 320, true, false, false));
        assertTrue(BirthdayWheel.useEditor(230, 320, false, true, false));
        assertTrue(BirthdayWheel.useEditor(230, 320, false, false, true));
    }
}
