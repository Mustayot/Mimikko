package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.*;

public final class HiddenAppPresentationTest {
    @Test public void duplicateNamesInOneProfileShowDifferentComponentsOnly() {
        HiddenAppPresentation labels = new HiddenAppPresentation();
        labels.add("Calendar", "one/.Main");
        labels.add("CALENDAR", "two/.Main");
        labels.add("Clock", "app/.Clock");
        assertTrue(labels.needsDetail("Calendar"));
        assertTrue(labels.needsDetail("CALENDAR"));
        assertFalse(labels.needsProfile("one/.Main"));
        assertFalse(labels.needsProfile("two/.Main"));
        assertFalse(labels.needsDetail("Clock"));
    }

    @Test public void sameTitleAndComponentAcrossProfilesRetainBothExactIdentities() {
        HiddenAppPresentation labels = new HiddenAppPresentation();
        labels.add("Notes", "app/.Main");
        labels.add("Notes", "app/.Main");
        assertTrue(labels.needsDetail("Notes"));
        assertTrue(labels.needsProfile("app/.Main"));
        assertEquals("0", HiddenAppPresentation.profile("0:app/app.Main"));
        assertEquals("12", HiddenAppPresentation.profile("12:app/app.Main"));
        assertFalse(HiddenAppPresentation.profile("0:app/app.Main").equals(
                HiddenAppPresentation.profile("12:app/app.Main")));
    }

    @Test public void normalizedEquivalentTitlesAreDisambiguatedAndEmptyTitlesUseFallback() {
        HiddenAppPresentation labels = new HiddenAppPresentation();
        labels.add("Ａpp  Notes", "app/.A");
        labels.add("App\u00a0Notes", "app/.B");
        assertTrue(labels.needsDetail("App Notes"));
        assertTrue(labels.needsDetail(null));
        assertFalse(labels.needsProfile("app/.A"));
    }

    @Test public void drawerColumnPreferenceIsBoundedByMeasuredSpaceAndFontSize() {
        assertEquals(5, HiddenAppPresentation.pickerColumns(5, 400, 1));
        assertEquals(3, HiddenAppPresentation.pickerColumns(3, 400, 1));
        assertEquals(3, HiddenAppPresentation.pickerColumns(5, 250, 1));
        assertEquals(2, HiddenAppPresentation.pickerColumns(5, 300, 1.5f));
        assertEquals(1, HiddenAppPresentation.pickerColumns(4, 180, 2f));
        assertEquals(1, HiddenAppPresentation.pickerColumns(4, 0, 1));
    }
}
