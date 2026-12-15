package org.mimikko.launcher.companion;

import org.junit.Test;

import static org.junit.Assert.*;

public final class ClassicGazeTest {
    @Test public void viewportUsesWidthOnBothAxesAndInvertsViewWithoutModelTransform() {
        ClassicGaze gaze = new ClassicGaze(new ClassicGaze.View(2, 3, .25f, -.5f));
        gaze.point(75, 25, 100, 200);
        gaze.update(100);
        assertEquals(0f, gaze.x(), 0f);
        assertEquals(0f, gaze.y(), 0f);
        gaze.update(133);
        assertEquals(0.00485114f, gaze.x(), .00001f);
        assertEquals(0.03880909f, gaze.y(), .00001f);
        for (int i = 1; i < 100; i++) gaze.update(133 + i * 33);
        assertEquals(.125f, gaze.x(), .001f);
        assertEquals(1f, gaze.y(), .001f);
    }

    @Test public void releaseEasesBackAndRetiredWindowCanStartNeutral() {
        ClassicGaze.View view = new ClassicGaze.View(1, 1, 0, 0);
        ClassicGaze gaze = new ClassicGaze(view);
        gaze.point(75, 50, 100, 100);
        gaze.update(100);
        for (int i = 1; i <= 25; i++) gaze.update(100 + i * 33);
        assertEquals(.5f, gaze.x(), .001f);
        assertEquals(2f, gaze.y(), .001f);
        gaze.center();
        gaze.update(958);
        assertTrue(gaze.x() > 0 && gaze.x() < .5f);
        for (int i = 1; i < 40; i++) gaze.update(958 + i * 33);
        assertEquals(0f, gaze.x(), .001f);
        ClassicGaze nextWindow = new ClassicGaze(view);
        nextWindow.update(3000);
        assertEquals(0f, nextWindow.x(), 0f);
    }

    @Test public void nonFiniteInputReturnsToCenterWithoutPoisoningTheModel() {
        ClassicGaze gaze = new ClassicGaze(new ClassicGaze.View(1, 1, 0, 0));
        gaze.point(Float.NaN, 3, 100, 100);
        gaze.update(100);
        gaze.update(133);
        assertEquals(0f, gaze.x(), 0f);
        assertEquals(0f, gaze.y(), 0f);
    }
}
