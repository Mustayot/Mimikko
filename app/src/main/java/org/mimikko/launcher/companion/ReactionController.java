package org.mimikko.launcher.companion;

import java.util.function.IntUnaryOperator;
import java.util.function.LongSupplier;

/** Main-thread local policy. Timings and priorities are fixture choices, not legacy constants. */
public final class ReactionController {
    public enum Hit { HEAD, BODY, MISS }
    public enum Gesture { TAP, FLICK }
    public enum Voice { CHIRP, HOOT, NONE }
    public enum Lips { TWEET, HOOT, CLOSED }

    /** A missing device or track is a silent result, never a reason to retry a cue. */
    public interface Audio {
        boolean play(Voice voice);
        void stop();
    }

    public enum Motion {
        BOB(1, 540, 80, 120),
        TILT(1, 540, 80, 120),
        HOP(2, 640, 90, 160),
        SLEEP(3, 600, 100, 140),
        WAKE(4, 700, 120, 160);

        public final int priority;
        public final int durationMs;
        public final int fadeInMs;
        public final int fadeOutMs;

        Motion(int priority, int durationMs, int fadeInMs, int fadeOutMs) {
            this.priority = priority;
            this.durationMs = durationMs;
            this.fadeInMs = fadeInMs;
            this.fadeOutMs = fadeOutMs;
        }
    }

    public static final class Command {
        public final Motion motion;
        public final Voice voice;
        public final Lips lips;
        public final long generation;
        private final long startMs;

        private Command(Motion motion, Voice voice, Lips lips, long generation, long startMs) {
            this.motion = motion;
            this.voice = voice;
            this.lips = lips;
            this.generation = generation;
            this.startMs = startMs;
        }
    }

    public static final class Frame {
        public final Command command;
        public final boolean sleeping;
        public final float movement;
        public final boolean mouthOpen;

        private Frame(Command command, boolean sleeping, long elapsed) {
            this.command = command;
            this.sleeping = sleeping;
            if (command == null) {
                movement = 0;
                mouthOpen = false;
                return;
            }
            Motion motion = command.motion;
            float phase = (float) elapsed / motion.durationMs;
            float fade = Math.min(1f, Math.min((float) elapsed / motion.fadeInMs,
                    (float) (motion.durationMs - elapsed) / motion.fadeOutMs));
            movement = fade * (float) Math.sin(Math.PI * phase);
            // Authored mouth track. No dependence on audio output, mute or motion completion.
            mouthOpen = command.lips == Lips.HOOT ? Hoot.mouthOpen(elapsed)
                    : command.lips == Lips.TWEET && elapsed >= 20 && elapsed < 170;
        }
    }

    private final LongSupplier clock;
    private final IntUnaryOperator choose;
    private final Audio audio;
    private Command current;
    private boolean sleeping;
    private boolean owl, hoot;
    private CompanionState.Progress progress;
    private boolean muted;
    private boolean touchVoiceEnabled = true;
    private boolean audible;
    private boolean paused;
    private boolean disposed;
    private long generation;

    public ReactionController(LongSupplier clock, IntUnaryOperator choose, Audio audio) {
        this.clock = clock;
        this.choose = choose;
        this.audio = audio;
    }

    void selectBird(boolean owl) {
        if (this.owl == owl) return;
        stop();
        sleeping = false;
        this.owl = owl;
        hoot = owl;
    }

    void selectCall(boolean hoot) { this.hoot = hoot; }

    void setProgress(CompanionState.Progress progress) {
        this.progress = progress;
    }

    /** Returns only a newly accepted command. A miss or unavailable category leaves playback alone. */
    public Command react(Hit hit, Gesture gesture, boolean hasTrack) {
        if (paused || disposed || hit == Hit.MISS) return null;
        long now = clock.getAsLong();
        expire(now);
        Motion next = select(hit, gesture);
        if (next == null || (current != null && next.priority <= current.motion.priority)) {
            return null;
        }
        stop();
        sleeping = next == Motion.SLEEP;
        Lips lips = sleeping ? Lips.CLOSED : (hoot ? Lips.HOOT : Lips.TWEET);
        boolean voiceAllowed = !muted && (gesture != Gesture.TAP || touchVoiceEnabled);
        Voice voice = !voiceAllowed || !hasTrack || sleeping
                ? Voice.NONE : (hoot ? Voice.HOOT : Voice.CHIRP);
        audible = voice != Voice.NONE && audio.play(voice);
        // Anchor motion at the attempted start, not before output setup or focus acquisition.
        current = new Command(next, voice, lips, ++generation, clock.getAsLong());
        return current;
    }

    private Motion select(Hit hit, Gesture gesture) {
        if (sleeping) return gesture == Gesture.TAP ? Motion.WAKE : null;
        if (gesture == Gesture.FLICK) return Motion.HOP;
        if (hit == Hit.BODY) return Motion.SLEEP;
        if (current != null) return null; // Never spend energy on an interrupted tap.
        if (progress != null) {
            if (progress.energy == 0) return Motion.SLEEP;
            if (progress.level() >= 2) {
                int choice = choose.applyAsInt(3);
                return choice == 0 ? Motion.HOP : choice == 1 ? Motion.BOB : Motion.TILT;
            }
        }
        return choose.applyAsInt(2) == 0 ? Motion.BOB : Motion.TILT;
    }

    public Frame frame() {
        long now = clock.getAsLong();
        expire(now);
        return new Frame(current, sleeping, current == null ? 0 : now - current.startMs);
    }

    private void expire(long now) {
        if (current != null && now - current.startMs >= current.motion.durationMs) {
            complete(current.generation);
        }
    }

    /** For a renderer's body-completion callback, never for a shorter sound or lip track. */
    public void complete(long token) {
        if (current != null && token == current.generation) stop();
    }

    void setTouchVoiceEnabled(boolean enabled) {
        // M123 gates future tap orders; the master mute owns active output.
        touchVoiceEnabled = enabled;
    }

    public void setMuted(boolean muted) {
        this.muted = muted;
        if (muted) silence();
    }

    public void pause() {
        paused = true;
        stop();
    }

    public void resume() {
        if (!disposed) paused = false;
    }

    public void dispose() {
        disposed = true;
        pause();
    }

    private void stop() {
        current = null;
        silence();
    }

    private void silence() {
        if (audible) audio.stop();
        audible = false;
    }
}
