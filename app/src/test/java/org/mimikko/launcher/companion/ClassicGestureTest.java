package org.mimikko.launcher.companion;

import org.junit.Test;

import java.util.Arrays;
import java.util.function.BooleanSupplier;

import static org.junit.Assert.*;

public final class ClassicGestureTest {
    private static final float SLOP = 8f;

    private static ClassicFrame frame() {
        ClassicHitAreas regions = new ClassicHitAreas(Arrays.asList(
                ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, "tap_face",
                        2, 2, new float[] {0, 0, 1, 2}),
                ClassicHitAreas.Region.fromVertices(ClassicHitAreas.FLICK, "flick_bell",
                        2, 2, new float[] {0.8f, 0, 2, 2})));
        return new ClassicFrame(regions, new float[] {
                1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, -1, 1, 0, 1}, 400, 400);
    }

    private final ClassicPerformer.Presentation view = new ClassicPerformer.Presentation((owner, visible) -> {});
    private final BooleanSupplier live = () -> true;

    public ClassicGestureTest() { view.present(frame(), live); }

    @Test public void onlyGazeInvertsTheLastAcceptedScreenY() {
        ClassicGesture stroke = ClassicGesture.begin(view, 120, 250, SLOP);
        assertNotNull(stroke);
        assertEquals(120f, stroke.gazeX(), 0f);
        assertEquals(-250f, stroke.gazeY(), 0f);
        stroke.move(124, 248);
        assertTrue(stroke.canTrackPose(view));
        assertEquals(124f, stroke.gazeX(), 0f);
        assertEquals(-248f, stroke.gazeY(), 0f);

        ClassicGaze gaze = new ClassicGaze(new ClassicGaze.View(1f, 1f, 0f, 0f));
        gaze.point(stroke.gazeX(), stroke.gazeY(), 400, 400);
        for (int i = 0; i < 60; i++) gaze.update(33L * i);
        assertEquals(-.38f, gaze.x(), .001f);
        assertEquals(-.24f, gaze.y(), .001f);

        ClassicGesture.Hit hit = stroke.up(view);
        assertEquals(124f, hit.x, 0f);
        assertEquals(248f, hit.y, 0f);
        assertEquals("tap_face", hit.action(view));
        assertFalse(stroke.canTrackPose(view));
    }

    @Test public void trackingOnlyKeepsThePoseButCannotArmTapHoldOrFlick() {
        ClassicGesture tap = ClassicGesture.begin(view, 120, 250, SLOP, false);
        assertNotNull(tap);
        assertFalse(tap.mayHold());
        tap.move(124, 248);
        assertTrue(tap.canTrackPose(view));
        assertEquals(124f, tap.gazeX(), 0f);
        assertEquals(-248f, tap.gazeY(), 0f);
        assertNull(tap.up(view));
        assertFalse(tap.canTrackPose(view));

        ClassicGesture flick = ClassicGesture.begin(view, 300, 20, SLOP, false);
        flick.move(190, 20);
        assertTrue(flick.canTrackPose(view));
        assertEquals(190f, flick.gazeX(), 0f);
        assertNull(flick.up(view));

        ClassicGesture stale = ClassicGesture.begin(view, 120, 250, SLOP, false);
        view.lost();
        assertFalse(stale.canTrackPose(view));
        assertNull(stale.up(view));
    }

    @Test public void strictL3FlickThresholdAndOriginalHitOrigin() {
        ClassicGesture gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        assertNotNull(gesture);
        assertFalse(gesture.mayHold());
        gesture.move(200, 20);
        assertNull(gesture.up(view)); // At equality, no flick.
        gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        gesture.move(199, 20); // Releases outside the original FLICK region.
        ClassicGesture.Hit hit = gesture.up(view);
        assertNotNull(hit);
        assertEquals(ClassicHitAreas.FLICK, hit.kind);
        assertEquals(300f, hit.x, 0f);
        assertEquals(20f, hit.y, 0f);
        assertNull(gesture.up(view));
    }

    @Test public void workspaceCancelOrWindowReplacementCannotDeliverOldFlick() {
        ClassicGesture gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        gesture.move(150, 20);
        gesture.cancel();
        assertNull(gesture.up(view));

        gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        gesture.move(150, 20);
        view.lost();
        view.present(frame(), () -> true);
        assertNull(gesture.up(view)); // Same resume object, different EGL window.

        gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        gesture.move(150, 20);
        ClassicGesture.Hit ready = gesture.up(view);
        assertNotNull(ready);
        assertTrue(ready.live(view));
        view.lost();
        view.present(frame(), () -> true);
        assertFalse(ready.live(view)); // Covers delayed tap dispatch too.
    }

    @Test public void tapAndHoldStayWithinSlopAndFirstHitRegionOwnsAnOverlap() {
        ClassicGesture gesture = ClassicGesture.begin(view, 190, 20, SLOP);
        assertTrue(gesture.mayHold());
        gesture.move(196, 20);
        ClassicGesture.Hit tap = gesture.up(view);
        assertNotNull(tap);
        assertEquals(ClassicHitAreas.TAP, tap.kind);
        assertEquals(196f, tap.x, 0f);
        gesture = ClassicGesture.begin(view, 190, 20, SLOP);
        gesture.move(302, 20);
        assertFalse(gesture.mayHold());
        assertNull(gesture.up(view)); // Overlapping later FLICK is not a fallback.
        assertNull(ClassicGesture.begin(view, Float.NaN, 20, SLOP));
        assertNull(ClassicGesture.begin(view, 400, 20, SLOP));
    }

    @Test public void flickRequiresAMoveAndCanceledHoldCannotTurnIntoATap() {
        ClassicGesture gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        assertNull(gesture.up(view).action(view)); // A tap ticket cannot hit this flick-only point.
        gesture = ClassicGesture.begin(view, 170, 20, SLOP);
        assertTrue(gesture.mayHold());
        gesture.cancel();
        assertNull(gesture.up(view));
    }
    @Test public void confirmedTapUsesLastDownOrMoveAndConfirmationPoseNotRelease() {
        ClassicGesture downOnly = ClassicGesture.begin(view, 120, 20, SLOP);
        ClassicGesture.Hit first = downOnly.up(view);
        assertNotNull(first);
        assertEquals(120f, first.x, 0f);
        assertEquals(20f, first.y, 0f);

        ClassicGesture moved = ClassicGesture.begin(view, 120, 20, SLOP);
        moved.move(124, 22);
        // The release does not contribute a point, and the pose is still live when confirmed.
        ClassicGesture.Hit tap = moved.up(view);
        assertNotNull(tap);
        assertEquals(124f, tap.x, 0f);
        assertEquals(22f, tap.y, 0f);
        view.present(singleHit(ClassicHitAreas.TAP, "tap_confirmed", 0.615f, 0.63f), live);
        assertEquals("tap_confirmed", tap.action(view)); // DOWN would miss this region.
    }

    @Test public void crossingUsesMovingPoseAndFreezesTheActionBeforeRelease() {
        view.present(singleHit(ClassicHitAreas.TAP, "tap_only_at_down", 1.4f, 1.6f), live);
        ClassicGesture gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        assertNotNull(gesture); // No FLICK match on DOWN is required.
        view.present(singleHit(ClassicHitAreas.FLICK, "flick_on_crossing", 1.4f, 1.6f), live);
        gesture.move(199, 20);
        view.present(singleHit(ClassicHitAreas.FLICK, "flick_after_crossing", 1.4f, 1.6f), live);
        gesture.move(160, 20);
        ClassicGesture.Hit flick = gesture.up(view);
        assertNotNull(flick);
        assertEquals("flick_on_crossing", flick.action(view));
        view.present(singleHit(ClassicHitAreas.TAP, "tap_after_up", 1.4f, 1.6f), live);
        assertEquals("flick_on_crossing", flick.action(view)); // No pose rehit on UP or dispatch.
    }

    @Test public void untouchedWorkspacePointMayBecomeFlickableButFirstCrossingMissIsFinal() {
        view.present(singleHit(ClassicHitAreas.FLICK, "off_origin", 0, 0.2f), live);
        ClassicGesture unhitAtDown = ClassicGesture.begin(view, 300, 20, SLOP);
        assertNotNull(unhitAtDown);
        assertFalse(unhitAtDown.mayHold()); // Does not turn blank-space presses into character editing.
        view.present(singleHit(ClassicHitAreas.FLICK, "arrived", 1.4f, 1.6f), live);
        unhitAtDown.move(199, 20);
        assertEquals("arrived", unhitAtDown.up(view).action(view));

        ClassicGesture missedFirstCrossing = ClassicGesture.begin(view, 300, 20, SLOP);
        view.present(singleHit(ClassicHitAreas.FLICK, "left", 0, 0.2f), live);
        missedFirstCrossing.move(199, 20);
        view.present(singleHit(ClassicHitAreas.FLICK, "arrived_later", 1.4f, 1.6f), live);
        missedFirstCrossing.move(150, 20);
        assertNull(missedFirstCrossing.up(view));
    }

    private static ClassicFrame singleHit(int kind, String action, float left, float right) {
        ClassicHitAreas hits = new ClassicHitAreas(java.util.Collections.singletonList(
                ClassicHitAreas.Region.fromVertices(kind, action, 2, 2,
                        new float[] {left, 0, right, 2})));
        return new ClassicFrame(hits, new float[] {
                1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, -1, 1, 0, 1}, 400, 400);
    }


    @Test public void gazeCannotTrackAnEndedOrRecreatedWindowStroke() {
        ClassicGesture cancelled = ClassicGesture.begin(view, 190, 20, SLOP);
        assertTrue(cancelled.canTrackPose(view));
        cancelled.cancel();
        assertFalse(cancelled.canTrackPose(view));
        ClassicGesture released = ClassicGesture.begin(view, 190, 20, SLOP);
        released.up(view);
        assertFalse(released.canTrackPose(view));
        ClassicGesture old = ClassicGesture.begin(view, 190, 20, SLOP);
        view.lost();
        view.present(frame(), () -> true);
        assertFalse(old.canTrackPose(view));
        assertTrue(ClassicGesture.begin(view, 190, 20, SLOP).canTrackPose(view));
    }
}
