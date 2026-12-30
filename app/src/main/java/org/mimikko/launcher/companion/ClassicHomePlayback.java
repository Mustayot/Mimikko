package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import android.media.AudioManager;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.MotionEvent;
import android.view.View;

import java.time.LocalTime;
import java.util.List;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** UI entry for a loaded surface. No production provider is selected by this build. */
final class ClassicHomePlayback {
    private static final long MOTION_SETTLE_MS = 200L;

    interface PreparedSurface extends ClassicPerformer.Surface {
        void bind(ClassicHomePlayback playback);
        View view();
        ClassicPack pack();
        default Runnable foregroundPositionReset() { return null; }
        default BooleanSupplier retireForPassiveBackdrop() { return null; }
        default Object takeRetiredForegroundBasis() { return null; }
        default BooleanSupplier retiredForegroundBasisNative() { return null; }
        default void offerForegroundBasis(Object basis) {}
        void holdPresentation();
        void acceptPresentation(BooleanSupplier presented);
        void setWorkspaceWindowListener(Consumer<BooleanSupplier> listener);
        void setWorkspaceTouchObserved(boolean observed);
        default boolean permitsWorkspacePlacement() { return false; }
        default boolean beginWorkspacePlacement(MotionEvent event) { return false; }
        void observeWorkspaceTouch(MotionEvent localEvent);
        void cancelWorkspaceTouch();
    }

    private final HomeCompanion home;
    private final BooleanSupplier canTouch;
    private final ClassicPerformer performer;
    private final PreparedSurface surface;
    private final ClassicShakeInput shake;
    private final ClassicPowerInput power;
    private final ClassicNetworkInput network;
    private final boolean sharedOriginalForeground;
    private final SharedPreferences settings;
    private boolean idleFrameReady;
    private long motionAfter = Long.MAX_VALUE;
    private BooleanSupplier pageIdleWindow;
    private Runnable pageOutfitCue;
    private Consumer<BooleanSupplier> homeOutfitReturn;
    final View view;
    final ClassicSession session;

    // The caller keeps surface ownership on failure. Successful construction transfers it to session.
    static ClassicHomePlayback create(HomeCompanion home, PreparedSurface surface,
            List<ClassicActionTiming.Band> schedule, boolean l3Activities,
            Consumer<BooleanSupplier> presented, Runnable released) {
        View view = surface.view();
        return create(home, home.getContext(), surface,
                surface.pack().actionTiming(schedule, l3Activities), l3Activities,
                () -> home.canDispatchClassic(view), () -> home.canUseClassicTouch(view),
                presented, released, null, false);
    }

    static ClassicHomePlayback createPage(Context context, PreparedSurface surface,
            ClassicActionTiming timing, boolean l3Activities, BooleanSupplier canPresent,
            BooleanSupplier canTouch, Consumer<BooleanSupplier> presented, Runnable released,
            Object admissionClient, boolean sharedOriginal) {
        // The original type-1 view can receive system cues, but does not own Home return or app launch.
        return create(null, context, surface, timing, l3Activities, canPresent, canTouch,
                presented, released, admissionClient, sharedOriginal);
    }

    private static ClassicHomePlayback create(HomeCompanion home, Context context, PreparedSurface surface,
            ClassicActionTiming timing, boolean l3Activities, BooleanSupplier canPresent,
            BooleanSupplier canTouch, Consumer<BooleanSupplier> presented, Runnable released,
            Object admissionClient, boolean sharedOriginal) {
        if (Looper.myLooper() != Looper.getMainLooper()) throw new IllegalStateException("UI only");
        ClassicPack pack = surface.pack();
        View view = surface.view();
        SharedPreferences settings = CompanionVoiceControls.preferences(context);
        Handler ui = new Handler(Looper.getMainLooper());
        ClassicSession.Timer clock = new ClassicSession.Timer() {
            @Override public long now() { return SystemClock.elapsedRealtime(); }
            @Override public boolean schedule(Runnable callback, long delay) {
                return ui.postDelayed(callback, delay);
            }
            @Override public void cancel(Runnable callback) { ui.removeCallbacks(callback); }
        };
        ClassicVoice voice = new ClassicVoice(pack,
                context.getSystemService(AudioManager.class), settings);
        boolean bound = false;
        try {
            ClassicPerformer performer = new ClassicPerformer(pack.actions, timing, clock,
                    LocalTime::now, canPresent,
                    voice::canSpeak, surface, voice);
            ClassicSession session = new ClassicSession(performer, clock, released,
                    l3Activities ? pack.admission : null, admissionClient);
            ClassicHomePlayback playback = new ClassicHomePlayback(home, performer, surface, view, session, settings,
                    l3Activities, canTouch, sharedOriginal);
            performer.bind(session);
            performer.onWindowPresented(presented);
            surface.bind(playback);
            if (l3Activities) surface.useDrawOrders();
            bound = true;
            return playback;
        } finally {
            if (!bound) voice.release();
        }
    }

    private ClassicHomePlayback(HomeCompanion home, ClassicPerformer performer, PreparedSurface surface,
            View view, ClassicSession session, SharedPreferences settings, boolean l3Activities,
            BooleanSupplier canTouch, boolean sharedOriginal) {
        this.home = home;
        this.canTouch = canTouch;
        this.performer = performer;
        this.surface = surface;
        this.view = view;
        this.session = session;
        this.settings = settings;
        shake = l3Activities ? new ClassicShakeInput(view.getContext(), view) : null;
        power = l3Activities ? new ClassicPowerInput(view.getContext()) : null;
        network = l3Activities ? new ClassicNetworkInput(view.getContext()) : null;
        sharedOriginalForeground = sharedOriginal && l3Activities;
        if (usesL3Activities()) performer.waitForIdleUntil(() -> idleFrameReady);
        else if (isForegroundPage() && shake != null) {
            performer.waitForIdleUntil(() -> pageIdleWindow != null
                    && pageIdleWindow.getAsBoolean() && pageOutfitCue == null);
        }
    }

    Runnable foregroundPositionReset() {
        return isForegroundPage() ? surface.foregroundPositionReset() : null;
    }

    BooleanSupplier retireForPassiveBackdrop() {
        return isForegroundPage() ? surface.retireForPassiveBackdrop() : null;
    }

    Object takeRetiredForegroundBasis() {
        return canCarryForegroundBasis() ? surface.takeRetiredForegroundBasis() : null;
    }

    BooleanSupplier retiredForegroundBasisNative() {
        return canCarryForegroundBasis() ? surface.retiredForegroundBasisNative() : null;
    }

    void offerForegroundBasis(Object basis) {
        if (canCarryForegroundBasis()) surface.offerForegroundBasis(basis);
    }

    /** The same shared original type-1 visit only; never a Home-return or a hidden preparation grant. */
    boolean canCarryForegroundBasis() { return isForegroundPage() && sharedOriginalForeground; }

    void holdPresentation() { surface.holdPresentation(); }

    void acceptPresentation(BooleanSupplier presented) { surface.acceptPresentation(presented); }

    void outfitApplied(ClassicReadiness.Snapshot before, ClassicReadiness.Snapshot after,
            BooleanSupplier window) {
        applyOutfitCue(before, after, window, null);
    }

    void outfitApplied(ClassicReadiness.Snapshot before, ClassicReadiness.Snapshot after,
            BooleanSupplier window, Consumer<BooleanSupplier> returnWhenShown) {
        // The existing cue decision is final for this Save. A quiet profile may
        // only return after a later, unmasked paint from this Home owner.
        applyOutfitCue(before, after, window, () -> awaitHomeOutfitFrame(returnWhenShown));
    }

    /** One-shot Home profile return proof, shared with handed-off voice failure recovery. */
    void awaitHomeOutfitFrame(Consumer<BooleanSupplier> continuation) {
        if (usesL3Activities()) homeOutfitReturn = continuation;
    }

    void cancelHomeOutfitReturn() { homeOutfitReturn = null; }

    void homeOutfitFrame(BooleanSupplier window) {
        if (homeOutfitReturn == null || window == null) return;
        Consumer<BooleanSupplier> pending = homeOutfitReturn;
        homeOutfitReturn = null;
        // A real offered frame is one shot, even if its exact lease or owner
        // was lost before this callback. Only the masked interval may wait.
        if (!window.getAsBoolean() || !performer.canDispatch()) return;
        pending.accept(() -> window.getAsBoolean() && performer.canDispatch());
    }

    private void applyOutfitCue(ClassicReadiness.Snapshot before, ClassicReadiness.Snapshot after,
            BooleanSupplier window, Runnable returnAfterCue) {
        if (shake == null || !window.getAsBoolean()) return;
        try {
            final boolean enabled = CompanionVoiceControls.dressUpEnabled(settings);
            if (!window.getAsBoolean()) return;
            if (enabled && performer.outfitChanged(before.wardrobe().appearance(), after.wardrobe().appearance(),
                    isForegroundPage() ? returnAfterCue : null)) {
                return;
            }
            // The original finishes its outfit child even if the optional action
            // cannot play. Only the still-live profile continuation can return.
            if (returnAfterCue != null && window.getAsBoolean()) returnAfterCue.run();
        } catch (ClassCastException malformed) {
            // An invalid dress-up preference must not retire a committed renderer.
        }
    }

    void queuePageOutfitCue(ClassicReadiness.Snapshot before, ClassicReadiness.Snapshot after,
            BooleanSupplier window, Runnable returnAfterCue) {
        if (isForegroundPage() && shake != null) {
            pageOutfitCue = () -> applyOutfitCue(before, after, window, returnAfterCue);
        }
    }

    private boolean recordFirstPageFrame(BooleanSupplier window, BooleanSupplier live) {
        if (!live.getAsBoolean() || (pageIdleWindow != null && pageIdleWindow.getAsBoolean())) return false;
        // The transparent admission swap is not a shown figure. Only this exact
        // window's unmasked native update can release its initial idle.
        pageIdleWindow = window;
        return true;
    }

    private void presentPageOutfitCue(BooleanSupplier live) {
        if (pageOutfitCue == null || !live.getAsBoolean()) return;
        Runnable cue = pageOutfitCue;
        pageOutfitCue = null;
        cue.run();
        performer.refreshPresentation();
    }

    void setWorkspaceTouchObserved(boolean observed) { surface.setWorkspaceTouchObserved(observed); }

    boolean permitsWorkspacePlacement() { return surface.permitsWorkspacePlacement(); }

    boolean beginWorkspacePlacement(MotionEvent localEvent) {
        return surface.beginWorkspacePlacement(localEvent);
    }

    void observeWorkspaceTouch(MotionEvent localEvent) { surface.observeWorkspaceTouch(localEvent); }

    void cancelWorkspaceTouch() { surface.cancelWorkspaceTouch(); }

    // Keep the gesture's original window and, for flick, the action observed on MOVE.
    boolean hit(ClassicGesture.Hit input) {
        return canTouch.getAsBoolean() && performer.hit(input);
    }

    boolean touchable() { return canTouch.getAsBoolean() && performer.canDispatch(); }

    // L3 gates hit reactions separately from looking at the pointer and adjusting position.
    // canDispatch includes the exact live presentation and Home's current visibility/ownership.
    boolean canTrackPose() {
        return isForegroundPage() || usesL3Activities() ? performer.canDispatch() : touchable();
    }

    boolean ownsResize(ClassicPerformer.Presentation expected) { return performer.ownsResize(expected); }

    // Only createPage constructs a playback with no Launcher owner.
    boolean isForegroundPage() { return home == null; }

    void refreshPresentation() { performer.refreshPresentation(); }

    void voicePolicyChanged() { performer.voicePolicyChanged(); }

    void appLaunched(String packageName) {
        if (!usesL3Activities()) return;
        try {
            if (CompanionVoiceControls.muted(settings) || !CompanionVoiceControls.appVoiceEnabled(settings)) return;
        } catch (ClassCastException malformed) {
            return;
        }
        performer.appLaunch(packageName);
    }

    // Home return and app-launch cues are separate from view-owned motion and system notices.
    boolean usesL3Activities() { return home != null && power != null; }

    void nativeViewResumed() {
        if (shake == null) return;
        // L3 Live2dView posts its sensor restart after 200 ms of uptime.
        // Do not schedule background work; only a later current frame can subscribe.
        shake.stop();
        motionAfter = SystemClock.uptimeMillis() + MOTION_SETTLE_MS;
    }

    void activityFrame(BooleanSupplier window, boolean unmasked) {
        if (shake == null) return;
        boolean ordinaryHome = usesL3Activities();
        // Presentation can be current while its held first swap is still transparent.
        // A battery or shake order there can preempt the first visible Home greeting.
        BooleanSupplier live = () -> unmasked
                && window.getAsBoolean() && performer.canDispatch();
        if (ordinaryHome && !idleFrameReady && live.getAsBoolean()) {
            // Keep the original resume-before-idle order; the held initial swap is not eligible.
            home.returnInput.frame(home.getContext(), performer);
            if (live.getAsBoolean()) {
                idleFrameReady = true;
                performer.refreshPresentation();
            }
        }
        boolean initialPageWithoutCue = !ordinaryHome && recordFirstPageFrame(window, live)
                && pageOutfitCue == null;
        if (!ordinaryHome) presentPageOutfitCue(live);
        if (initialPageWithoutCue) performer.refreshPresentation();
        if (SystemClock.uptimeMillis() >= motionAfter) {
            shake.frame(live, performer::shake);
        }
        if (network != null) {
            network.frame(() -> live.getAsBoolean() && observesSystemNotices(),
                    performer::connectivity);
        }
        if (power != null) {
            power.frame(() -> live.getAsBoolean() && observesSystemNotices(), performer::power);
        }
    }

    private boolean observesSystemNotices() {
        try { return CompanionVoiceControls.systemNoticesEnabled(settings); }
        catch (ClassCastException malformed) { return false; }
    }

    ClassicShake.Tilt tilt() { return shake == null ? null : shake.tilt(); }

    void stopActivities() {
        homeOutfitReturn = null;
        pageIdleWindow = null;
        pageOutfitCue = null;
        idleFrameReady = false;
        if (shake != null) shake.stop();
        if (power != null) power.stop();
        if (network != null) network.stop();
    }

    void hold() { if (home != null && touchable()) home.editPage(); }
}
