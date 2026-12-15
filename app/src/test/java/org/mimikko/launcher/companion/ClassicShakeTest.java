package org.mimikko.launcher.companion;

import org.junit.Test;

import static org.junit.Assert.*;

public final class ClassicShakeTest {
    private static final float G = 9.80665f;

    @Test public void eachFreshMagneticSamplePairsWithTheLatestAccelerationOnce() {
        ClassicShake detector = new ClassicShake();
        detector.acceleration(8 * G, 0, 0, 0);
        detector.acceleration(-8 * G, 0, 0, 0);
        assertFalse(detector.consume()); // No magnetometer permission to pair yet.
        detector.magnetic(1, 2, 3, 0);
        assertTrue(detector.consume());
        assertFalse(detector.consume());
        detector.acceleration(8 * G, 0, 0, 0);
        assertFalse(detector.consume());
        detector.magnetic(1, 2, 3, 0);
        assertTrue(detector.consume());
    }

    @Test public void strictTwoThresholdAndScoreResetKeepsAxisHistory() {
        ClassicShake detector = new ClassicShake();
        detector.magnetic(1, 2, 3, 0);
        detector.acceleration(G * (2f / .3f), 0, 0, 0);
        assertFalse(detector.consume()); // Exactly two is not a shake.
        detector.magnetic(1, 2, 3, 0);
        detector.acceleration(-7 * G, 0, 0, 0);
        assertTrue(detector.consume());
        detector.magnetic(1, 2, 3, 0); // Same prior axis sample: no manufactured pulse.
        assertFalse(detector.consume());
    }

    @Test public void stationaryGravityAcrossRotationAndNonFiniteSamplesDoNotTrigger() {
        ClassicShake detector = new ClassicShake();
        detector.acceleration(0, 0, G, 0);
        for (int rotation = 0; rotation <= 3; rotation++) {
            detector.magnetic(1, 2, 3, rotation);
            assertFalse(detector.consume());
        }
        detector.acceleration(Float.NaN, 20 * G, 0, 2);
        detector.magnetic(1, 2, 3, 2);
        assertFalse(detector.consume());
        detector.acceleration(20 * G, 0, 0, 2);
        detector.magnetic(Float.NaN, 2, 3, 2);
        assertFalse(detector.consume());
    }
}
