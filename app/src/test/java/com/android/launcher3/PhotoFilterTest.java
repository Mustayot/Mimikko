package com.android.launcher3;

import static org.junit.Assert.*;
import org.junit.Test;

public class PhotoFilterTest {
    @Test public void monochromeWarmAndAlpha() {
        assertEquals(0x7f4c4c4c, PhotoFilter.apply(0x7fff0000, false));
        assertEquals(0x80ffffeb, PhotoFilter.apply(0x80ffffff, true));
        assertEquals(0xff180000, PhotoFilter.apply(0xff000000, true));
    }

    @Test public void sampleIsBoundedBeforeDecode() {
        assertEquals(1, PhotoFilter.sample(1024, 768));
        assertEquals(4, PhotoFilter.sample(3072, 4096));
        assertThrows(IllegalArgumentException.class, () -> PhotoFilter.sample(0, 100));
        assertThrows(IllegalArgumentException.class, () -> PhotoFilter.sample(9000, 9000));
        assertThrows(IllegalArgumentException.class, () -> PhotoFilter.sample(Integer.MAX_VALUE, 1));
    }
}
