package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.util.ArrayList;
import java.util.Arrays;

import org.junit.Test;

public final class ClassicHitAreasTest {
    private static ClassicHitAreas.Region region(int gesture, String action, float... xy) {
        return ClassicHitAreas.Region.fromVertices(gesture, action, 20, 20, xy);
    }

    @Test public void checksGestureAfterFirstOverlappingHit() {
        ClassicHitAreas areas = new ClassicHitAreas(Arrays.asList(
                region(1, "tap_head", 2, 2, 6, 6), region(2, "flick_body", 3, 3, 8, 8)));
        assertEquals("tap_head", areas.actionAt(1, 4, 4));
        assertNull(areas.actionAt(2, 4, 4));
        assertEquals("flick_body", areas.actionAt(2, 8, 8));
        assertNull(areas.actionAt(2, Math.nextUp(8f), 8));
        assertNull(areas.actionAt(3, 4, 4));
    }

    @Test public void computesBoundsNotPolygonAndRetainsLegacyCanvasSeeds() {
        ClassicHitAreas areas = new ClassicHitAreas(Arrays.asList(
                region(1, "triangle", 2, 2, 6, 2, 2, 6),
                region(1, "negative", -3, -3, -1, -1),
                region(1, "past_canvas", 22, 22, 24, 24)));
        assertEquals("triangle", areas.actionAt(1, 6, 6));
        assertEquals("negative", areas.actionAt(1, 0, 0));
        assertEquals("past_canvas", areas.actionAt(1, 20, 20));
        assertNull(areas.actionAt(1, 19, 19));
    }

    @Test public void rejectsBadGeometryButKeepsDisabledRegionsInOverlapOrder() {
        assertNull(region(1, "a"));
        assertNull(region(1, "a", 2, 3, 1));
        assertNull(region(1, "a", 1, Float.NaN));
        assertNull(region(1, "a", 1, Float.POSITIVE_INFINITY));
        assertNull(ClassicHitAreas.Region.fromVertices(1, "a", 20, 0, new float[] { 0, 0 }));
        ClassicHitAreas areas = new ClassicHitAreas(Arrays.asList(null,
                region(1, "", 1, 1, 4, 4), region(0, "unknown", 6, 6, 8, 8),
                region(1, "valid", 1, 1, 8, 8)));
        assertNull(areas.actionAt(1, 2, 2));
        assertNull(areas.actionAt(1, 7, 7));
        assertNull(areas.actionAt(1, Float.NaN, 6));
        assertEquals("valid", areas.actionAt(1, 5, 5));
    }

    @Test public void snapshotDoesNotFollowLaterMutation() {
        float[] xy = { 1, 1, 4, 4 };
        ArrayList<ClassicHitAreas.Region> frame = new ArrayList<>();
        frame.add(region(1, "first", xy));
        ClassicHitAreas snapshot = new ClassicHitAreas(frame);
        xy[0] = 9;
        xy[1] = 9;
        frame.clear();
        assertEquals("first", snapshot.actionAt(1, 1, 1));
        assertNull(snapshot.actionAt(1, 9, 9));
    }
}
