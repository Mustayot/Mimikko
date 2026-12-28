package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.util.Collections;

import org.junit.Test;

public final class ClassicPositionTest {
    private static final float EPS = .00001f;
    private final ClassicGaze.View start = new ClassicGaze.View(1, 1, 0, 0);

    @Test public void firstPairMoveSeedsSeparationAndMovesUseOnlyCommonTravel() {
        ClassicPosition p = new ClassicPosition(start, 500, 1000, false);
        assertSame(start, p.move(100, 120, 200, 120));
        ClassicGaze.View next = p.move(115, 140, 235, 140);
        assertEquals((float) Math.pow(1.2, .75), next.scaleX, EPS);
        assertEquals(.06f, next.offsetX, EPS);
        assertEquals(-.08f, next.offsetY, EPS);
        ClassicGaze.View wider = p.move(105, 140, 245, 140);
        assertEquals((float) Math.pow(1.4, .75), wider.scaleY, EPS);
        assertEquals(next.offsetX * wider.scaleX / next.scaleX, wider.offsetX, EPS);
        assertEquals(next.offsetY * wider.scaleX / next.scaleX, wider.offsetY, EPS);
    }

    @Test public void boundsBothAxesAndDegenerateIntervals() {
        ClassicPosition p = new ClassicPosition(start, 500, 1000, false);
        p.move(40, 30, 60, 30);
        assertEquals(2.2f, p.move(0, 30, 460, 30).scaleX, EPS);
        assertEquals(.6f, p.move(30, 30, 30, 30).scaleX, EPS);
        ClassicGaze.View seed = p.move(20, 30, 40, 30);
        assertEquals(0, seed.offsetX, EPS);
        ClassicGaze.View v = p.move(2000, 2000, 2020, 2000);
        assertEquals(3.8f, v.offsetX, EPS);
        assertEquals(-2.8f, v.offsetY, EPS);
        v = p.move(-3000, -3000, -2980, -3000);
        assertEquals(-3.8f, v.offsetX, EPS);
        assertEquals(2.8f, v.offsetY, EPS);
        assertNull(p.move(2, Float.NaN, 3, 4));
        assertNull(p.move(Float.MAX_VALUE, 0, -Float.MAX_VALUE, 0));
        assertFalse(ClassicPosition.movable(new ClassicGaze.View(1, 2, 0, 0)));
        assertFalse(ClassicPosition.movable(new ClassicGaze.View(1, 1, 9, 0)));
        assertFalse(ClassicPosition.movable(null));
    }

    @Test public void foregroundClampsTheFirstPairMoveWithoutChangingHomeSeeding() {
        ClassicGaze.View previous = new ClassicGaze.View(.6f, .6f, 0, 3.2f);
        ClassicPosition home = new ClassicPosition(previous, 100, 240, false);
        assertSame(previous, home.move(40, 35, 60, 35));

        ClassicPosition foreground = new ClassicPosition(previous, 100, 240, true);
        ClassicGaze.View current = foreground.move(40, 35, 60, 35);
        assertEquals(.6f, current.scaleX, EPS);
        assertEquals(0f, current.offsetX, EPS);
        assertEquals(2.4f, current.offsetY, EPS);
        assertSame(current, foreground.move(40, 35, 60, 35));
    }

    @Test public void replaceOriginalViewNotModelOrProjectionAndHitAtNewPosition() {
        ClassicGaze.View old = new ClassicGaze.View(2, 2, .7f, .5f);
        ClassicGaze.View next = new ClassicGaze.View(1, 1, -.25f, -.25f);
        float[] pinned = {0, .2f, 0, 0, -.2f, 0, 0, 0, 0, 0, 1, 0, .7f, .5f, 0, 1};
        float[] display = pinned.clone();
        ClassicPosition.apply(display, old, old);
        assertArrayEquals(pinned, display, 0);
        ClassicPosition.apply(display, old, next);
        assertArrayEquals(new float[]{0, .1f, 0, 0, -.1f, 0, 0, 0, 0, 0, 1, 0,
                -.25f, -.25f, 0, 1}, display, EPS);
        ClassicHitAreas areas = new ClassicHitAreas(Collections.singletonList(
                ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, "face", 100, 100,
                        new float[] {1, 2, 1.5f, 2.5f})));
        ClassicFrame before = new ClassicFrame(areas, pinned, 200, 200);
        ClassicFrame after = new ClassicFrame(areas, display, 200, 200);
        assertEquals("face", before.actionAt(ClassicHitAreas.TAP, 125, 25));
        assertNull(after.actionAt(ClassicHitAreas.TAP, 125, 25));
        assertEquals("face", after.actionAt(ClassicHitAreas.TAP, 52, 112));
        assertNull(before.actionAt(ClassicHitAreas.TAP, 52, 112));
    }
}
