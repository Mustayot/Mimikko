package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import org.junit.Test;

public class HomePagesTest {
    @Test public void cleanInstallRebindAndColdReloadKeepOneEmptyPage() {
        List<Long> pages = new ArrayList<>();
        assertTrue(HomePages.reconcileScreens(pages, new ArrayList<>(), true, HomePages.COMPANION));
        List<Long> unused = new ArrayList<>(pages);
        assertFalse(HomePages.reconcileScreens(pages, unused, true, HomePages.COMPANION));
        assertEquals(Arrays.asList(0L), pages);
    }

    @Test public void rolledBackFirstUseBindsWithoutWritingASeedMarker() {
        List<Long> pages = new ArrayList<>();
        assertFalse(HomePages.reconcileScreens(pages, new ArrayList<>(), false, HomePages.COMPANION));
        assertEquals(Arrays.asList(0L), pages);

        // A new load starts from storage, not the in-memory fallback.
        pages = new ArrayList<>(Arrays.asList(0L, 3L));
        assertFalse(HomePages.reconcileScreens(pages, new ArrayList<>(Arrays.asList(0L)), true, HomePages.COMPANION));
        assertEquals(Arrays.asList(0L, 3L), pages);
    }

    @Test public void failedMigrationDoesNotPruneExistingScreens() {
        List<Long> pages = new ArrayList<>(Arrays.asList(9L, 0L, 2L));
        assertFalse(HomePages.reconcileScreens(pages, new ArrayList<>(pages), false, HomePages.COMPANION));
        assertEquals(Arrays.asList(9L, 0L, 2L), pages);
    }

    @Test public void deletionAndReorderingPreserveSemanticIdentity() {
        List<Long> pages = new ArrayList<>(Arrays.asList(9L, 7L, 0L, 2L));
        List<Long> unused = new ArrayList<>(Arrays.asList(7L, 0L));
        assertTrue(HomePages.reconcileScreens(pages, unused, true, HomePages.COMPANION));
        assertEquals(Arrays.asList(9L, 0L, 2L), pages);
        assertTrue(HomePages.reserved(pages.get(1)));
        assertFalse(HomePages.reserved(pages.get(0)));
        assertTrue(HomePages.reserved(HomePages.SERVICE));
        assertNotEquals(HomePages.SERVICE, HomePages.COMPANION);
    }

    @Test public void selectedEmptyOrdinaryHomeSurvivesWithoutReorderingOrKeepingItsSibling() {
        List<Long> pages = new ArrayList<>(Arrays.asList(0L, 8L, 41L, 19L));
        List<Long> unused = new ArrayList<>(Arrays.asList(0L, 8L, 41L));
        assertTrue(HomePages.reconcileScreens(pages, unused, true, 41L));
        assertEquals(Arrays.asList(0L, 41L, 19L), pages);
        assertEquals(Arrays.asList(8L), unused);
    }

    @Test public void selectionProtectsOnlyCurrentIdentityAndNeverRecreatesMissingPage() {
        List<Long> pages = new ArrayList<>(Arrays.asList(0L, 41L, 19L));
        assertTrue(HomePages.reconcileScreens(pages, new ArrayList<>(Arrays.asList(41L)), true, 19L));
        assertEquals(Arrays.asList(0L, 19L), pages);
        assertFalse(HomePages.reconcileScreens(pages, new ArrayList<>(), true, 41L));
        assertEquals(Arrays.asList(0L, 19L), pages);
        assertTrue(HomePages.keepWhenEmpty(HomePages.SERVICE, 19L));
        assertTrue(HomePages.keepWhenEmpty(19L, 19L));
        assertFalse(HomePages.keepWhenEmpty(-201L, -201L));
    }
}
