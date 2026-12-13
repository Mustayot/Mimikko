package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.*;

public class DesktopIconSizingTest {
    @Test public void inheritedPhoneProfileUsesOriginalSizeWithIndependentFactors() {
        DesktopIconSizing scale = new DesktopIconSizing(125, 75);
        DesktopIconSizing.Metrics workspace = scale.fit(54, 13, 8, 126, 110, 1.2f);
        assertEquals(67, workspace.icon);
        assertEquals(9, workspace.label);
        assertEquals(8, workspace.padding);
        DesktopIconSizing.Metrics folder = scale.fit(54, 11, 5, 100, 95, 1.2f);
        assertEquals(67, folder.icon);
        assertEquals(8, folder.label);
    }

    @Test public void rendererFitsBothDirectionsWithoutChangingTheCell() {
        DesktopIconSizing scale = new DesktopIconSizing(125, 125);
        DesktopIconSizing.Metrics compact = scale.fit(54, 13, 8, 65, 58, 1.3f);
        assertTrue(compact.icon < 67);
        assertTrue(compact.icon <= 65);
        assertTrue(compact.icon + compact.padding + Math.ceil(compact.label * 1.3f) <= 58);
        DesktopIconSizing.Metrics narrow = scale.fit(54, 13, 8, 33, 160, 1.3f);
        assertEquals(33, narrow.icon);
        assertTrue(narrow.label < compact.label);
    }

    @Test public void emptyCellsAndHiddenNativeLabelsDoNotInventText() {
        DesktopIconSizing scale = new DesktopIconSizing(125, 125);
        assertEquals(0, scale.fit(54, 13, 8, 0, 0, 1.2f).icon);
        DesktopIconSizing.Metrics iconOnly = scale.fit(54, 0, 8, 56, 48, 1.2f);
        assertEquals(0, iconOnly.label);
        assertEquals(0, iconOnly.padding);
        assertEquals(48, iconOnly.icon);
    }

    @Test public void persistedInvalidScalesReturnToSourceDefaultRatherThanOversizing() {
        assertEquals(DesktopIconSizing.NORMAL, new DesktopIconSizing(-1, 126));
        assertEquals(new DesktopIconSizing(75, 125), new DesktopIconSizing(75, 125));
        assertNotEquals(new DesktopIconSizing(75, 125), new DesktopIconSizing(125, 75));
    }

    @Test public void originalTallGridEligibilityIsRotationInvariantButDoesNotWriteGrid() {
        assertFalse(DesktopIconSizing.hasTallGridOptions(360, 719));
        assertTrue(DesktopIconSizing.hasTallGridOptions(360, 720));
        assertTrue(DesktopIconSizing.hasTallGridOptions(720, 360));
        assertFalse(DesktopIconSizing.hasTallGridOptions(0, 720));
    }
}
