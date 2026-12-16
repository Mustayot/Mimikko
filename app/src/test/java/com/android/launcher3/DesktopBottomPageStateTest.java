package com.android.launcher3;

import org.junit.Test;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

import static com.android.launcher3.DesktopBottomPageState.Action.*;
import static org.junit.Assert.*;

public final class DesktopBottomPageStateTest {
    @Test public void onlyTheSixL3PresenterEntriesOccupyTheDefaultThreeByTwoPage() {
        DesktopBottomPageState owner = new DesktopBottomPageState();
        assertEquals(1, owner.pages().size());
        assertEquals(Arrays.asList(WIDGETS, DESKTOP_SETTINGS, CHECK_IN, HIDDEN_APPS, SYSTEM_SETTINGS, HELP),
                owner.pages().get(0));
        assertArrayEquals(new int[]{2, 3, 4, 11, 8, 0}, owner.pages().get(0).stream()
                .mapToInt(action -> action.sourceId).toArray());
        assertEquals(3, DesktopBottomPageState.COLUMNS);
        assertEquals(200, DesktopBottomPageState.HEIGHT_DP);
    }

    @Test public void pagesPreserveOrderAndDoNotBorrowTheInputList() {
        List<Integer> ids = new ArrayList<>(Arrays.asList(1, 2, 3, 4, 5, 6, 7));
        List<List<Integer>> pages = DesktopBottomPageState.paginate(ids);
        ids.clear();
        assertEquals(Arrays.asList(1, 2, 3, 4, 5, 6), pages.get(0));
        assertEquals(Arrays.asList(7), pages.get(1));
        assertTrue(DesktopBottomPageState.paginate(ids).isEmpty());
    }

    @Test public void unsettledPageCannotChooseADestination() {
        DesktopBottomPageState state = new DesktopBottomPageState();
        assertFalse(state.exit(HELP, -1));
        assertFalse(state.exit(WIDGETS, -1));
        assertFalse(state.exit(WIDGETS, 1));
        assertTrue(state.isOpen());
        assertTrue(state.exit(WIDGETS, 0));
        assertFalse(state.exit(DESKTOP_SETTINGS, 0));
        assertFalse(state.exit(null, 0));
        assertEquals(WIDGETS, state.finish());
        assertNull(state.finish());
    }

    @Test public void helpIsOneShotAndCannotOutliveTheShowingPanel() {
        DesktopBottomPageState panel = new DesktopBottomPageState();
        assertTrue(panel.exit(HELP, 0));
        assertFalse(panel.exit(HELP, 0));
        assertEquals(HELP, panel.finish());
        assertNull(panel.finish());
        DesktopBottomPageState replaced = new DesktopBottomPageState();
        assertTrue(replaced.exit(HELP, 0));
        replaced.revoke();
        assertNull(replaced.finish());
    }

    @Test public void backNeverCarriesASelectionAndReopenHasANewOwner() {
        DesktopBottomPageState old = new DesktopBottomPageState();
        assertTrue(old.exit(null, -1));
        assertFalse(old.exit(HIDDEN_APPS, 0));
        assertNull(old.finish());
        DesktopBottomPageState reopened = new DesktopBottomPageState();
        assertTrue(reopened.isOpen());
        assertTrue(reopened.exit(HIDDEN_APPS, 0));
        assertEquals(HIDDEN_APPS, reopened.finish());
        assertNull(old.finish());
    }

    @Test public void pauseOrRebindRevokesEvenAnAlreadyChosenRoute() {
        DesktopBottomPageState state = new DesktopBottomPageState();
        assertTrue(state.exit(CHECK_IN, 0));
        state.revoke();
        assertFalse(state.exit(SYSTEM_SETTINGS, 0));
        assertNull(state.finish());
    }

    @Test public void timingKeepsTheOriginalStaggerAndReverseExit() {
        assertEquals(24, DesktopBottomPageState.TRANSLATE_DP);
        assertEquals(150, DesktopBottomPageState.ENTER_MS);
        assertEquals(60, DesktopBottomPageState.EXIT_MS);
        assertEquals(0, DesktopBottomPageState.enterDelay(0));
        assertEquals(150, DesktopBottomPageState.enterDelay(5));
        assertEquals(90, DesktopBottomPageState.exitDelay(6, 0));
        assertEquals(15, DesktopBottomPageState.exitDelay(6, 5));
    }
}
