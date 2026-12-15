package org.mimikko.launcher;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;
import static org.mimikko.launcher.GuidePresenter.Page.*;

import org.junit.Test;

import java.util.GregorianCalendar;

public final class GuideWelcomeTest {
    private final GuidePresenter guide = new GuidePresenter(new GregorianCalendar(), "initial");
    private final GuideWelcome intro = new GuideWelcome();

    private void show(GuidePresenter.Page expected, long now) {
        assertEquals(expected, guide.page());
        intro.onPage(guide.page(), now);
    }

    @Test public void freshViewWaitsForLogoLiftAndVersionFade() {
        show(WELCOME, 100);
        assertEquals(720, intro.untilLift(100));
        assertEquals(-GuideWelcome.LIFT_MS, intro.untilLift(2020));
        assertEquals(1, intro.untilNext(2719));
        assertEquals(0, intro.untilNext(2720));
        assertEquals(-GuideWelcome.FADE_MS, intro.untilNext(3420));
    }

    @Test public void originalFramesStayInOrderAndFreezeBeforeTheVersionFade() {
        show(WELCOME, 100);
        for (int i = 0; i < 18; i++) {
            long start = 100 + i * 40;
            assertEquals(i, intro.frame(start));
            assertEquals(i, intro.frame(start + 39));
            assertEquals(i == 17 ? 0 : 40, intro.untilNextFrame(start));
            assertEquals(i == 17 ? 0 : 1, intro.untilNextFrame(start + 39));
        }
        assertEquals(17, intro.frame(820));
        assertEquals(0, intro.untilNextFrame(9999));
        assertEquals(1200, intro.untilVersion(820));
        assertEquals(0, intro.untilVersion(2020));
        assertEquals(700, intro.untilNext(2020));
    }

    @Test public void agreementBackDoesNotRestartTheIntro() {
        show(WELCOME, 100);
        guide.next("", false, 2720);
        show(AGREEMENT, 2720);
        assertTrue(guide.back());
        show(WELCOME, 3520);
        assertEquals(17, intro.frame(3520));
        assertEquals(0, intro.untilNextFrame(3520));
        assertTrue(intro.untilLift(3520) <= -GuideWelcome.LIFT_MS);
        assertTrue(intro.untilNext(3520) <= -GuideWelcome.FADE_MS);
        guide.next("", false, 4320);
        show(AGREEMENT, 4320);
        assertTrue(guide.back());
        show(WELCOME, 5120);
        assertTrue(intro.untilNext(5120) <= -GuideWelcome.FADE_MS);
    }

    @Test public void leavingTheAdjacentPairRecreatesWelcomeAtAgreementNotAtBack() {
        show(WELCOME, 0);
        guide.next("", false, 3000);
        show(AGREEMENT, 3000);
        guide.next("", false, 4000);
        show(CAREER, 4000);
        assertTrue(guide.back());
        show(AGREEMENT, 10000);
        assertTrue(guide.back());
        show(WELCOME, 10800);
        assertEquals(-80, intro.untilLift(10800));
        assertEquals(1820, intro.untilNext(10800));
        assertEquals(-100, intro.untilNext(12720));
    }
}
