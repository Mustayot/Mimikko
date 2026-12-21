package org.mimikko.launcher.companion;

import java.time.LocalTime;
import java.util.Objects;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.BiConsumer;
import java.util.function.Predicate;
import java.util.function.Supplier;

/** UI-thread owner for one prepared variant. No control of the launcher's visibility gates. */
final class ClassicPerformer implements ClassicSession.Backend {
    /** One resume interval. The graphics owner publishes swaps from the current window on UI. */
    static final class Presentation {
        private final BiConsumer<Presentation, Boolean> windowChanged;
        private Supplier<ClassicFrame> hitFrame;
        private volatile BooleanSupplier window;

        Presentation(BiConsumer<Presentation, Boolean> windowChanged) {
            this.windowChanged = windowChanged;
        }

        boolean acceptsTap(float x, float y) {
            return accepts(ClassicHitAreas.TAP, x, y);
        }

        boolean accepts(int gesture, float x, float y) { return actionAt(gesture, x, y) != null; }

        boolean canTrack(float x, float y) {
            ClassicFrame frame = currentHitFrame();
            return frame != null && frame.contains(x, y);
        }

        String actionAt(int gesture, float x, float y) {
            ClassicFrame frame = currentHitFrame();
            return frame == null ? null : frame.actionAt(gesture, x, y);
        }

        // The foreground accessibility action shares the exact ordinary window/pose.
        ClassicFrame currentHitFrame() {
            return visible() && hitFrame != null ? hitFrame.get() : null;
        }

        void present(ClassicFrame current, BooleanSupplier live) {
            presentWindow(live, () -> current);
        }

        void presentWindow(BooleanSupplier live, Supplier<ClassicFrame> pose) {
            hitFrame = pose;
            if (window == live) return;
            window = live;
            windowChanged.accept(this, true);
        }

        boolean visible() {
            BooleanSupplier live = window;
            return live != null && live.getAsBoolean();
        }

        /** This lease is safe to query on the media looper, without accessing a View. */
        BooleanSupplier lease() {
            BooleanSupplier live = window;
            return () -> live != null && window == live && live.getAsBoolean();
        }

        void lost() {
            hitFrame = null;
            if (window == null) return;
            window = null;
            windowChanged.accept(this, false);
        }
    }

    /** A prepared surface consumes these commands on its own graphics thread. */
    interface Surface {
        void resume(Presentation presentation);
        void pause();
        void release();
        void idle();
        void lip(String key, long start, int duration);
        void body(String key, int fadeIn, int fadeOut, long start, int duration);
    }

    enum VoiceSource { REGULAR, TOUCH, SHAKE, BATTERY, NETWORK, APP_LAUNCH }

    interface Speaker {
        void play(String key, long start, int duration, VoiceSource source, BooleanSupplier currentWindow);
        default void play(Speech line, BooleanSupplier currentWindow) {
            play(line.key, line.start, line.duration, line.source, currentWindow);
        }
        void stop();
        void release();
    }

    private final ClassicActions actions;
    private final ClassicActionTiming timing;
    private final ClassicSession.Timer clock;
    private final Supplier<LocalTime> localTime;
    private final BooleanSupplier canPresent;
    private final Predicate<VoiceSource> voiceAllowed;
    private final Surface surface;
    private final Speaker speaker;
    private ClassicSession session;
    private Consumer<BooleanSupplier> onWindowPresented = ignored -> {};
    private BooleanSupplier idleReady = () -> true;
    private Presentation presentation;
    private Runnable nextIdle;
    private boolean idleDue;
    private long start;
    private int duration;
    private VoiceSource voiceSource = VoiceSource.REGULAR;
    private Speech currentVoice;

    ClassicPerformer(ClassicActions actions, ClassicActionTiming timing, ClassicSession.Timer clock,
            Supplier<LocalTime> localTime, BooleanSupplier canPresent, Predicate<VoiceSource> voiceAllowed,
            Surface surface, Speaker speaker) {
        this.actions = Objects.requireNonNull(actions);
        this.timing = Objects.requireNonNull(timing);
        this.clock = Objects.requireNonNull(clock);
        this.localTime = Objects.requireNonNull(localTime);
        this.canPresent = Objects.requireNonNull(canPresent);
        this.voiceAllowed = Objects.requireNonNull(voiceAllowed);
        this.surface = Objects.requireNonNull(surface);
        this.speaker = Objects.requireNonNull(speaker);
    }

    void bind(ClassicSession session) {
        if (this.session != null) throw new IllegalStateException("Already bound");
        this.session = Objects.requireNonNull(session);
    }

    void onWindowPresented(Consumer<BooleanSupplier> callback) {
        onWindowPresented = Objects.requireNonNull(callback);
    }

    // The original Home return gets the first action opportunity on its owned texture update.
    void waitForIdleUntil(BooleanSupplier frameReady) { idleReady = Objects.requireNonNull(frameReady); }

    @Override public boolean canDispatch() {
        return presentation != null && presentation.visible() && canPresent.getAsBoolean();
    }

    boolean hit(Presentation source, int gesture, float x, float y) {
        if (source == null || source != presentation || !canDispatch()) return false;
        return request(source.actionAt(gesture, x, y));
    }

    boolean hit(ClassicGesture.Hit input) {
        return canDispatch() && request(input.action(presentation));
    }

    boolean request(String action) {
        if (!canDispatch() || action == null || action.isEmpty()) return false;
        LocalTime now = localTime.get();
        boolean sleeping = ClassicActionTiming.sleeping(now);
        boolean touch = action.contains("tap_");
        if (sleeping && !action.contains("sleep") && (touch || "awake".equals(action))) {
            timing.noteWakeRequest(clock.now());
        }
        return submit(action, now, sleeping, touch ? VoiceSource.TOUCH : VoiceSource.REGULAR);
    }

    // Appearance.axu compares the outfit ID, not the color or translated label.
    boolean outfitChanged(ClassicAppearance previous, ClassicAppearance selected) {
        return previous.servant.equals(selected.servant) && !previous.skin.equals(selected.skin)
                && request("dressup");
    }

    boolean shake() {
        if (!canDispatch()) return false;
        LocalTime now = localTime.get();
        return submit("shake", now, ClassicActionTiming.sleeping(now), VoiceSource.SHAKE);
    }

    boolean power(ClassicPower.Action action) {
        if (!canDispatch()) return false;
        LocalTime now = localTime.get();
        return submit(action.machineName, now, ClassicActionTiming.sleeping(now), VoiceSource.BATTERY);
    }

    boolean appLaunch(String packageName) {
        if (!canDispatch() || packageName == null || packageName.isEmpty()) return false;
        LocalTime now = localTime.get();
        return submit(packageName, now, ClassicActionTiming.sleeping(now), VoiceSource.APP_LAUNCH);
    }

    boolean connectivity(ClassicConnectivity.Action action) {
        if (!canDispatch()) return false;
        LocalTime now = localTime.get();
        return submit(action.machineName, now, ClassicActionTiming.sleeping(now), VoiceSource.NETWORK);
    }

    private boolean submit(String action, LocalTime now, boolean sleeping, VoiceSource source) {
        // Only a synchronously admitted new order copies this origin to its speech command.
        voiceSource = source;
        return session.submitAction(0, actions, action, sleeping, timing.timeCode(now), allowsVoice(source));
    }

    void voicePolicyChanged() {
        if (currentVoice != null && !allowsVoice(currentVoice.source)) {
            currentVoice = null;
            speaker.stop();
        }
    }

    private boolean allowsVoice(VoiceSource source) { return voiceAllowed.test(source); }

    @Override public void resume() {
        presentation = new Presentation(this::windowChanged);
        surface.resume(presentation);
    }

    private void windowChanged(Presentation source, boolean visible) {
        if (presentation != source) return;
        try {
            if (!visible) {
                cancelIdle();
                speaker.stop();
            } else {
                Speech interrupted = currentVoice;
                onWindowPresented.accept(source.lease());
                if (!canDispatch()) return;
                if (idleDue) {
                    scheduleIdle();
                } else if (interrupted != null && currentVoice == interrupted) {
                    // Re-seek an interrupted order, never one just issued by the acceptance callback.
                    speak(interrupted);
                }
            }
        } catch (RuntimeException failure) {
            session.release();
        }
    }

    // Session callbacks are not reentrant. A successful intervening order invalidates this request.
    @Override public void idle() {
        currentVoice = null;
        idleDue = true;
        if (canDispatch()) scheduleIdle();
    }

    void refreshPresentation() {
        if (!idleDue || !canDispatch()) return;
        try {
            scheduleIdle();
        } catch (RuntimeException failure) {
            session.release();
        }
    }

    private void scheduleIdle() {
        if (nextIdle != null || !idleReady.getAsBoolean()) return;
        nextIdle = new Runnable() {
            @Override public void run() {
                if (nextIdle != this) return;
                nextIdle = null;
                if (!canDispatch() || !idleReady.getAsBoolean()) return;
                idleDue = false;
                try {
                    LocalTime now = localTime.get();
                    String name = timing.idleAction(now, clock.now());
                    if (!submit(name, now, false, VoiceSource.REGULAR) && canDispatch()) {
                        speaker.stop();
                        surface.idle();
                    }
                } catch (RuntimeException failure) {
                    session.release();
                }
            }
        };
        if (!clock.schedule(nextIdle, 0)) {
            nextIdle = null;
            throw new IllegalStateException("Cannot schedule idle");
        }
    }

    private void cancelIdle() {
        if (nextIdle != null) clock.cancel(nextIdle);
        nextIdle = null;
    }

    @Override public void begin(long elapsedMillis, int duration) {
        cancelIdle();
        idleDue = false;
        currentVoice = null;
        speaker.stop();
        start = elapsedMillis;
        this.duration = duration;
    }

    // One admitted order, not an asset key: the same recording can start again on a fresh order.
    static final class Speech {
        private volatile boolean retired;

        boolean retired() { return retired; }
        void retire() { retired = true; }

        final String key;
        final long start;
        final int duration;
        final VoiceSource source;

        Speech(String key, long start, int duration, VoiceSource source) {
            this.key = key;
            this.start = start;
            this.duration = duration;
            this.source = source;
        }
    }

    @Override public void voice(String key) {
        currentVoice = new Speech(key, start, duration, voiceSource);
        speak(currentVoice);
    }

    private void speak(Speech speech) {
        if (!speech.retired() && canDispatch() && clock.now() - speech.start < speech.duration
                && allowsVoice(speech.source)) {
            speaker.play(speech, presentation.lease());
        }
    }

    @Override public void lip(String key, int fadeIn, int fadeOut) {
        surface.lip(key, start, duration);
    }

    @Override public void body(String key, int fadeIn, int fadeOut) {
        surface.body(key, fadeIn, fadeOut, start, duration);
    }

    @Override public void pause() {
        presentation = null;
        idleDue = false;
        currentVoice = null;
        cancelIdle();
        speaker.stop();
        surface.pause();
    }

    @Override public void release() {
        presentation = null;
        idleDue = false;
        currentVoice = null;
        cancelIdle();
        try {
            speaker.release();
        } finally {
            surface.release();
        }
    }
}
