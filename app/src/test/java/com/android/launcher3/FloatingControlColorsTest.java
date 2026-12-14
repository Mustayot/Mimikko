package com.android.launcher3;

import org.junit.Test;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

public class FloatingControlColorsTest {
    private static final int[] L3_COLORS = {
            0xff313737, 0xffd33931, 0xfff63f3b, 0xfff7657c, 0xffff7547, 0xffff883a,
            0xffffc40e, 0xffcbeb26, 0xff68c917, 0xff14c895, 0xff389ee9, 0xff5179f2,
            0xff7a67ff, 0xffaf71ec, 0xffe571ec, 0xfff99db4, 0xfffe76c8
    };

    @Test public void exactSeventeenColorsInLegacyOrder() {
        assertEquals(L3_COLORS.length, FloatingControlColors.count());
        for (int i = 0; i < L3_COLORS.length; i++) {
            assertEquals(L3_COLORS[i], FloatingControlColors.at(i));
            assertEquals(i, FloatingControlColors.indexOf(L3_COLORS[i]));
            assertEquals(L3_COLORS[i], FloatingControlColors.normalize(L3_COLORS[i]));
        }
        assertEquals(0xff313737, FloatingControlColors.DEFAULT);
    }

    @Test public void unknownOrMaskedColorsAreNotLegitimateSelections() {
        for (int color : new int[]{0x00313737, 0x66313737, 0xff313738, -1, 0}) {
            assertEquals(-1, FloatingControlColors.indexOf(color));
            assertEquals(0xff313737, FloatingControlColors.normalize(color));
        }
    }

    @Test public void layerColorsPreserveAlphaAndLegacyPackedSubtraction() {
        for (int tint : L3_COLORS) {
            assertEquals((tint & 0xffffff) | 0xcc000000,
                    FloatingControlColors.frame(tint));
            assertEquals(tint - 0x141e00, FloatingControlColors.center(tint));
        }
        assertEquals(0xff1d1937, FloatingControlColors.center(0xff313737));
    }

    @Test public void maintainedTextRemainsReadableAgainstEveryCenterColor() {
        boolean black = false;
        boolean white = false;
        for (int tint : L3_COLORS) {
            int foreground = FloatingControlColors.text(tint);
            double bg = luminance(FloatingControlColors.center(tint));
            if (foreground == 0xff000000) {
                black = true;
                assertTrue((bg + .05) / .05 >= 4.5);
            } else {
                white = true;
                assertEquals(0xffffffff, foreground);
                assertTrue(1.05 / (bg + .05) >= 4.5);
            }
        }
        assertTrue(black && white);
    }

    private static double luminance(int c) {
        return 0.2126 * linear((c >>> 16) & 255) + 0.7152 * linear((c >>> 8) & 255)
                + 0.0722 * linear(c & 255);
    }

    private static double linear(int n) {
        double f = n / 255.0;
        return f <= 0.04045 ? f / 12.92 : Math.pow((f + .055) / 1.055, 2.4);
    }
}
