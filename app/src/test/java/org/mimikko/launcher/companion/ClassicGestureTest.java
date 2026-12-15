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

    @Test public void strictL3FlickThresholdAndOriginalHitOrigin() {
        ClassicGesture gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        assertNotNull(gesture);
        assertFalse(gesture.mayHold());
        gesture.move(200, 20);
        assertNull(gesture.up(view, 200, 20)); // At equality, no flick.
        gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        gesture.move(199, 20); // Releases outside the original FLICK region.
        ClassicGesture.Hit hit = gesture.up(view, 190, 20);
        assertNotNull(hit);
        assertEquals(ClassicHitAreas.FLICK, hit.kind);
        assertEquals(300f, hit.x, 0f);
        assertEquals(20f, hit.y, 0f);
        assertNull(gesture.up(view, 190, 20));
    }

    @Test public void workspaceCancelOrWindowReplacementCannotDeliverOldFlick() {
        ClassicGesture gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        gesture.move(150, 20);
        gesture.cancel();
        assertNull(gesture.up(view, 150, 20));

        gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        gesture.move(150, 20);
        view.lost();
        view.present(frame(), () -> true);
        assertNull(gesture.up(view, 150, 20)); // Same resume object, different EGL window.

        gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        gesture.move(150, 20);
        ClassicGesture.Hit ready = gesture.up(view, 150, 20);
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
        ClassicGesture.Hit tap = gesture.up(view, 196, 20);
        assertNotNull(tap);
        assertEquals(ClassicHitAreas.TAP, tap.kind);
        assertEquals(196f, tap.x, 0f);
        gesture = ClassicGesture.begin(view, 190, 20, SLOP);
        gesture.move(302, 20);
        assertFalse(gesture.mayHold());
        assertNull(gesture.up(view, 190, 20)); // Overlapping later FLICK is not a fallback.
        assertNull(ClassicGesture.begin(view, Float.NaN, 20, SLOP));
        assertNull(ClassicGesture.begin(view, 400, 20, SLOP));
    }

    @Test public void flickRequiresAMoveAndCanceledHoldCannotTurnIntoATap() {
        ClassicGesture gesture = ClassicGesture.begin(view, 300, 20, SLOP);
        assertNull(gesture.up(view, 150, 20)); // L3 did not evaluate touch-ended for flick.
        gesture = ClassicGesture.begin(view, 170, 20, SLOP);
        assertTrue(gesture.mayHold());
        gesture.cancel();
        assertNull(gesture.up(view, 171, 20));
    }
}
