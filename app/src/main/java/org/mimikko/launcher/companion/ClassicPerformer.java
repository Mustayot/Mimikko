package org.mimikko.launcher.companion;

import java.time.LocalTime;
import java.util.Objects;
import java.util.function.BooleanSupplier;
import java.util.function.Supplier;

/** UI-thread owner for one prepared variant. No control of the launcher's visibility gates. */
final class ClassicPerformer implements ClassicSession.Backend {
    /** One resume interval. Only the graphics owner publishes, in display order. */
    static final class Presentation {
        private volatile ClassicFrame frame;

        boolean acceptsTap(float x, float y) {
            ClassicFrame visible = frame;
            return visible != null && visible.actionAt(ClassicHitAreas.TAP, x, y) != null;
        }

        // Publish null immediately on loss, resize or when the model is not touchable.
        void present(ClassicFrame current) { frame = current; }
    }

    /** A prepared surface consumes these commands on its own graphics thread. */
    interface Surface {
        void resume(Presentation presentation);
        void pause();
        void release();
        void idle();
        void lip(String key, long start);
        void body(String key, int fadeIn, int fadeOut, long start);
    }

    interface Speaker {
        void play(String key, long start, int duration);
        void stop();
        void release();
    }

    private final ClassicActions actions;
    private final ClassicActionTiming timing;
    private final ClassicSession.Timer clock;
    private final Supplier<LocalTime> localTime;
    private final BooleanSupplier muted;
    private final BooleanSupplier touchVoice;
    private final Surface surface;
    private final Speaker speaker;
    private ClassicSession session;
    private Presentation presentation;
    private Runnable nextIdle;
    private long start;
    private int duration;

    ClassicPerformer(ClassicActions actions, ClassicActionTiming timing, ClassicSession.Timer clock,
            Supplier<LocalTime> localTime, BooleanSupplier muted, BooleanSupplier touchVoice,
            Surface surface, Speaker speaker) {
        this.actions = Objects.requireNonNull(actions);
        this.timing = Objects.requireNonNull(timing);
        this.clock = Objects.requireNonNull(clock);
        this.localTime = Objects.requireNonNull(localTime);
        this.muted = Objects.requireNonNull(muted);
        this.touchVoice = Objects.requireNonNull(touchVoice);
        this.surface = Objects.requireNonNull(surface);
        this.speaker = Objects.requireNonNull(speaker);
    }

    void bind(ClassicSession session) {
        if (this.session != null) throw new IllegalStateException("Already bound");
        this.session = Objects.requireNonNull(session);
    }

    boolean hit(Presentation source, int gesture, float x, float y) {
        if (source == null || source != presentation) return false;
        ClassicFrame frame = source.frame;
        return frame != null && request(frame.actionAt(gesture, x, y));
    }

    boolean request(String action) {
        if (presentation == null || action == null || action.isEmpty()) return false;
        LocalTime now = localTime.get();
        boolean sleeping = ClassicActionTiming.sleeping(now);
        boolean tap = action.contains("tap_");
        if (sleeping && !action.contains("sleep") && (tap || "awake".equals(action))) {
            timing.noteWakeRequest(clock.now());
        }
        return submit(action, now, sleeping, !muted.getAsBoolean() && (!tap || touchVoice.getAsBoolean()));
    }

    private boolean submit(String action, LocalTime now, boolean sleeping, boolean audible) {
        return session.submitAction(0, actions, action, sleeping, timing.timeCode(now), audible);
    }

    @Override public void resume() {
        presentation = new Presentation();
        surface.resume(presentation);
    }

    // Session callbacks are not reentrant. A successful intervening order invalidates this request.
    @Override public void idle() {
        cancelIdle();
        nextIdle = new Runnable() {
            @Override public void run() {
                if (nextIdle != this || presentation == null) return;
                nextIdle = null;
                try {
                    LocalTime now = localTime.get();
                    String name = timing.idleAction(now, clock.now());
                    if (!submit(name, now, false, !muted.getAsBoolean()) && presentation != null) {
                        speaker.stop();
                        surface.idle();
                    }
                } catch (RuntimeException failure) {
                    session.release();
                }
            }
        };
        if (!clock.schedule(nextIdle, 0)) throw new IllegalStateException("Cannot schedule idle");
    }

    private void cancelIdle() {
        if (nextIdle != null) clock.cancel(nextIdle);
        nextIdle = null;
    }

    @Override public void begin(long elapsedMillis, int duration) {
        cancelIdle();
        speaker.stop();
        start = elapsedMillis;
        this.duration = duration;
    }

    @Override public void voice(String key) { speaker.play(key, start, duration); }

    @Override public void lip(String key, int fadeIn, int fadeOut) { surface.lip(key, start); }

    @Override public void body(String key, int fadeIn, int fadeOut) {
        surface.body(key, fadeIn, fadeOut, start);
    }

    @Override public void pause() {
        presentation = null;
        cancelIdle();
        speaker.stop();
        surface.pause();
    }

    @Override public void release() {
        presentation = null;
        cancelIdle();
        try {
            speaker.release();
        } finally {
            surface.release();
        }
    }
}
