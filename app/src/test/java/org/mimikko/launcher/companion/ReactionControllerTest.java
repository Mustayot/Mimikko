package org.mimikko.launcher.companion;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertSame;
import static org.junit.Assert.assertTrue;
import static org.mimikko.launcher.companion.ReactionController.Gesture.FLICK;
import static org.mimikko.launcher.companion.ReactionController.Gesture.TAP;
import static org.mimikko.launcher.companion.ReactionController.Hit.BODY;
import static org.mimikko.launcher.companion.ReactionController.Hit.HEAD;
import static org.mimikko.launcher.companion.ReactionController.Hit.MISS;
import static org.mimikko.launcher.companion.ReactionController.Voice.CHIRP;
import static org.mimikko.launcher.companion.ReactionController.Voice.NONE;

import org.junit.Test;
import org.mimikko.launcher.companion.ReactionController.Command;
import org.mimikko.launcher.companion.ReactionController.Lips;
import org.mimikko.launcher.companion.ReactionController.Motion;
import org.mimikko.launcher.companion.ReactionController.Voice;

public final class ReactionControllerTest {
    private long now;
    private int choices;
    private int starts;
    private int stops;
    private boolean fail;
    private final FigureTouch touch = new FigureTouch(8, 120, 500);
    private final ReactionController controller = new ReactionController(
            () -> now, count -> choices++ % count, new ReactionController.Audio() {
                @Override public boolean play(Voice voice) {
                    assertEquals(CHIRP, voice);
                    starts++;
                    return !fail;
                }

                @Override public void stop() {
                    stops++;
                }
            });

    private void finish(Command command) {
        now += command.motion.durationMs;
        assertNull(controller.frame().command);
        assertEquals(0f, controller.frame().movement, 0f);
        assertFalse(controller.frame().mouthOpen);
    }

    @Test public void translatedAndScaledHitUsesCurrentBodyPose() {
        FigurePose pose = new FigurePose();
        assertEquals(MISS, pose.hit(0, 0));
        pose.update(600, 440, controller.frame());
        assertEquals(HEAD, pose.hit(300, 152));
        assertEquals(BODY, pose.hit(300, 290));
        assertEquals(MISS, pose.hit(190, 152));
        assertFalse(touch.down(MISS, 190, 152, 0));
        assertNull(touch.up(300, 152, 80, controller, true));
        assertTrue(touch.down(pose.hit(300, 152), 300, 152, 100));
        Command hop = touch.up(365, 152, 180, controller, true);
        assertEquals(Motion.HOP, hop.motion);
        now = hop.motion.durationMs / 2;
        assertEquals(MISS, pose.hit(300, 50));
        pose.update(600, 440, controller.frame());
        assertEquals(HEAD, pose.hit(300, 50));
        assertEquals(1, starts);
        finish(hop);
    }

    @Test public void tapStartsOneCommandWithIndependentMouthAndBody() {
        assertTrue(touch.down(HEAD, 20, 10, 0));
        Command tap = touch.up(25, 10, 50, controller, true);
        assertNull(touch.up(25, 10, 50, controller, true));
        assertEquals(Motion.BOB, tap.motion);
        assertEquals(CHIRP, tap.voice);
        assertEquals(Lips.TWEET, tap.lips);
        assertEquals(1, tap.motion.priority);
        assertEquals(80, tap.motion.fadeInMs);
        assertEquals(120, tap.motion.fadeOutMs);
        assertEquals(540, tap.motion.durationMs);
        assertFalse(controller.frame().mouthOpen);
        now = 100;
        assertTrue(controller.frame().mouthOpen);
        now = 170;
        assertFalse(controller.frame().mouthOpen);
        assertTrue(controller.frame().movement > 0);
        now = 539;
        assertSame(tap, controller.frame().command);
        now++;
        assertNull(controller.frame().command);
        assertEquals(1, starts);
        assertEquals(1, stops);
    }

    @Test public void canceledLongSlowOrReturnedDragDoesNotBecomeTap() {
        touch.down(HEAD, 0, 0, 0);
        touch.cancel();
        assertNull(touch.up(0, 0, 50, controller, true));
        touch.down(HEAD, 0, 0, 0);
        assertNull(touch.up(0, 0, 500, controller, true));
        touch.down(HEAD, 0, 0, 0);
        assertNull(touch.up(30, 0, 400, controller, true));
        touch.down(HEAD, 0, 0, 0);
        touch.move(100, 0);
        assertNull(touch.up(0, 0, 100, controller, true));
        assertNull(controller.frame().command);
        assertEquals(0, starts);
    }

    @Test public void interruptedBodyCannotCompleteNewGeneration() {
        Command first = controller.react(HEAD, TAP, true);
        now++;
        Command second = controller.react(BODY, FLICK, true);
        assertEquals(Motion.HOP, second.motion);
        assertEquals(CHIRP, second.voice);
        assertTrue(second.generation > first.generation);
        assertEquals(2, starts);
        assertEquals(1, stops);
        controller.complete(first.generation);
        assertNull(controller.react(HEAD, TAP, true));
        assertSame(second, controller.frame().command);
        controller.complete(second.generation);
        controller.complete(second.generation);
        assertEquals(2, stops);
        assertNull(controller.frame().command);
    }

    @Test public void equalRapidTapDoesNotConsumeChoiceOrReplayAudio() {
        Command first = controller.react(HEAD, TAP, true);
        assertNull(controller.react(HEAD, TAP, true));
        assertEquals(1, starts);
        assertEquals(1, choices);
        now = first.motion.durationMs;
        Command next = controller.react(HEAD, TAP, true);
        assertEquals(Motion.TILT, next.motion);
        assertEquals(2, starts);
        finish(next);
    }

    @Test public void sleepHasNoFlickCategoryAndTapWakes() {
        Command sleep = controller.react(BODY, TAP, true);
        assertEquals(Motion.SLEEP, sleep.motion);
        assertEquals(NONE, sleep.voice);
        assertEquals(Lips.CLOSED, sleep.lips);
        assertNull(controller.react(HEAD, FLICK, true));
        assertSame(sleep, controller.frame().command);
        finish(sleep);
        assertTrue(controller.frame().sleeping);
        assertNull(controller.react(MISS, TAP, true));
        assertNull(controller.react(BODY, FLICK, true));
        assertEquals(0, starts);
        Command wake = controller.react(HEAD, TAP, true);
        assertEquals(Motion.WAKE, wake.motion);
        assertEquals(CHIRP, wake.voice);
        finish(wake);
        assertFalse(controller.frame().sleeping);
    }

    @Test public void missingTrackAndUnavailableOutputRecoverSilently() {
        Command silent = controller.react(HEAD, TAP, false);
        assertEquals(NONE, silent.voice);
        assertEquals(Motion.BOB, silent.motion);
        assertEquals(0, starts);
        finish(silent);
        fail = true;
        Command failed = controller.react(HEAD, TAP, true);
        assertEquals(CHIRP, failed.voice);
        finish(failed);
        assertEquals(1, starts);
        assertEquals(0, stops);
        fail = false;
        finish(controller.react(HEAD, TAP, true));
        assertEquals(2, starts);
        assertEquals(1, stops);
    }

    @Test public void muteImmediatelySilencesWithoutReplay() {
        Command command = controller.react(HEAD, TAP, true);
        controller.setMuted(true);
        now = 50;
        assertTrue(controller.frame().mouthOpen);
        controller.setMuted(false);
        assertSame(command, controller.frame().command);
        assertEquals(1, starts);
        assertEquals(1, stops);
        finish(command);
        controller.setMuted(true);
        Command muted = controller.react(HEAD, TAP, true);
        assertEquals(NONE, muted.voice);
        finish(muted);
        assertEquals(1, starts);
    }

    @Test public void touchVoiceOnlyAffectsFutureTapAudioAndSurvivesMasterToggle() {
        Command started = controller.react(HEAD, TAP, true);
        controller.setTouchVoiceEnabled(false);
        assertEquals(0, stops);
        finish(started);

        Command silent = controller.react(HEAD, TAP, true);
        assertEquals(NONE, silent.voice);
        assertEquals(Lips.TWEET, silent.lips);
        assertEquals(1, starts);
        now += 40;
        assertTrue(controller.frame().mouthOpen);
        finish(silent);

        controller.setMuted(true);
        controller.setMuted(false);
        finish(controller.react(HEAD, TAP, true));
        assertEquals(1, starts);
        finish(controller.react(HEAD, FLICK, true));
        assertEquals(2, starts);
        controller.setTouchVoiceEnabled(true);
        finish(controller.react(HEAD, TAP, true));
        assertEquals(3, starts);
    }

    @Test public void resumeNeverReplaysAndDisposalIsTerminal() {
        Command first = controller.react(HEAD, TAP, true);
        controller.pause();
        assertNull(controller.react(BODY, TAP, true));
        controller.resume();
        assertNull(controller.frame().command);
        assertEquals(1, starts);
        assertEquals(1, stops);
        Command second = controller.react(HEAD, TAP, true);
        controller.complete(first.generation);
        assertSame(second, controller.frame().command);
        controller.dispose();
        controller.resume();
        assertNull(controller.react(HEAD, TAP, true));
        assertNull(controller.frame().command);
        assertEquals(2, starts);
        assertEquals(2, stops);
    }
}
