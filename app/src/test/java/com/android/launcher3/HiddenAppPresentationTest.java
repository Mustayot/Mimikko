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

    @Test public void measuredLabelWidthRatherThanUniqueTitleOrCharacterCountControlsFit() {
        // Fixture widths represent results supplied by the native TextPaint path.
        assertTrue(HiddenAppPresentation.fitsCompact("Notes", 56, 29, 33.2f, 15));
        assertFalse(HiddenAppPresentation.fitsCompact("Long Unique Application Name",
                56, 29, 153.2f, 15));
        assertTrue(HiddenAppPresentation.fitsCompact("Long Unique Application Name",
                165, 29, 153.2f, 15));
        assertFalse(HiddenAppPresentation.fitsCompact("WWW", 25, 29, 31f, 15));
        assertTrue(HiddenAppPresentation.fitsCompact("iii", 25, 29, 9f, 15));
    }

    @Test public void roundedWidthsAndActualLineMetricsMustBothFit() {
        assertTrue(HiddenAppPresentation.fitsCompact("App", 28, 18, 28f, 18));
        assertFalse(HiddenAppPresentation.fitsCompact("App", 28, 18, 28.01f, 18));
        assertFalse(HiddenAppPresentation.fitsCompact("App", 28, 18, 24f, 19));
        assertFalse(HiddenAppPresentation.fitsCompact("App", 0, 18, 24f, 14));
        assertFalse(HiddenAppPresentation.fitsCompact("App", 28, 0, 24f, 14));
    }

    @Test public void unknownOrMultilineMeasurementUsesFullWidth() {
        for (float width : new float[]{Float.NaN, Float.NEGATIVE_INFINITY, 0, -1}) {
            assertFalse(HiddenAppPresentation.fitsCompact("App", 100, 100, width, 20));
        }
        assertFalse(HiddenAppPresentation.fitsCompact("App", 100, 100, 20, 0));
        for (String label : new String[]{null, "", "App\nName", "App\tName", "App\u2028Name"}) {
            assertFalse(HiddenAppPresentation.fitsCompact(label, 100, 100, 20, 20));
        }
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
