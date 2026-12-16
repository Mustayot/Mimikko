package org.mimikko.launcher.companion;

import org.junit.Test;

import static org.junit.Assert.*;

public final class ClassicShakeTest {
    private static final float G = 9.80665f;

    @Test public void eachFreshMagneticSamplePairsWithTheLatestAccelerationOnce() {
        ClassicShake detector = new ClassicShake();
        detector.acceleration(8 * G, 0, 0, 0);
        detector.acceleration(-8 * G, 0, 0, 0);
        assertFalse(detector.consume()); // No magnetic sample to pair yet.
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
        detector.acceleration(-7 * G, 0, 0, 0);
        detector.magnetic(1, 2, 3, 0);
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

    @Test public void tiltFollowsThePairedDisplayAxisWithoutTriggeringAnAction() {
        for (int rotation = 0; rotation < 4; rotation++) {
            ClassicShake input = new ClassicShake();
            input.acceleration(.25f * G, -.50f * G, 0, rotation);
            assertEquals(0f, input.tilt.degrees(100), 0f); // Waiting for magnetic.
            input.magnetic(2, 3, 4, rotation);
            float x = new float[]{-.25f, -.5f, .25f, .5f}[rotation];
            assertEquals(Math.copySign(.04f * .192f * 90f, x),
                    input.tilt.degrees(116), .00001f);
            for (int i = 2; i < 100; i++) input.tilt.degrees(100 + 16L * i);
            assertEquals(x * 90, input.tilt.degrees(1700), .0001f);
            assertFalse(input.consume());
        }
    }

    @Test public void tiltLimitsPerDrawThenSmoothsByElapsedTimeEvenAfterAGap() {
        ClassicShake input = new ClassicShake();
        input.magnetic(0, 1, 2, 0);
        input.acceleration(-G, 0, 0, 0);
        assertEquals(1.8f, input.tilt.degrees(10), .00001f);
        // The limiter advances once per draw even on a repeated clock tick.
        assertEquals(1.8f, input.tilt.degrees(10), .00001f);
        assertEquals(6.3f, input.tilt.degrees(110), .00001f); // .5 * (.02 + .12)
        input.acceleration(G, 0, 0, 0);
        input.magnetic(0, 1, 2, 0);
        assertEquals(6.75f, input.tilt.degrees(160), .00001f);
        input.magnetic(Float.NaN, 1, 2, 0);
        input.acceleration(-G, 0, 0, 0);
        assertEquals(5.175f, input.tilt.degrees(210), .00001f);
    }

    @Test public void consumedShakeDoesNotResetPoseAndRetiredWindowCannotLeakIt() {
        ClassicShake input = new ClassicShake();
        input.magnetic(1, 2, 3, 0);
        input.acceleration(8 * G, 0, 0, 0);
        assertTrue(input.consume());
        assertEquals(-1.8f, input.tilt.degrees(100), .00001f);
        assertFalse(input.consume());
        assertEquals(-4.5f, input.tilt.degrees(200), .00001f);
        input.tilt.retire();
        input.magnetic(1, 2, 3, 2);
        assertEquals(0f, input.tilt.degrees(300), 0f);
        assertEquals(0f, new ClassicShake().tilt.degrees(300), 0f);
    }
}
