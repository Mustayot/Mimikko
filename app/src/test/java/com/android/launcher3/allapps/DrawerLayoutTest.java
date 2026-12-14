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

    @Test public void railWrapsSmallCatalogsAndClampsToTheUsableHeight() {
        assertEquals(54, DrawerSections.height(3, 10, 8, 420));
        assertEquals(100, DrawerSections.height(26, 10, 8, 100));
        assertEquals(0, DrawerSections.height(0, 10, 8, 420));
        assertEquals(0, DrawerSections.height(3, 10, 8, -1));
        assertEquals(200, DrawerSections.height(30, 21, 16, 200));
    }

    @Test public void scrubMatchesEveryLaidOutGlyphCenterEvenWithRemainders() {
        int[] edges = {0, 3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 33, 36, 39,
                42, 45, 49, 53, 57, 61, 65, 69, 73, 77, 81, 85, 89};
        for (int i = 0; i < edges.length - 1; i++) {
            assertEquals(i, DrawerSections.band((edges[i] + edges[i + 1]) / 2f,
                    edges.length - 1, j -> edges[j], j -> edges[j + 1]));
        }
    }

    @Test public void scrubRespectsExactEdgesAndSkipsUnlaidOrEmptyChildren() {
        int[] tops = {183, 201, 201, 230, 234};
        int[] ends = {201, 201, 219, 234, 237};
        assertEquals(-1, DrawerSections.band(182.9f, 5, i -> tops[i], i -> ends[i]));
        assertEquals(0, DrawerSections.band(183, 5, i -> tops[i], i -> ends[i]));
        assertEquals(2, DrawerSections.band(201, 5, i -> tops[i], i -> ends[i]));
        assertEquals(-1, DrawerSections.band(224, 5, i -> tops[i], i -> ends[i]));
        assertEquals(4, DrawerSections.band(236.9f, 5, i -> tops[i], i -> ends[i]));
        assertEquals(-1, DrawerSections.band(237, 5, i -> tops[i], i -> ends[i]));
        assertEquals(-1, DrawerSections.band(Float.NaN, 5, i -> tops[i], i -> ends[i]));
        assertEquals(-1, DrawerSections.band(20, 0, i -> tops[i], i -> ends[i]));
        assertEquals(-1, DrawerSections.band(0, 5, i -> 0, i -> 0));
    }
}
