package org.mimikko.launcher.companion;

import org.junit.Test;

import static org.junit.Assert.*;

public final class ClassicPowerTest {
    @Test public void coldAndReopenedStickyStateNeverSynthesizeVoice() {
        ClassicPower initial = new ClassicPower();
        assertNull(initial.sample(1, 100, 100, true));
        assertNull(initial.sample(1, 100, 100, true));
        assertNull(initial.sample(1, 100, 100, false));
        assertEquals(ClassicPower.Action.CHARGED, initial.sample(0, 80, 100, false));

        ClassicPower returned = new ClassicPower();
        assertNull(returned.sample(0, 15, 100, true)); // Do not replay an off-Home unplug.
        assertNull(returned.sample(0, 14, 100, false));
        assertNull(returned.sample(1, 15, 100, false)); // Only the real connect event emits.
        assertEquals(ClassicPower.Action.CHARGING, returned.connected());
        assertNull(returned.connected());
    }

    @Test public void onlyAnUnplugChecksInclusiveLevelBoundaries() {
        ClassicPower d = new ClassicPower();
        assertNull(d.sample(0, 20, 100, false));
        assertEquals(ClassicPower.Action.CHARGING, d.connected()); // Connected can arrive before BATTERY_CHANGED.
        assertNull(d.sample(1, 20, 100, false));
        assertNull(d.sample(2, 79, 100, false)); // Power-source change is not unplugging.
        assertNull(d.sample(0, 79, 100, false));

        assertNull(d.sample(1, 21, 100, false));
        assertEquals(ClassicPower.Action.CHARGING, d.connected()); // Or after BATTERY_CHANGED.
        assertNull(d.sample(0, 21, 100, false));
        assertEquals(ClassicPower.Action.CHARGING, d.connected());
        assertNull(d.sample(1, 20, 100, false));
        assertEquals(ClassicPower.Action.LOW_POWER, d.sample(0, 20, 100, false));
        assertNull(d.sample(0, 19, 100, false));

        assertEquals(ClassicPower.Action.CHARGING, d.connected());
        assertNull(d.sample(1, 79, 100, false));
        assertEquals(ClassicPower.Action.CHARGED, d.sample(0, 80, 100, false));
    }

    @Test public void invalidSamplesNeverCreateLaterPercentageEvents() {
        ClassicPower detector = new ClassicPower();
        assertNull(detector.sample(1, 80, 100, true));
        assertNull(detector.sample(-1, 95, 100, false));
        assertNull(detector.sample(0, 95, 0, false)); // Valid unplug, invalid charge reading.
        assertNull(detector.sample(0, 95, 100, false)); // Cannot replay that lost edge.
        assertEquals(ClassicPower.Action.CHARGING, detector.connected());
        assertNull(detector.sample(1, 1, 100, false));
        assertNull(detector.sample(0, -1, 100, false));
        assertNull(detector.sample(0, 10, 100, false));
    }
    @Test public void authoritativeZeroClearsDedupeWithoutFabricatingAnUnplugReaction() {
        ClassicPower detector = new ClassicPower();
        assertNull(detector.sample(0, 95, 100, true));
        assertEquals(ClassicPower.Action.CHARGING, detector.connected());
        assertNull(detector.sample(0, 95, 100, true)); // Sticky repeat cannot clear the episode.
        assertNull(detector.connected());
        assertNull(detector.sample(0, 95, 100, false)); // Omitted plugged sample: no charged reaction.
        assertEquals(ClassicPower.Action.CHARGING, detector.connected());
        assertNull(detector.connected());
    }

    @Test public void disconnectClosesOnlyDedupeAndPreservesTheNextAuthoritativeLevel() {
        ClassicPower detector = new ClassicPower();
        assertNull(detector.sample(0, 90, 100, true));
        assertEquals(ClassicPower.Action.CHARGING, detector.connected());
        detector.disconnected(); // A disconnect with no prior positive battery sample is silent.
        assertEquals(ClassicPower.Action.CHARGING, detector.connected());
        assertNull(detector.sample(1, 90, 100, false));
        detector.disconnected();
        assertEquals(ClassicPower.Action.CHARGED, detector.sample(0, 90, 100, false));
        assertNull(detector.sample(0, 90, 100, false)); // Do not repeat the threshold effect.
        assertEquals(ClassicPower.Action.CHARGING, detector.connected());
    }

}
