package org.mimikko.launcher.assistant;

import static org.junit.Assert.*;
import static org.mimikko.launcher.assistant.ServiceGrid.Card.*;

import java.util.Arrays;
import java.util.EnumSet;
import org.junit.Test;
import org.mimikko.launcher.assistant.ServiceGrid.Card;

public class ServiceGridTest {
    private static ServiceGrid all(String saved) {
        return new ServiceGrid(saved, EnumSet.allOf(Card.class));
    }

    @Test public void absentPreferenceIsNotTheCatalogEvenIfGamesIsEnabled() {
        ServiceGrid grid = all(null);
        assertEquals("0-0,1-0,2-0,2-1,2-2,2-3", grid.order());
        assertEquals(Arrays.asList(USER, DAILY, NEWS, WALLPAPER, BANGUMI, SCHEDULE), grid.packed());
        assertEquals(Arrays.asList(GAMES), grid.available());
        assertEquals(2, grid.columns);
        assertEquals(2, grid.span(USER));
        assertEquals(2, grid.span(DAILY));
        assertEquals(1, grid.span(SCHEDULE));
        assertEquals(2, grid.span(null));
    }

    @Test public void parsedEmptyIsDifferentFromUnresolved() {
        for (String text : Arrays.asList("", ", ", "1-2-3", "bad-key", "2-999999999999")) {
            assertEquals("0-0,1-0,2-0,2-1,2-2,2-3,2-4", all(text).order());
        }
        assertTrue(all("91-0,2-9").added().isEmpty());
        assertEquals("2-3,1-0,2-3", all(" 2 - 03 ,91-0,1-0,2-3,bad-key").order());
    }

    @Test public void missingProvidersDoNotCauseReplacementOrCollapseOfTheEditItem() {
        ServiceGrid none = new ServiceGrid(null, EnumSet.noneOf(Card.class));
        assertTrue(none.packed().isEmpty());
        assertEquals(1, none.span(null));
        assertFalse(none.add(SCHEDULE));
        ServiceGrid one = new ServiceGrid(null, EnumSet.of(DAILY));
        assertEquals(1, one.columns);
        assertEquals(1, one.span(DAILY));
        assertEquals("1-0", one.order());
        ServiceGrid partial = new ServiceGrid("2-0,1-0,2-1", EnumSet.of(USER, SCHEDULE));
        assertTrue(partial.added().isEmpty());
        assertEquals(Arrays.asList(USER, SCHEDULE), partial.available());
        assertEquals(2, partial.columns);
    }

    @Test public void lookAheadSkipsTheFirstEqualFillerExactlyOnceAndNeverPersistsPacking() {
        ServiceGrid grid = all("2-3,0-0,1-0,2-0,2-0,2-1");
        assertEquals(Arrays.asList(SCHEDULE, NEWS, USER, DAILY, NEWS, WALLPAPER), grid.packed());
        assertEquals("2-3,0-0,1-0,2-0,2-0,2-1", grid.order());
        assertEquals(Arrays.asList(SCHEDULE, USER, DAILY), all("2-3,0-0,1-0").packed());
    }

    @Test public void editOrderReopensWithProtectedUserAndAnAppendedSchedule() {
        ServiceGrid grid = all(null);
        assertFalse(grid.remove(0));
        assertFalse(grid.swap(0, 1));
        assertFalse(grid.swap(1, 0));
        assertFalse(grid.swap(-1, 1));
        assertFalse(grid.remove(6));
        assertTrue(grid.swap(5, 1));
        assertTrue(grid.remove(2));
        ServiceGrid reopened = all(grid.order());
        assertEquals(Arrays.asList(USER, SCHEDULE, WALLPAPER, BANGUMI, DAILY), reopened.added());
        assertEquals(Arrays.asList(NEWS, GAMES), reopened.available());
        assertTrue(reopened.remove(1));
        assertTrue(reopened.add(SCHEDULE));
        assertFalse(reopened.add(SCHEDULE));
        assertEquals("0-0,2-1,2-2,1-0,2-3", reopened.order());
        assertEquals("/schedule/alltasks", all(reopened.order()).packed().get(4).route);
    }

    @Test public void swappingEqualCardsPreservesTheRawSelectionUntilAMaterialEdit() {
        String saved = "0-0,2-0,2-4,2-0";
        ServiceGrid grid = new ServiceGrid(saved, EnumSet.of(USER, NEWS));
        assertEquals(Arrays.asList(USER, NEWS, NEWS), grid.added());
        if (grid.swap(1, 2)) saved = grid.order();
        assertEquals("0-0,2-0,2-4,2-0", saved);
        assertEquals(Arrays.asList(USER, NEWS, GAMES, NEWS), all(saved).added());
        assertTrue(grid.remove(1));
        assertEquals("0-0,2-0", grid.order());
    }

    @Test public void removingLastUnprotectedCardWritesEmptyThenRefreshesTheCatalog() {
        ServiceGrid grid = all("2-3");
        assertTrue(grid.remove(0));
        assertEquals("", grid.order());
        ServiceGrid reopened = all(grid.order());
        grid.refreshIfEmpty();
        assertEquals(all("").added(), grid.added());
        assertEquals(grid.added(), reopened.added());
    }
}
