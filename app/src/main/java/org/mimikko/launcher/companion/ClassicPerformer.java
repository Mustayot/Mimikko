package org.mimikko.launcher.companion;

import java.time.LocalTime;
import java.util.Objects;
import java.util.function.BiConsumer;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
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

    interface OrderFrame {
        void shown(BooleanSupplier live, long swappedAt, long trackStart);
    }

    /** A prepared surface consumes these commands on its own graphics thread. */
    interface Surface {
        void resume(Presentation presentation);
        void pause();
        void release();
        void idle();
        void lip(String key, long start, int duration);
        void body(String key, int fadeIn, int fadeOut, long start, int duration);
        default void omitBody() {}
        default void useDrawOrders() {}
        default boolean queueOrder(ClassicSession.Order order, long start, boolean consumeAtDraw,
                OrderFrame drawn) { return false; }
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
    private boolean forcePackageRequest; // Synchronous selection only; retain no package name.
    private Speech currentVoice;
    // Only currentVoice can follow a replacement texture. A silent order may
    // leave an older recording playing on this same window until its own end.
    private Speech continuingVoice;
    private Runnable continuingEnd;
    private long nextOrder, heardOrder, pendingDrawOrder, pendingIdleOrder;
    private final long[] voicePolicy = new long[VoiceSource.values().length];

    // Navigation belongs to the already committed outfit visit, not to any
    // sound, track or order. Only a new accepted automatic cue may carry it.
    private OutfitReturn outfitReturn;

    private static final class OutfitReturn {
        final Presentation owner;
        final BooleanSupplier window;
        final Runnable navigation;
        ReturnTicket ticket;

        OutfitReturn(Presentation owner, Runnable navigation) {
            this.owner = owner;
            window = owner.lease();
            this.navigation = navigation;
        }
    }

    private static final class ReturnTicket {
        final OutfitReturn intent;
        final boolean automatic;
        long order;
        Runnable callback;

        ReturnTicket(OutfitReturn intent, boolean automatic) {
            this.intent = intent;
            this.automatic = automatic;
        }
    }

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

    /** UI-only owner check for paint continuity, not proof that a new window drew. */
    boolean ownsResize(Presentation expected) {
        return expected != null && presentation == expected && canPresent.getAsBoolean();
    }

    boolean hit(Presentation source, int gesture, float x, float y) {
        if (source == null || source != presentation || !canDispatch()) return false;
        return hitAction(source.actionAt(gesture, x, y));
    }

    boolean hit(ClassicGesture.Hit input) {
        return canDispatch() && hitAction(input.action(presentation));
    }

    private boolean hitAction(String action) {
        return request(action);
    }

    boolean request(String action) {
        return request(action, null);
    }

    private boolean request(String action, Runnable onNaturalEnd) {
        if (!canDispatch() || action == null || action.isEmpty()) return false;
        LocalTime now = localTime.get();
        boolean sleeping = ClassicActionTiming.sleeping(now);
        boolean touch = action.contains("tap_");
        if (sleeping && !action.contains("sleep") && (touch || "awake".equals(action))) {
            timing.noteWakeRequest(clock.now());
        }
        return submit(action, now, sleeping, touch ? VoiceSource.TOUCH : VoiceSource.REGULAR, onNaturalEnd);
    }

    boolean requestReturn(String action, LocalTime returnedAt) {
        return canDispatch() && action != null && !action.isEmpty()
                && submit(action, returnedAt, ClassicActionTiming.sleeping(returnedAt), VoiceSource.REGULAR);
    }

    // Appearance.axu compares the outfit ID, not the color or translated label.
    boolean outfitChanged(ClassicAppearance previous, ClassicAppearance selected) {
        return outfitChanged(previous, selected, null);
    }

    boolean outfitChanged(ClassicAppearance previous, ClassicAppearance selected, Runnable onNaturalEnd) {
        if (!canDispatch() || !previous.servant.equals(selected.servant) || previous.skin.equals(selected.skin)) {
            return false;
        }
        if (onNaturalEnd == null) return request("dressup");
        OutfitReturn intent = new OutfitReturn(presentation, onNaturalEnd);
        ReturnTicket ticket = returnTicket(intent, false);
        boolean admitted = request("dressup", ticket.callback);
        if (admitted && ownsOutfitReturn(intent) && session.ownsCompletion(ticket.callback)) {
            ticket.order = nextOrder;
            intent.ticket = ticket;
            outfitReturn = intent;
        }
        return admitted;
    }

    private boolean ownsOutfitReturn(OutfitReturn intent) {
        return intent != null && presentation == intent.owner && intent.window.getAsBoolean() && canDispatch();
    }

    private ReturnTicket returnTicket(OutfitReturn intent, boolean automatic) {
        ReturnTicket exact = new ReturnTicket(intent, automatic);
        exact.callback = () -> {
            OutfitReturn owned = exact.intent;
            if (outfitReturn != owned || owned.ticket != exact) return;
            outfitReturn = null;
            // A transferred return needs the new automatic order's own shown frame.
            // In particular an old consumption receipt or a non-draw fallback cannot prove it.
            if (ownsOutfitReturn(owned) && (!exact.automatic || heardOrder == exact.order)) {
                owned.navigation.run();
            }
        };
        return exact;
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
        return submit(action, now, sleeping, source, null);
    }

    private boolean submit(String action, LocalTime now, boolean sleeping, VoiceSource source, Runnable onNaturalEnd) {
        boolean audible = allowsVoice(source);
        // Only a synchronously admitted new order copies this origin to its speech command.
        voiceSource = source;
        boolean previous = forcePackageRequest;
        forcePackageRequest = source == VoiceSource.APP_LAUNCH && action.indexOf('.') > 0;
        try {
            OutfitReturn previousReturn = outfitReturn;
            if (previousReturn != null && (!ownsOutfitReturn(previousReturn)
                    || !session.ownsCompletion(previousReturn.ticket.callback))) {
                // An expired, canceled or replaced scheduler slot is not a pending navigation.
                if (outfitReturn == previousReturn) outfitReturn = null;
                previousReturn = null;
            }
            ReturnTicket successor = (source == VoiceSource.BATTERY || source == VoiceSource.NETWORK)
                    && ownsOutfitReturn(previousReturn)
                    && session.canInheritCompletion(previousReturn.ticket.callback)
                    ? returnTicket(previousReturn, true) : null;
            boolean admitted = session.submitAction(0, actions, action, sleeping, timing.timeCode(now), audible,
                    successor != null ? successor.callback : onNaturalEnd);
            if (admitted && outfitReturn == previousReturn) {
                if (successor != null && ownsOutfitReturn(previousReturn)
                        && session.ownsCompletion(successor.callback)
                        && (pendingIdleOrder == nextOrder || heardOrder == nextOrder)) {
                    successor.order = nextOrder;
                    previousReturn.ticket = successor;
                } else {
                    // Explicit accepted actions and non-draw successors cannot carry the return.
                    outfitReturn = null;
                    if (successor != null && session.ownsCompletion(successor.callback)) session.cancelCompletion();
                }
            }
            return admitted;
        } finally {
            forcePackageRequest = previous;
        }
    }

    void voicePolicyChanged() {
        for (VoiceSource source : VoiceSource.values()) {
            if (!allowsVoice(source)) voicePolicy[source.ordinal()]++;
        }
        Speech playing = currentVoice != null ? currentVoice : continuingVoice;
        if (playing != null && !allowsVoice(playing.source)) {
            currentVoice = null;
            clearContinuingVoice();
            speaker.stop();
        }
    }

    private boolean allowsVoice(VoiceSource source) { return voiceAllowed.test(source); }

    @Override public void resume() {
        outfitReturn = null;
        presentation = new Presentation(this::windowChanged);
        surface.resume(presentation);
    }

    private void windowChanged(Presentation source, boolean visible) {
        if (presentation != source) return;
        try {
            if (!visible) {
                outfitReturn = null;
                session.cancelCompletion();
                cancelIdle();
                clearContinuingVoice();
                speaker.stop();
            } else {
                if (outfitReturn != null && !ownsOutfitReturn(outfitReturn)) outfitReturn = null;
                Speech interrupted = currentVoice;
                onWindowPresented.accept(source.lease());
                if (!canDispatch()) return;
                if (idleDue) {
                    scheduleIdle();
                } else if (interrupted != null && currentVoice == interrupted && pendingDrawOrder == 0) {
                    // The replacement frame's pending action owns its cue. Re-seek only when
                    // this really is the same audible order without a queued successor.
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
        else outfitReturn = null;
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
                    voiceSource = VoiceSource.REGULAR;
                    if (!session.submitIdleAction(0, actions, name, timing.timeCode(now),
                            allowsVoice(VoiceSource.REGULAR)) && canDispatch()) {
                        // L3 filters a missing idle before it reaches the model. Its live
                        // body and mouth queues keep their own motion deadlines.
                        reconcileContinuingVoice();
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

    @Override public void dispatch(ClassicSession.Order order, boolean audible, long start) {
        Presentation owner = presentation;
        VoiceSource source = voiceSource;
        long number = ++nextOrder;
        int policy = source.ordinal();
        long allowed = voicePolicy[policy];
        Speech speech = audible ? new Speech(order.voice, start, order.duration, source) : null;
        // L3 ServantControllerService forces a dotted request only at its selected
        // category's priority 2. Other app orders use their own shown frame.
        // A silent launch affects continuing speech only after its successful draw.
        boolean forced = source == VoiceSource.APP_LAUNCH && forcePackageRequest && order.priority == 2;
        boolean immediate = forced && speech != null;
        // The ordinary manager consumes its one next-order slot inside draw. Its
        // native curves begin at their first sample, not this request's UI tick.
        // Keep the separate forced-package clocks and immediate sound opportunity.
        if (!surface.queueOrder(order, start, !forced, (live, swappedAt, trackStart) -> {
            if (immediate) return;
            // A successful old window can deliver after EGL replacement on this
            // same presentation. That proves consumption, not a new audio lease.
            if (presentation == owner && pendingIdleOrder == number) {
                pendingIdleOrder = 0;
                session.orderPresented(swappedAt, order.duration);
            }
            Speech shown = speech != null && trackStart != start
                    ? new Speech(speech.key, trackStart, speech.duration, source) : speech;
            heard(number, owner, live, shown, policy, allowed);
            OutfitReturn intent = outfitReturn;
            if (intent != null && intent.ticket.automatic && intent.ticket.order == number
                    && heardOrder != number) {
                // The scheduler may still observe old consumption timing, but a failed
                // presentation receipt cannot hand navigation to another later cue.
                outfitReturn = null;
                if (session.ownsCompletion(intent.ticket.callback)) session.cancelCompletion();
            }
        })) {
            pendingIdleOrder = 0;
            ClassicSession.Backend.super.dispatch(order, audible, start);
            return;
        }
        pendingIdleOrder = pendingDrawOrder = immediate ? 0 : number;
        cancelIdle();
        idleDue = false;
        if (immediate) heard(number, owner, owner.lease(), speech, policy, allowed);
    }

    @Override public boolean awaitsOrderFrame() { return pendingIdleOrder != 0; }

    private void heard(long number, Presentation owner, BooleanSupplier window,
            Speech speech, int policy, long allowed) {
        if (number <= heardOrder || presentation != owner || !window.getAsBoolean() || !canDispatch()) return;
        heardOrder = number;
        if (pendingDrawOrder == number) pendingDrawOrder = 0;
        // Receipts for two real frames arrive in order, including a silent successor.
        // Merely submitting an undrawn replacement cannot stop the previous line.
        continueSpeech();
        if (speech != null && heardOrder == number && voicePolicy[policy] == allowed && presentation == owner
                && window.getAsBoolean() && clock.now() - speech.start < speech.duration) {
            play(speech);
        }
    }

    @Override public void begin(long elapsedMillis, int duration) {
        cancelIdle();
        idleDue = false;
        continueSpeech();
        start = elapsedMillis;
        this.duration = duration;
    }

    private void continueSpeech() {
        // The silent L3 dispatch does not reset the media player.
        if (currentVoice != null) {
            clearContinuingVoice();
            continuingVoice = currentVoice;
            currentVoice = null;
        }
        reconcileContinuingVoice();
    }

    private void reconcileContinuingVoice() {
        Speech line = continuingVoice;
        long remaining = continuingDelay(line);
        // A policy callback can lose the window, or retire and replace this line.
        // Its old decision does not stop or schedule work for the replacement.
        if (continuingVoice != line) return;
        if (remaining <= 0) {
            clearContinuingVoice();
            speaker.stop();
        } else if (continuingEnd == null) {
            limitContinuingVoice(line, remaining);
        }
    }

    private long continuingDelay(Speech line) {
        Presentation owner = presentation;
        if (line == null || line.retired() || owner == null) return 0;
        BooleanSupplier window = owner.lease();
        if (!window.getAsBoolean() || !allowsVoice(line.source) || continuingVoice != line
                || line.retired() || presentation != owner || !window.getAsBoolean()) return 0;
        // Audio mode can require a blocking platform call. Read elapsed time
        // after policy and ownership validation, not at the next order's start.
        long elapsed = clock.now() - line.start;
        return elapsed < 0 ? 0 : line.duration - elapsed;
    }

    private void limitContinuingVoice(Speech line, long remaining) {
        Runnable cutoff = new Runnable() {
            @Override public void run() {
                if (continuingEnd != this || continuingVoice != line) return;
                continuingEnd = null;
                continuingVoice = null;
                speaker.stop();
            }
        };
        continuingEnd = cutoff;
        // Keep the new body even if this separate audio cutoff cannot be scheduled.
        boolean scheduled;
        try {
            scheduled = clock.schedule(cutoff, remaining);
        } catch (RuntimeException unavailable) {
            scheduled = false;
        }
        if (!scheduled && continuingEnd == cutoff) {
            continuingEnd = null;
            continuingVoice = null;
            speaker.stop();
        }
    }

    private void clearContinuingVoice() {
        Runnable before = continuingEnd;
        continuingEnd = null;
        continuingVoice = null;
        if (before != null) clock.cancel(before);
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
        play(new Speech(key, start, duration, voiceSource));
    }

    private void play(Speech speech) {
        if (continuingVoice != null) {
            clearContinuingVoice();
            speaker.stop();
        }
        currentVoice = speech;
        speak(speech);
    }

    private void speak(Speech speech) {
        Presentation owner = presentation;
        if (owner == null) return;
        BooleanSupplier window = owner.lease();
        if (!ownsSpeech(speech, owner, window)) return;
        // The UI can decline a replacement before the media worker ever sees the line.
        // Apply that result only to the exact order and window that asked for it.
        boolean permitted = allowsVoice(speech.source);
        if (!ownsSpeech(speech, owner, window)) return;
        if (!permitted) {
            speech.retire();
            currentVoice = null;
            speaker.stop();
            return;
        }
        speaker.play(speech, window);
    }

    private boolean ownsSpeech(Speech speech, Presentation owner, BooleanSupplier window) {
        return currentVoice == speech && presentation == owner && window.getAsBoolean()
                && canDispatch() && !speech.retired()
                && clock.now() - speech.start < speech.duration;
    }

    @Override public void lip(String key, int fadeIn, int fadeOut) {
        surface.lip(key, start, duration);
    }

    @Override public void body(String key, int fadeIn, int fadeOut) {
        surface.body(key, fadeIn, fadeOut, start, duration);
    }

    @Override public void omitBody() {
        surface.omitBody();
    }

    @Override public void pause() {
        outfitReturn = null;
        presentation = null;
        pendingIdleOrder = pendingDrawOrder = 0;
        idleDue = false;
        currentVoice = null;
        clearContinuingVoice();
        cancelIdle();
        speaker.stop();
        surface.pause();
    }

    @Override public void release() {
        outfitReturn = null;
        presentation = null;
        pendingIdleOrder = pendingDrawOrder = 0;
        idleDue = false;
        currentVoice = null;
        clearContinuingVoice();
        cancelIdle();
        try {
            speaker.release();
        } finally {
            surface.release();
        }
    }
}
