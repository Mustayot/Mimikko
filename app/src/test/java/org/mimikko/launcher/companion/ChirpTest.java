package org.mimikko.launcher.companion;

import static org.junit.Assert.assertArrayEquals;
import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertTrue;

import org.junit.Test;

public final class ChirpTest {
    @Test public void producesOneRepeatableNonClippingCueWithSilentEndpoints() {
        short[] pcm = Chirp.samples();
        assertArrayEquals(pcm, Chirp.samples());
        assertEquals(180, 1000 * pcm.length / Chirp.RATE);
        assertEquals(0, pcm[0]);
        assertEquals(0, pcm[pcm.length - 1]);
        int peak = 0;
        for (short sample : pcm) peak = Math.max(peak, Math.abs(sample));
        assertTrue(peak > 5000 && peak <= 5200);
    }
}
