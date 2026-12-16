package com.android.launcher3;

import static org.junit.Assert.*;

import java.util.Random;

import org.junit.Test;

public final class SquareCropTest {
    private static final double EPS = 1e-5;

    @Test public void initialCropCentersAndCapsWithoutUpscaling() {
        SquareCrop crop = new SquareCrop(1024, 400);
        assertEquals(200, crop.outputSize());
        assertEquals(400, crop.span, EPS);
        assertEquals(512, crop.x, EPS);
        assertEquals(200, crop.y, EPS);
        assertEquals(60, new SquareCrop(60, 90).outputSize());
        assertEquals(1, new SquareCrop(1024, 1).turn(45).outputSize());
    }

    @Test public void panAndTurnDoNotMutateTheStartingSelection() {
        SquareCrop start = new SquareCrop(8, 4);
        SquareCrop left = start.change(0, 0, 2, 0, 1, 0);
        assertEquals(2, left.x, EPS);
        assertEquals(4, start.x, EPS);
        SquareCrop turn = left.turn(90);
        assertArrayEquals(new float[]{0, -1, 4, 1, 0, 0, 0, 0, 1},
                turn.projection(4, 2, 2), .0001f);
        assertArrayEquals(start.projection(4, 2, 2),
                start.turn(-90).turn(90).projection(4, 2, 2), .0001f);
    }

    @Test public void pinchKeepsTheAnchoredSourcePointAndMovesWithItsMidpoint() {
        SquareCrop start = new SquareCrop(400, 400);
        SquareCrop changed = start.change(.1, -.1, .2, .1, 2, 90);
        assertEquals(200, changed.span, EPS);
        float[] m = changed.projection(200, 100, 100);
        assertEquals(140, m[0] * 240 + m[1] * 160 + m[2], .0001);
        assertEquals(120, m[3] * 240 + m[4] * 160 + m[5], .0001);
        assertSame(start, start.change(0, 0, 0, 0, 0, 0));
        assertSame(start, start.change(0, 0, 0, Double.NaN, 1, 0));
    }

    @Test public void doubleTapAndControlStepFollowTheSourceScaleRange() {
        SquareCrop c = new SquareCrop(500, 500);
        assertEquals(500 / Math.pow(10, .2), c.doubleTap(0, 0).span, EPS);
        assertEquals(500 / 1.9, c.zoom(1).span, EPS);
        assertEquals(500, c.zoom(1).zoom(-1).span, EPS);
        for (int i = 0; i < 12; i++) c = c.zoom(1);
        assertEquals(50, c.span, EPS);
        assertEquals(50, c.outputSize());
    }

    @Test public void everyFrameCornerRemainsInsideEvenForPanoramasAndArbitraryAngles() {
        Random r = new Random(304);
        for (int[] size : new int[][] {{1024, 1}, {10, 300}, {800, 800}, {400, 812}, {983, 425}}) {
            SquareCrop crop = new SquareCrop(size[0], size[1]);
            for (int i = 0; i < 2000; i++) {
                crop = crop.change(r.nextDouble() - .5, r.nextDouble() - .5,
                        r.nextDouble() - .5, r.nextDouble() - .5,
                        .1 + r.nextDouble() * 2, r.nextDouble() * 360 - 180);
                assertTrue(crop.outputSize() >= 1 && crop.outputSize() <= 200);
                float[] m = crop.projection(200, 100, 100);
                double det = m[0] * m[4] - m[1] * m[3];
                for (int x = 0; x <= 200; x += 200) {
                    for (int y = 0; y <= 200; y += 200) {
                        double u = x - m[2], v = y - m[5];
                        double sx = (m[4] * u - m[1] * v) / det;
                        double sy = (m[0] * v - m[3] * u) / det;
                        assertTrue(sx >= -.001 && sx <= size[0] + .001);
                        assertTrue(sy >= -.001 && sy <= size[1] + .001);
                    }
                }
            }
        }
    }

    @Test public void reorderingStationaryAndMovingContactsPreservesDirectedRotation() {
        SquareCrop start = new SquareCrop(600, 400);
        SquareCrop.Drag drag = new SquareCrop.Drag();
        assertSame(start, drag.move(start, 19, -.1, 0, 3, .1, 0));
        SquareCrop still = drag.move(start, 3, .1, 0, 19, -.1, 0);
        assertArrayEquals(start.projection(200, 100, 100), still.projection(200, 100, 100), 0);
        SquareCrop moved = drag.move(still, 19, .1, -.3, 3, .1, .3);
        SquareCrop expected = start.change(0, 0, .1, 0, 3, 90);
        assertArrayEquals(expected.projection(133, 66, 66), moved.projection(133, 66, 66), .0001f);
    }

    @Test public void replacementAndResetRebaseEvenWithTheSameNumberOfContacts() {
        SquareCrop start = new SquareCrop(800, 400);
        SquareCrop.Drag drag = new SquareCrop.Drag();
        drag.move(start, 7, -.1, 0);
        assertSame(start, drag.move(start, 9, .4, 0));
        assertEquals(440, drag.move(start, 9, .3, 0).x, EPS);
        assertSame(start, drag.move(start, 9, 0, 0, 3, .3, .3));
        assertSame(start, drag.move(start, 9, .2, .3, 7, .1, .1));
        drag.reset();
        assertSame(start, drag.move(start, 7, 0, .4, 9, 0, .5));
        assertSame(start, drag.move(start, 7, 0, .4));
        drag.reset();
        assertSame(start, drag.move(start, 7, .1, .1));
    }

    @Test public void screenCropUsesFullAspectNotSquareOrDialogBounds() {
        SquareCrop c = SquareCrop.screen(800, 600, 1080, 2400);
        assertEquals(600, c.span, EPS);
        assertEquals(270, c.outputWidth(640));
        assertEquals(600, c.outputHeight(640));
        SquareCrop p = c.change(0, 0, -2, 0, 1, 0);
        assertEquals(665, p.x, EPS);
        assertEquals(400, c.x, EPS);
        assertEquals(300, p.y, EPS);
        assertEquals(640, SquareCrop.screen(1024, 1024, 2400, 1080).outputWidth(640));
        assertEquals(288, SquareCrop.screen(1024, 1024, 2400, 1080).outputHeight(640));
        assertEquals(200, new SquareCrop(800, 600).outputSize());
    }

    @Test public void screenCropRemainsCoveredAtAnyAngleAndInBothOrientations() {
        Random r = new Random(202);
        for (int[] frame : new int[][] {{1080, 2400}, {1920, 1080}, {1024, 1024}}) {
            SquareCrop c = SquareCrop.screen(913, 601, frame[0], frame[1]);
            for (int i = 0; i < 1000; i++) {
                c = c.change(.2, -.1, r.nextDouble() - .5, r.nextDouble() - .5,
                        .35 + r.nextDouble() * 1.4, r.nextDouble() * 360 - 180);
                int w = c.outputWidth(640), h = c.outputHeight(640);
                assertTrue(w > 0 && h > 0 && Math.max(w, h) <= 640);
                // The short edge rounds once, to the nearest pixel at the emitted long edge.
                if (w >= h) assertEquals((double) w * frame[1] / frame[0], h, .500001);
                else assertEquals((double) h * frame[0] / frame[1], w, .500001);
                float[] m = c.outputProjection(640);
                double det = m[0] * m[4] - m[1] * m[3];
                for (int x : new int[]{0, w}) for (int y : new int[]{0, h}) {
                    double u = ((x - m[2]) * m[4] - (y - m[5]) * m[1]) / det;
                    double v = ((y - m[5]) * m[0] - (x - m[2]) * m[3]) / det;
                    assertTrue(u > -.001 && u < 913.001 && v > -.001 && v < 601.001);
                }
            }
        }
    }
}
