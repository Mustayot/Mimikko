package com.android.launcher3;

import org.junit.Test;

import static com.android.launcher3.WorkspaceMotion.Effect.*;
import static org.junit.Assert.*;

public class WorkspaceMotionTest {
    private final WorkspaceMotion.Pose baseline = new WorkspaceMotion.Pose();
    private final WorkspaceMotion.Pose pose = new WorkspaceMotion.Pose();

    @Test public void choicesUseStableKeysAndUnknownValueFallsBack() {
        assertArrayEquals(new WorkspaceMotion.Effect[]{CLASSIC, BOUNCE, FADE, WHEEL, CUBE,
                STACK, ROTATE}, WorkspaceMotion.Effect.values());
        assertEquals(STACK, WorkspaceMotion.Effect.fromId(7));
        assertEquals(CLASSIC, WorkspaceMotion.Effect.fromId(5));
        assertEquals(CLASSIC, WorkspaceMotion.Effect.fromId(-1));
    }

    @Test public void onlyNormalHorizontalHomeAndAllowedPagesParticipate() {
        assertTrue(WorkspaceMotion.eligible(true, false, false, false, true));
        assertFalse(WorkspaceMotion.eligible(false, false, false, false, true));
        assertFalse(WorkspaceMotion.eligible(true, true, false, false, true));
        assertFalse(WorkspaceMotion.eligible(true, false, true, false, true));
        assertFalse(WorkspaceMotion.eligible(true, false, false, true, true));
        assertFalse(WorkspaceMotion.eligible(true, false, false, false, false));
        assertFalse(WorkspaceMotion.pageAllowed(-301, 0, true));
        assertFalse(WorkspaceMotion.pageAllowed(-201, 1000, true));
        assertFalse(WorkspaceMotion.pageAllowed(-1, 1000, true));
        assertFalse(WorkspaceMotion.pageAllowed(0, 0, false));
        assertTrue(WorkspaceMotion.pageAllowed(0, 0, true));
        assertTrue(WorkspaceMotion.pageAllowed(3, 0, false));
        assertTrue(WorkspaceMotion.pageAllowed(0, 1000, false));
        assertTrue(WorkspaceMotion.pageAllowed(1000, 0, false));
        assertFalse(WorkspaceMotion.pageAllowed(1000, 1000, false));
        assertTrue(WorkspaceMotion.pageAllowed(1000, 1000, true));
    }

    @Test public void sourceCenteredProgressHandlesBothPhysicalDirectionsAndSizedPages() {
        assertEquals(0, WorkspaceMotion.progress(400, 400, 400, 400), 0);
        assertEquals(.5f, WorkspaceMotion.progress(600, 400, 400, 400), 0);
        assertEquals(-.5f, WorkspaceMotion.progress(200, 400, 400, 400), 0);
        assertEquals(-.5f, WorkspaceMotion.progress(100, 800, 500, 240), 0);
        assertEquals(0, WorkspaceMotion.progress(100, 400, 220, 0), 0);
    }

    @Test public void capsOnlyDefaultInterpolatorSnapsWithNonzeroTension() {
        assertEquals(400, WorkspaceMotion.duration(BOUNCE, 650));
        assertEquals(300, WorkspaceMotion.duration(WHEEL, 800));
        assertEquals(330, WorkspaceMotion.duration(ROTATE, 650));
        assertEquals(120, WorkspaceMotion.duration(BOUNCE, 120));
        assertEquals(0, WorkspaceMotion.duration(ROTATE, 0));
        assertEquals(650, WorkspaceMotion.duration(STACK, 650));
        assertEquals(650, WorkspaceMotion.duration(CUBE, 650));
        assertEquals(0, WorkspaceMotion.interpolate(BOUNCE, 0), .0001f);
        assertEquals(1, WorkspaceMotion.interpolate(BOUNCE, 1), 0);
        assertTrue(WorkspaceMotion.interpolate(BOUNCE, .75f) > 1);
        assertEquals(.96875f, WorkspaceMotion.interpolate(CLASSIC, .5f), 0);
    }

    @Test public void originalPageTransformsCanBeSampledWithoutCumulativeState() {
        assertTrue(WorkspaceMotion.sample(FADE,.5f,400,700,2,800,baseline,pose));
        assertEquals(.65f, pose.alpha, .0001f);
        assertTrue(WorkspaceMotion.sample(WHEEL,-.5f,400,700,2,800,baseline,pose));
        assertEquals(15, pose.rotation, 0);
        assertEquals(700, pose.pivotY, 0);
        assertEquals(2560, pose.camera, 0);
        assertTrue(WorkspaceMotion.sample(CUBE,.5f,400,700,2,800,baseline,pose));
        assertEquals(-45, pose.rotationY, 0);
        assertEquals(400, pose.pivotX, 0);
        assertEquals(6400, pose.camera, 0);
        assertTrue(WorkspaceMotion.sample(CUBE,-.5f,400,700,2,800,baseline,pose));
        assertEquals(45, pose.rotationY, 0);
        assertEquals(0, pose.pivotX, 0);
        assertTrue(WorkspaceMotion.sample(STACK,.5f,400,700,2,800,baseline,pose));
        assertEquals(.5f, pose.alpha, 0);
        assertEquals(.8f, pose.scaleX, .0001f);
        assertEquals(240, pose.x, .001f);
        assertTrue(WorkspaceMotion.sample(ROTATE,-.75f,400,700,2,800,baseline,pose));
        assertEquals(.25f, pose.alpha, 0);
        assertEquals(-300, pose.x, 0);
        assertEquals(67.5f, pose.rotationY, 0);
    }

    @Test public void settledOffscreenAndWrongStackDirectionRequestRestoration() {
        assertFalse(WorkspaceMotion.sample(ROTATE,0,400,700,2,800,baseline,pose));
        assertFalse(WorkspaceMotion.sample(ROTATE,1.01f,400,700,2,800,baseline,pose));
        assertFalse(WorkspaceMotion.sample(STACK,-.3f,400,700,2,800,baseline,pose));
        assertFalse(WorkspaceMotion.sample(STACK,1,400,700,2,800,baseline,pose));
        assertFalse(WorkspaceMotion.sample(FADE,Float.NaN,400,700,2,800,baseline,pose));
        assertFalse(WorkspaceMotion.sample(BOUNCE,.5f,400,700,2,800,baseline,pose));
    }
    @Test public void visibilityTracksTheViewportNotAnOversizedOverviewLayout() {
        for (int offset : new int[]{0, 800}) {
            assertFalse(WorkspaceMotion.intersects(600, offset, 400, offset - 400, offset));
            assertFalse(WorkspaceMotion.intersects(600, offset, 400, offset, offset + 400));
            assertTrue(WorkspaceMotion.intersects(600, offset, 400, offset + 400, offset + 800));
            assertTrue(WorkspaceMotion.intersects(600, offset, 400, offset + 800, offset + 1200));
            assertTrue(WorkspaceMotion.intersects(-50, offset, 400, offset - 400, offset));
            assertFalse(WorkspaceMotion.intersects(400, offset, 400, offset, offset + 400));
        }
    }

}
