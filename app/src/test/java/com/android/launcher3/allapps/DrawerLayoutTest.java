package com.android.launcher3.allapps;

import org.junit.Test;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

import static org.junit.Assert.*;

public class DrawerLayoutTest {
    @Test public void originalChoicesAndFallbackSelectTheMatchingRadioRow() {
        for (int i = 0; i < 3; i++) {
            assertEquals(3 + i, DrawerColumns.valueAt(i));
            assertEquals(i, DrawerColumns.choice(3 + i));
        }
        assertEquals(1, DrawerColumns.choice(0));
        assertEquals(1, DrawerColumns.choice(6));
        assertEquals(4, DrawerColumns.DEFAULT);
    }

    @Test public void repeatedAndInvalidSelectionsDoNotWriteAcrossReopen() {
        List<Integer> writes = new ArrayList<>();
        assertFalse(DrawerColumns.select(4, 1, writes::add));
        assertFalse(DrawerColumns.select(4, -1, writes::add));
        assertFalse(DrawerColumns.select(4, 3, writes::add));
        assertTrue(DrawerColumns.select(4, 2, writes::add));
        int reopened = writes.get(0);
        assertEquals(5, reopened);
        assertFalse(DrawerColumns.select(reopened, 2, writes::add));
        assertTrue(DrawerColumns.select(reopened, 0, writes::add));
        assertEquals(Arrays.asList(5, 3), writes);
    }

    @Test public void iconFitsItsCellWithoutEnlargingTheDefault() {
        assertEquals(54, DrawerColumns.fitIcon(54, 80, 8));
        assertEquals(48, DrawerColumns.fitIcon(54, 56, 8));
        assertEquals(1, DrawerColumns.fitIcon(54, 0, 8));
        assertEquals(54, DrawerColumns.fitIcon(54, 100, 8));
    }

    @Test public void railUsesPopulatedLabelsAndHidesDuringSearch() {
        List<String> original = Arrays.asList("", "A", "C", "A", "#", "中");
        assertEquals(Arrays.asList("A", "C", "#", "中"), DrawerSections.labels(original, false));
        assertEquals(Collections.emptyList(), DrawerSections.labels(original, true));
        assertEquals(Collections.emptyList(), DrawerSections.labels(Arrays.asList("", null), false));
        assertEquals(Arrays.asList("中", "#", "A"), DrawerSections.labels(
                Arrays.asList("中", "#", "A"), false));
    }

    @Test public void scrubChoosesTheBandsOfTheCurrentIndexOnly() {
        int h = 200;
        assertEquals(-1, DrawerSections.band(-.1f, h, 3));
        assertEquals(0, DrawerSections.band(0, h, 3));
        assertEquals(0, DrawerSections.band(66, h, 3));
        assertEquals(1, DrawerSections.band(67, h, 3));
        assertEquals(2, DrawerSections.band(199, h, 3));
        assertEquals(-1, DrawerSections.band(200, h, 3));
        assertEquals(-1, DrawerSections.band(Float.NaN, h, 3));
        assertEquals(-1, DrawerSections.band(2, h, 0));
        assertEquals(-1, DrawerSections.band(0, 0, 3));
        assertEquals(0, DrawerSections.band(14, h, 1));
    }
}
