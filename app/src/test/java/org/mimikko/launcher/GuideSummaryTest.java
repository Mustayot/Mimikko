package org.mimikko.launcher;

import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

public final class GuideSummaryTest {
    @Test public void defaultFontCanUseWidthButNarrowOrScaledCannot() {
        assertTrue(GuideSummary.fitsReferenceWidth(220, 220, 1f));
        assertTrue(GuideSummary.fitsReferenceWidth(578, 578, 1f));
        assertTrue(GuideSummary.fitsReferenceWidth(1080, 578, .9f));
        assertFalse(GuideSummary.fitsReferenceWidth(577, 578, 1f));
        assertFalse(GuideSummary.fitsReferenceWidth(1080, 578, 1.05f));
        assertFalse(GuideSummary.fitsReferenceWidth(1080, 578, 2f));
    }

    @Test public void checkEachWeightedColumnNotJustTheirTotalWidth() {
        // 220dp minus 10dp start padding and a 20dp gap leaves 190, shared 63 : 127.
        assertTrue(GuideSummary.fitsColumns(190, 63f, 127f));
        assertFalse(GuideSummary.fitsColumns(190, 63.1f, 50f));
        assertFalse(GuideSummary.fitsColumns(190, 50f, 127.1f));
        assertFalse(GuideSummary.fitsColumns(0, 0f, 0f));
        // Fractional density/resolution: the second column gets the remainder.
        assertTrue(GuideSummary.fitsColumns(499, 166f, 333f));
        assertFalse(GuideSummary.fitsColumns(499, 166.1f, 332f));
    }
}
