package org.mimikko.launcher;

import static org.junit.Assert.*;

import java.time.LocalDate;
import java.util.Calendar;
import java.util.GregorianCalendar;
import java.util.TimeZone;
import org.junit.Test;

public final class BirthdayWheelTest {
    @Test public void profileStagesCivilFieldsWithoutSharingGuideOrPreviousDraft() {
        LocalDate saved = LocalDate.of(2000, 1, 31);
        BirthdayWheel first = new BirthdayWheel(saved, 2024);
        assertEquals(saved, first.date());
        first.release(Calendar.MONTH, 1, -20, 20);
        assertEquals(LocalDate.of(2000, 2, 29), first.date());
        first.select(Calendar.YEAR, 1900);
        assertEquals(LocalDate.of(1900, 2, 28), first.date());
        // Cancel is a discarded draft. Opening again reads the unchanged owner value.
        BirthdayWheel second = new BirthdayWheel(saved, 2024);
        assertEquals(saved, second.date());
        second.select(LocalDate.of(1994, 12, 31));
        assertEquals(31, second.value(Calendar.DAY_OF_MONTH));
        assertEquals(LocalDate.of(1900, 2, 28), first.date());
        second.select(Calendar.YEAR, 2030);
        assertEquals(LocalDate.of(2024, 12, 31), second.date());
    }

    @Test public void profileUsesSevenRowsInTheInsetModalNotFiveGuideRows() {
        BirthdayWheel pending = new BirthdayWheel(LocalDate.of(2024, 3, 6), 2024);
        assertEquals(7, pending.rows());
        assertEquals(143, pending.height(22, 12, 220));
        assertEquals(220, pending.height(48, 12, 220));
        assertEquals(20, pending.height(22, 12, 220) / pending.rows());
    }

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
        wheel.release(Calendar.MONTH, 1, BirthdayWheel.snap(-17, -17, 20, -220, 0), 20);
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

    @Test public void dhakaClockGapDoesNotRewriteCivilDate() {
        checkDate("Asia/Dhaka", 2009, Calendar.JUNE, 19, "2009年06月19日");
    }

    @Test public void nuukClockGapDoesNotRewriteCivilDate() {
        checkDate("America/Nuuk", 2024, Calendar.MARCH, 30, "2024年03月30日");
    }

    @Test public void skippedDayDoesNotRewriteCivilDate() {
        checkDate("Pacific/Kiritimati", 1994, Calendar.DECEMBER, 31, "1994年12月31日");
    }

    private static void checkDate(String zone, int year, int month, int day, String expected) {
        TimeZone local = TimeZone.getTimeZone(zone);
        assertEquals(zone, local.getID());
        Calendar now = new GregorianCalendar(local);
        now.clear();
        now.set(2025, Calendar.JULY, 15, 23, 30);
        GuidePresenter guide = new GuidePresenter(now, "A");
        assertEquals(15, guide.birthday().get(Calendar.DAY_OF_MONTH));
        for (int i = 0; i < 3; i++) guide.next("", false, 0);
        BirthdayWheel wheel = new BirthdayWheel(guide, 2025);
        wheel.select(Calendar.YEAR, year);
        wheel.select(Calendar.MONTH, month + 1);
        wheel.select(Calendar.DAY_OF_MONTH, day);
        assertEquals(day, wheel.value(Calendar.DAY_OF_MONTH));
        guide.next("", false, 0);
        assertTrue(guide.back());
        Calendar selected = guide.birthday();
        assertEquals(year, selected.get(Calendar.YEAR));
        assertEquals(month, selected.get(Calendar.MONTH));
        assertEquals(day, selected.get(Calendar.DAY_OF_MONTH));
        guide.setBirthday(year, month, day); // Same field callback as the native editor.
        guide.next("", false, 0);
        guide.next("A", false, 0);
        guide.select(false);
        guide.next("", false, 0);
        guide.next("", false, 0);
        assertTrue(guide.finish(5000, (name, career, date) -> assertEquals(expected, date)));
    }

    @Test public void invalidEditorDatesLeaveTheLastValidChoiceIntact() {
        GuidePresenter guide = new GuidePresenter(new GregorianCalendar(2000, 1, 29), "A");
        for (int[] date : new int[][] {{1900, 1, 29}, {2024, 1, 30}, {2024, -1, 1},
                {2024, 12, 1}, {2024, 5, 0}}) {
            try {
                guide.setBirthday(date[0], date[1], date[2]);
                fail("Invalid date was accepted");
            } catch (IllegalArgumentException expected) {
                assertEquals(2000, guide.birthday().get(Calendar.YEAR));
                assertEquals(29, guide.birthday().get(Calendar.DAY_OF_MONTH));
            }
        }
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
        assertEquals(0, BirthdayWheel.snap(10, 10, 20, -40, 60));
        assertEquals(0, BirthdayWheel.snap(-10, -10, 20, -40, 60));
        assertEquals(20, BirthdayWheel.snap(11, 11, 20, -40, 60));
        assertEquals(-20, BirthdayWheel.snap(-11, -11, 20, -40, 60));
        assertEquals(60, BirthdayWheel.snap(400, 400, 20, -40, 60));
        assertEquals(-40, BirthdayWheel.snap(-400, -400, 20, -40, 60));
    }

    @Test public void reverseFlingUsesTheDragSignNotTheProjectedSign() {
        GuidePresenter guide = new GuidePresenter(new GregorianCalendar(2024, 5, 15), "A");
        BirthdayWheel wheel = new BirthdayWheel(guide, 2024);
        int june = wheel.value(Calendar.MONTH);
        wheel.release(Calendar.MONTH, june, BirthdayWheel.snap(20, -32, 20, -120, 100), 20);
        assertEquals(6, wheel.value(Calendar.MONTH));
        assertEquals(0, BirthdayWheel.snap(-20, 32, 20, -120, 100));
        assertEquals(0, BirthdayWheel.snap(0, -32, 20, -120, 100));
        assertEquals(-40, BirthdayWheel.snap(-20, -32, 20, -120, 100));
        assertEquals(40, BirthdayWheel.snap(20, 32, 20, -120, 100));
        for (int offset = -120; offset <= 100; offset++) {
            int nearest = Integer.signum(offset) * ((Math.abs(offset) + 9) / 20) * 20;
            assertEquals(nearest, BirthdayWheel.snap(offset, offset, 20, -120, 100));
        }
    }

    @Test public void cylinderUsesMeasuredMetricsAndFadesFromTheBaseline() {
        BirthdayWheel guide = new BirthdayWheel(
                new GuidePresenter(new GregorianCalendar(2000, 0, 31), "A"), 2024);
        assertEquals(5, guide.rows());
        assertEquals(100, guide.height(22, 12, 120));
        assertEquals(120, guide.height(30, 12, 120));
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
