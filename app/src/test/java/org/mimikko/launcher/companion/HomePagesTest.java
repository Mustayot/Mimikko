package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import org.junit.Test;

public class HomePagesTest {
    @Test public void cleanInstallRebindAndColdReloadKeepOneEmptyPage() {
        List<Long> pages = new ArrayList<>();
        assertTrue(HomePages.reconcileScreens(pages, new ArrayList<>(), true));
        List<Long> unused = new ArrayList<>(pages);
        assertFalse(HomePages.reconcileScreens(pages, unused, true));
        assertEquals(Arrays.asList(0L), pages);
    }

    @Test public void rolledBackFirstUseBindsWithoutWritingASeedMarker() {
        List<Long> pages = new ArrayList<>();
        assertFalse(HomePages.reconcileScreens(pages, new ArrayList<>(), false));
        assertEquals(Arrays.asList(0L), pages);

        // A new load starts from storage, not the in-memory fallback.
        pages = new ArrayList<>(Arrays.asList(0L, 3L));
        assertFalse(HomePages.reconcileScreens(pages, new ArrayList<>(Arrays.asList(0L)), true));
        assertEquals(Arrays.asList(0L, 3L), pages);
    }

    @Test public void failedMigrationDoesNotPruneExistingScreens() {
        List<Long> pages = new ArrayList<>(Arrays.asList(9L, 0L, 2L));
        assertFalse(HomePages.reconcileScreens(pages, new ArrayList<>(pages), false));
        assertEquals(Arrays.asList(9L, 0L, 2L), pages);
    }

    @Test public void deletionAndReorderingPreserveSemanticIdentity() {
        List<Long> pages = new ArrayList<>(Arrays.asList(9L, 7L, 0L, 2L));
        List<Long> unused = new ArrayList<>(Arrays.asList(7L, 0L));
        assertTrue(HomePages.reconcileScreens(pages, unused, true));
        assertEquals(Arrays.asList(9L, 0L, 2L), pages);
        assertTrue(HomePages.reserved(pages.get(1)));
        assertFalse(HomePages.reserved(pages.get(0)));
        assertTrue(HomePages.reserved(HomePages.SERVICE));
        assertNotEquals(HomePages.SERVICE, HomePages.COMPANION);
    }
}
