package org.mimikko.launcher;

import org.junit.Test;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

public final class GuideTouchGeometryTest {
    @Test public void navigationRetryAndNameReach48WithoutChangingVisualBounds() {
        for (int visibleDp : new int[]{25, 36}) {
            for (float density : new float[]{1f, 1.5f, 2.625f, 3f}) {
                int min = Math.round(48 * density);
                int visible = Math.round(visibleDp * density);
                int pad = GuideTouchGeometry.edgePadding(min, visible);
                int actual = visible + 2 * pad;
                assertTrue(actual >= min);
                assertTrue(actual - min <= 1);
                assertEquals(visible, actual - 2 * pad);
                if (visibleDp == 36 && density == 1f) assertEquals(6, pad);
            }
        }
    }

    @Test public void asymmetricTargetInsetsDoNotMoveTheVisibleGroupOrItsHeading() {
        int visibleGroup = 3 * 29 + 2 * 15;
        int outer = GuideTouchGeometry.selectorOutsidePadding(48, 29, 15, 15);
        for (int viewport = 150; viewport < 900; viewport++) {
            int title = 20;
            int visualGap = 15;
            assertEquals(GuideForm.controlTop(viewport, visibleGroup, title, visualGap),
                    GuideForm.controlTop(viewport, visibleGroup + 2 * outer, title,
                            visualGap - outer) + outer);
        }
    }

    @Test public void paddedRadioTargetsMeetWithoutOverlappingOrChangingVisibleGaps() {
        checkGroup(3, 15);
        checkGroup(2, 10);
    }

    private static void checkGroup(int count, int gapDp) {
        for (float density : new float[]{1f, 1.5f, 2.625f, 3f}) {
            int visible = Math.round(29 * density);
            int gap = Math.round(gapDp * density);
            int titleGap = Math.round(15 * density);
            int min = Math.round(48 * density);
            int outer = GuideTouchGeometry.selectorOutsidePadding(min, visible, gap, titleGap);
            int touchTop = 0;
            int previousVisualBottom = -1;
            for (int i = 0; i < count; i++) {
                int before = GuideTouchGeometry.selectorTop(i, gap, outer);
                int after = GuideTouchGeometry.selectorBottom(i, count, gap, outer);
                int visualTop = touchTop + before;
                if (i > 0) assertEquals(gap, visualTop - previousVisualBottom);
                int height = before + visible + after;
                if (i == 0 || i == count - 1) assertTrue(height >= min - 1);
                else assertEquals(visible + gap, height);
                previousVisualBottom = visualTop + visible;
                touchTop += height;
            }
            assertTrue(outer <= titleGap);
            assertEquals(2 * outer + count * visible + (count - 1) * gap, touchTop);
        }
    }
}
