package org.mimikko.launcher;

import static org.junit.Assert.*;
import static org.mimikko.launcher.GuidePresenter.Action.*;
import static org.mimikko.launcher.GuidePresenter.Entry.*;
import static org.mimikko.launcher.GuidePresenter.Page.*;

import org.junit.Test;

import java.util.ArrayList;
import java.util.GregorianCalendar;
import java.util.List;

public final class GuidePresenterTest {
    private final GuidePresenter guide = new GuidePresenter(
            new GregorianCalendar(2024, 1, 29), "initial");
    private final List<String> writes = new ArrayList<>();
    private final GuidePresenter.Profile store = (name, career, date) ->
            writes.add(name + ":" + career + ":" + date);

    private void toName() {
        assertEquals(WELCOME, guide.page());
        assertFalse(guide.back());
        for (GuidePresenter.Page page : new GuidePresenter.Page[]{AGREEMENT, CAREER, BIRTHDAY, NAME}) {
            assertEquals(SHOW, guide.next("", false, 0));
            assertEquals(page, guide.page());
        }
    }

    @Test public void firstRunOverridesPackageAndSavedVersionIsNotContent() {
        java.util.function.BooleanSupplier forbidden = () -> {
            throw new AssertionError("must not check package before profile and exact version");
        };
        assertEquals(GUIDE, GuidePresenter.entry(false, 6, forbidden));
        assertEquals(PREPARE, GuidePresenter.entry(true, 0, forbidden));
        assertEquals(PREPARE, GuidePresenter.entry(true, 7, forbidden));
        assertEquals(PREPARE, GuidePresenter.entry(true, 6, () -> false));
        assertEquals(HOME, GuidePresenter.entry(true, 6, () -> true));
    }

    @Test public void bytecodeLogoTimingAndAsymmetricFade() {
        assertEquals(720, GuidePresenter.LOGO_MS);
        assertEquals(91, GuidePresenter.logoDuration(13, 7));
        assertEquals(800, GuidePresenter.TRANSITION_MS);
        assertTrue(GuidePresenter.visible(-0.5f));
        assertFalse(GuidePresenter.visible(0.5f));
        for (float side : new float[]{-1, 1}) {
            assertEquals(0, GuidePresenter.alpha(side * .5f), 0);
            assertEquals(.5f, GuidePresenter.alpha(side * .25f), 0);
            assertEquals(-25, GuidePresenter.lift(side * .25f), 0);
        }
        assertEquals(1f, GuidePresenter.alpha(0), 0);
    }

    @Test public void defaultsBackAndTrimWithoutPersistingPartialInput() {
        toName();
        assertEquals(GuidePresenter.Career.STUDENT, guide.career());
        assertEquals(8, GuidePresenter.NAME_LIMIT);
        assertEquals(EMPTY_NAME, guide.next(" \t ", false, 0));
        assertEquals(NAME, guide.page());
        assertEquals("initial", guide.name());
        guide.next("  fox ", false, 0);
        assertEquals("fox", guide.name());
        for (GuidePresenter.Page page : new GuidePresenter.Page[]{NAME, BIRTHDAY, CAREER, AGREEMENT, WELCOME}) {
            assertTrue(guide.back());
            assertEquals(page, guide.page());
        }
        assertFalse(guide.finish(9999, store));
        assertTrue(writes.isEmpty());
    }

    @Test public void fieldLimitPrecedesTrimAndNeverSplitsAPair() {
        toName();
        assertEquals("兽耳桌面2.7.", GuidePresenter.fieldValue("兽耳桌面2.7.6"));
        assertEquals("1234567", GuidePresenter.fieldValue("1234567🐾"));
        assertEquals(EMPTY_NAME, guide.next("        x", false, 0));
        assertEquals(SHOW, guide.next(" 12345678", false, 0));
        assertEquals("1234567", guide.name());
    }

    @Test public void refusalDoesNotPromoteRequestedDefaultOrLaunchAgain() {
        toName();
        guide.next("fox", false, 0);
        assertTrue(guide.wantsHome());
        assertEquals(ASK_HOME, guide.next("", false, 0));
        assertEquals(WAIT, guide.next("", false, 0));
        assertFalse(guide.back());
        guide.pickerReturned();
        assertEquals(DEFAULT, guide.page());
        assertEquals(SHOW, guide.next("", false, 0));
        assertEquals(CONFIRM, guide.page());
        assertFalse(guide.wantsHome());
        guide.back();
        assertEquals(SHOW, guide.next("", false, 0));
        guide.back();
        guide.select(true);
        assertEquals(ASK_HOME, guide.next("", false, 0));
        guide.pickerReturned();
        guide.next("", true, 0);
        assertTrue(guide.wantsHome());
        guide.back();
        guide.select(false);
        assertEquals(OPEN_HOME_SETTINGS, guide.next("", true, 0));
    }

    @Test public void alreadyHeldRoleStillDispatchesAndWaitsForNext() {
        toName();
        guide.next("fox", true, 0);
        assertEquals(OPEN_HOME_SETTINGS, guide.next("", true, 0));
        assertEquals(DEFAULT, guide.page());
        assertTrue(guide.pickerPending());
        assertEquals(WAIT, guide.next("", true, 0));
        guide.pickerReturned();
        assertEquals(DEFAULT, guide.page());
        // A change made in system Settings is reflected only on the next explicit tap.
        assertEquals(SHOW, guide.next("", false, 0));
        assertEquals(CONFIRM, guide.page());
        assertFalse(guide.wantsHome());
    }

    private void last() {
        toName();
        guide.back();
        guide.back();
        guide.select(GuidePresenter.Career.SOHO);
        guide.next("", false, 0);
        guide.setBirthday(2007, 3, 6);
        guide.next("", false, 0);
        guide.next("fox", false, 0);
        guide.select(false);
        assertEquals(SHOW, guide.next("", true, 0));
        assertTrue(guide.wantsHome());
        assertEquals(SHOW, guide.next("", true, 37));
        assertEquals(LAST, guide.page());
    }

    @Test public void commitOnceAtFiveSecondsFromConfirmation() {
        last();
        assertFalse(guide.back());
        assertEquals(WAIT, guide.next("", false, 100));
        assertFalse(guide.finish(5036, store));
        assertTrue(guide.finish(5037, store));
        assertFalse(guide.finish(6000, store));
        assertEquals(1, writes.size());
        assertEquals("fox:SOHO:2007年04月06日", writes.get(0));
    }

    @Test public void destroyInvalidatesPendingWrite() {
        last();
        guide.dispose();
        assertFalse(guide.finish(6000, store));
        assertTrue(writes.isEmpty());
    }
}
