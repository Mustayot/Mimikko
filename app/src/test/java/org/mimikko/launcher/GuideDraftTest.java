package org.mimikko.launcher;

import static org.junit.Assert.*;

import org.junit.Test;

import java.util.Calendar;
import java.util.GregorianCalendar;

public final class GuideDraftTest {
    private static GuidePresenter start() {
        return new GuidePresenter(new GregorianCalendar(2024, Calendar.FEBRUARY, 29), "initial");
    }

    private static GuidePresenter asking() {
        GuidePresenter guide = start();
        guide.next("", false, 0);
        guide.next("", false, 0);
        guide.select(GuidePresenter.Career.OFFICE);
        guide.next("", false, 0);
        guide.setBirthday(2000, Calendar.FEBRUARY, 29);
        guide.next("", false, 0);
        guide.next("fox", false, 0);
        assertEquals(GuidePresenter.Action.ASK_HOME, guide.next("", false, 0));
        return guide;
    }

    @Test public void interruptedPickerNeedsAnExplicitTapAndSamplesThePlatformOnlyOnce() {
        for (boolean held : new boolean[]{false, true}) {
            GuidePresenter old = asking();
            GuidePresenter restored = start();
            assertTrue(restored.restore(old.draft(), old.name()));
            old.dispose();
            assertEquals(GuidePresenter.Page.DEFAULT, restored.page());
            assertFalse(restored.pickerPending());
            assertTrue(restored.wantsHome());
            assertEquals(GuidePresenter.Career.OFFICE, restored.career());
            assertEquals(2000, restored.birthday().get(Calendar.YEAR));
            assertEquals("fox", restored.name());
            restored.pickerReturned(); // stale callback must not advance
            assertEquals(GuidePresenter.Page.DEFAULT, restored.page());
            assertEquals(GuidePresenter.Action.SHOW, restored.next("", held, 1));
            assertEquals(GuidePresenter.Page.CONFIRM, restored.page());
            assertEquals(held, restored.wantsHome());
            assertTrue(restored.back());
            assertEquals(GuidePresenter.Action.SHOW, restored.next("", held, 2));
        }
    }

    @Test public void rejectAnInvalidDateOrFinalTimerWithoutMutatingTheNewGuide() {
        GuidePresenter old = asking();
        GuidePresenter restored = start();
        int[] broken = old.draft();
        broken[2] = 2001;
        assertFalse(restored.restore(broken, old.name()));
        assertEquals(GuidePresenter.Page.WELCOME, restored.page());
        assertEquals("initial", restored.name());
        assertEquals(2024, restored.birthday().get(Calendar.YEAR));
        broken = old.draft();
        broken[0] = GuidePresenter.Page.LAST.ordinal();
        assertFalse(restored.restore(broken, old.name()));
        old.pickerReturned();
        old.next("", false, 0);
        old.next("", false, 0);
        assertTrue(restored.restore(old.draft(), old.name()));
        assertEquals(GuidePresenter.Page.CONFIRM, restored.page());
        assertEquals("fox", restored.name());
        assertEquals(GuidePresenter.Career.OFFICE, restored.career());
        assertEquals(2000, restored.birthday().get(Calendar.YEAR));
        old.dispose();
        assertNull(old.draft());
        assertFalse(restored.finish(9999, (n, c, d) -> fail("restored a stale write")));
    }
}
