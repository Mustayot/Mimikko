package org.mimikko.launcher.companion;

import static org.junit.Assert.*;
import static org.mimikko.launcher.companion.ReactionController.Gesture.TAP;
import static org.mimikko.launcher.companion.ReactionController.Hit.*;
import static org.mimikko.launcher.companion.ReactionController.Voice.*;

import org.junit.Test;
import org.mimikko.launcher.companion.ReactionController.Command;
import org.mimikko.launcher.companion.ReactionController.Voice;

public class HootTest {
    private long now;
    private int starts, stops;
    private Voice played;
    private final ReactionController controller = new ReactionController(() -> now, n -> 0,
            new ReactionController.Audio() {
                @Override public boolean play(Voice voice) {
                    starts++;
                    played = voice;
                    now += 65; // Simulate slow output setup.
                    return true;
                }
                @Override public void stop() { stops++; }
            });

    @Test public void twoVoicedNotesAndMouthClosuresFinishBeforeBody() {
        short[] pcm = Hoot.samples();
        assertEquals(420 * Chirp.RATE / 1000, pcm.length);
        assertArrayEquals(pcm, Hoot.samples());
        int first = 0, second = 0;
        for (int i = 0; i < pcm.length; i++) {
            int ms = i * 1000 / Chirp.RATE;
            int amplitude = Math.abs(pcm[i]);
            if (ms < 160) first = Math.max(amplitude, first);
            else if (ms < 210) assertEquals(0, amplitude);
            else second = Math.max(amplitude, second);
        }
        assertEquals(0, pcm[0]);
        assertEquals(0, pcm[pcm.length - 1]);
        assertTrue(first > 4200 && first < 5500);
        assertTrue(second > 4200 && second < 5500);
        controller.selectBird(true);
        Command owl = controller.react(HEAD, TAP, true);
        assertEquals(HOOT, played);
        assertEquals(HOOT, owl.voice);
        long start = now;
        for (int ms = 0; ms < owl.motion.durationMs; ms++) {
            now = start + ms;
            ReactionController.Frame frame = controller.frame();
            assertSame(owl, frame.command);
            assertEquals((ms >= 15 && ms < 145) || (ms >= 225 && ms < 405), frame.mouthOpen);
        }
        now++;
        assertNull(controller.frame().command);
        assertEquals(1, starts);
        assertEquals(1, stops);
    }

    @Test public void mutedAndMissingOwlKeepSecondMouthWindow() {
        controller.selectBird(true);
        controller.setMuted(true);
        assertEquals(NONE, controller.react(HEAD, TAP, true).voice);
        now += 280;
        assertTrue(controller.frame().mouthOpen);
        controller.setMuted(false);
        now += 300;
        assertEquals(NONE, controller.react(HEAD, TAP, false).voice);
        now += 280;
        assertTrue(controller.frame().mouthOpen);
        assertEquals(0, starts);
    }

    @Test public void switchingBirdsClearsPlaybackAndSleepNotLaterGenerations() {
        Command chick = controller.react(HEAD, TAP, true);
        controller.selectBird(true);
        assertEquals(1, stops);
        assertNull(controller.frame().command);
        Command owl = controller.react(HEAD, TAP, true);
        controller.complete(chick.generation);
        assertSame(owl, controller.frame().command);
        controller.selectBird(true);
        assertSame(owl, controller.frame().command);
        assertEquals(NONE, controller.react(BODY, TAP, true).voice);
        assertTrue(controller.frame().sleeping);
        controller.selectBird(false);
        assertFalse(controller.frame().sleeping);
        assertEquals(CHIRP, controller.react(HEAD, TAP, true).voice);
    }
}
