package com.android.launcher3;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public final class HomeTintTest {
    @Test public void defaultsAndMalformedPrefsDoNotBlackOutHome() {
        for (HomeTint tint : new HomeTint[] {new HomeTint(0, .5f, 0),
                new HomeTint(-1, Float.NaN, -1), new HomeTint(4, 1.01f, Float.POSITIVE_INFINITY)}) {
            assertEquals(0, tint.mode);
            assertEquals(0x33ffac25, tint.color());
            assertEquals(0, tint.mask());
        }
    }

    @Test public void wrongTypesDoNotDisableOtherControls() {
        HomeTint tint = HomeTint.from(2, "wrong", 1f);
        assertEquals(0x33333541, tint.color());
        assertEquals(0xcc000000, tint.mask());
        HomeTint empty = HomeTint.from(null, null, null);
        assertEquals(0x33ffac25, empty.color());
        assertEquals(0, empty.mask());
    }

    @Test public void palettesAndAlphaStagesAreIndependent() {
        int[] colors = {0xffac25, 0x90ea89, 0x333541, 0xabdbff};
        int[] accents = {0xffffa03b, 0xff21d399, 0xff0c2851, 0xff7ebdff};
        for (int i = 0; i < colors.length; i++) {
            assertEquals(accents[i], HomeTint.accent(i));
            HomeTint off = new HomeTint(i, 0, 0);
            assertEquals(colors[i], off.color());
            assertEquals(0, off.mask());
            HomeTint full = new HomeTint(i, 1, 1);
            assertEquals(0x66000000 | colors[i], full.color());
            assertEquals(0xcc000000, full.mask());
            HomeTint partial = new HomeTint(i, .25f, .75f);
            assertEquals(0x19000000 | colors[i], partial.color());
            assertEquals(0x99000000, partial.mask());
        }
    }

    @Test public void sliderReadsTruncateButNeverRequantizeStoredValues() {
        // L3 aV(jV(53)) displays 52 after reopen. Rendering still uses 0.53f.
        float raw = HomeTint.fraction(53);
        assertEquals(52, HomeTint.progress(raw));
        HomeTint tint = new HomeTint(2, raw, raw);
        assertEquals(0x36333541, tint.color());
        assertEquals(0x6c000000, tint.mask());
        assertEquals(0, HomeTint.progress(HomeTint.fraction(0)));
        assertEquals(100, HomeTint.progress(HomeTint.fraction(100)));
    }
}
