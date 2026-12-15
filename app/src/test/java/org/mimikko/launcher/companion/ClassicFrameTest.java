package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.util.Collections;

import org.junit.Test;

public final class ClassicFrameTest {
    private static final int TAP = ClassicHitAreas.TAP;
    private final ClassicHitAreas areas = new ClassicHitAreas(Collections.singletonList(
            ClassicHitAreas.Region.fromVertices(TAP, "face", 100, 100,
                    new float[] {1, 2, 1.5f, 2.5f})));

    @Test public void rotationTranslationAndScaleUseFrozenProjectionOnANonSquareView() {
        // (1,2) -> (-0.5, 0.25) -> (50, 30) in a 200 x 80 Android view.
        float[] transform = {0, 0.5f, 0, 0, -0.5f, 0, 0, 0, 0, 0, 1, 0, 0.5f, -0.25f, 0, 1};
        ClassicFrame frame = new ClassicFrame(areas, transform, 200, 80);
        transform[4] = 0;
        assertEquals("face", frame.actionAt(TAP, 50, 30));
        assertEquals("face", frame.actionAt(TAP, 25, 20));
        assertNull(frame.actionAt(TAP, 50, 31));
        assertNull(frame.actionAt(TAP, 51, 30));
        assertNull(frame.actionAt(ClassicHitAreas.FLICK, 50, 30));
        assertNull(new ClassicFrame(areas, transform, 200, 80).actionAt(TAP, 50, 30));
    }

    @Test public void perspectiveDivideAndInvisiblePlanes() {
        // At (1,2) clip W = 2 and normalized coordinates are (0.5, 0.5).
        float[] transform = {1, 0, 0, 1, 0, 0.5f, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1};
        ClassicFrame frame = new ClassicFrame(areas, transform, 100, 100);
        assertEquals("face", frame.actionAt(TAP, 75, 25));
        assertNull(frame.actionAt(TAP, 100, 25));
        assertNull(frame.actionAt(TAP, 75, Float.NaN));
        transform[14] = 3;
        assertNull(new ClassicFrame(areas, transform, 100, 100).actionAt(TAP, 75, 25));
        transform[14] = 0;
        for (int i = 0; i < 16; i++) transform[i] *= -1;
        assertNull(new ClassicFrame(areas, transform, 100, 100).actionAt(TAP, 75, 25));
    }
}
