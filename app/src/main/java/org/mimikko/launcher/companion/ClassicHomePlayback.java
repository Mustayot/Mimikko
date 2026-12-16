package org.mimikko.launcher.companion;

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
    interface PreparedSurface extends ClassicPerformer.Surface {
        void bind(ClassicHomePlayback playback);
        View view();
        ClassicPack pack();
        void holdPresentation();
        void acceptPresentation(BooleanSupplier presented);
        void setWorkspaceWindowListener(Consumer<BooleanSupplier> listener);
        void setWorkspaceTouchObserved(boolean observed);
        void observeWorkspaceTouch(MotionEvent localEvent);
        void cancelWorkspaceTouch();
    }

    private final HomeCompanion home;
    private final ClassicPerformer performer;
    private final PreparedSurface surface;
    private final ClassicShakeInput shake;
    private final ClassicPowerInput power;
    private final ClassicConnectivityInput network;
    private final SharedPreferences settings;
    final View view;
    final ClassicSession session;

    // The caller keeps surface ownership on failure. Successful construction transfers it to session.
    static ClassicHomePlayback create(HomeCompanion home, PreparedSurface surface,
            List<ClassicActionTiming.Band> schedule, boolean l3Activities,
            Consumer<BooleanSupplier> presented, Runnable released) {
        if (Looper.myLooper() != Looper.getMainLooper()) throw new IllegalStateException("UI only");
        ClassicPack pack = surface.pack();
        View view = surface.view();
        ClassicActionTiming timing = new ClassicActionTiming(schedule);
        SharedPreferences settings = CompanionVoiceControls.preferences(home.getContext());
        Handler ui = new Handler(Looper.getMainLooper());
        ClassicSession.Timer clock = new ClassicSession.Timer() {
            @Override public long now() { return SystemClock.elapsedRealtime(); }
            @Override public boolean schedule(Runnable callback, long delay) {
                return ui.postDelayed(callback, delay);
            }
            @Override public void cancel(Runnable callback) { ui.removeCallbacks(callback); }
        };
        ClassicVoice voice = new ClassicVoice(pack,
                home.getContext().getSystemService(AudioManager.class), settings);
        boolean bound = false;
        try {
            ClassicPerformer performer = new ClassicPerformer(pack.actions, timing, clock,
                    LocalTime::now, () -> home.canDispatchClassic(view),
                    voice::canSpeak, surface, voice);
            ClassicSession session = new ClassicSession(performer, clock, released);
            ClassicHomePlayback playback = new ClassicHomePlayback(home, performer, surface, view, session, settings, l3Activities, ui);
            performer.bind(session);
            performer.onWindowPresented(presented);
            surface.bind(playback);
            bound = true;
            return playback;
        } finally {
            if (!bound) voice.release();
        }
    }

    private ClassicHomePlayback(HomeCompanion home, ClassicPerformer performer, PreparedSurface surface,
            View view, ClassicSession session, SharedPreferences settings, boolean l3Activities, Handler ui) {
        this.home = home;
        this.performer = performer;
        this.surface = surface;
        this.view = view;
        this.session = session;
        this.settings = settings;
        shake = l3Activities ? new ClassicShakeInput(home.getContext(), view) : null;
        network = l3Activities ? new ClassicConnectivityInput(home.getContext(), ui) : null;
        power = l3Activities ? new ClassicPowerInput(home.getContext()) : null;
    }

    void holdPresentation() { surface.holdPresentation(); }

    void acceptPresentation(BooleanSupplier presented) { surface.acceptPresentation(presented); }

    void outfitApplied(ClassicReadiness.Snapshot before, ClassicReadiness.Snapshot after,
            BooleanSupplier window) {
        if (usesL3Activities() && window.getAsBoolean() && CompanionVoiceControls.dressUpEnabled(settings)) {
            performer.outfitChanged(before.wardrobe().appearance(), after.wardrobe().appearance());
        }
    }

    void setWorkspaceTouchObserved(boolean observed) { surface.setWorkspaceTouchObserved(observed); }

    void observeWorkspaceTouch(MotionEvent localEvent) { surface.observeWorkspaceTouch(localEvent); }

    void cancelWorkspaceTouch() { surface.cancelWorkspaceTouch(); }

    // Keep the gesture's original window and, for flick, the action observed on MOVE.
    boolean hit(ClassicGesture.Hit input) {
        return home.canUseClassicTouch(view) && performer.hit(input);
    }

    boolean touchable() { return home.canUseClassicTouch(view) && performer.canDispatch(); }

    // L3 gates hit reactions separately from looking at the pointer and adjusting position.
    // canDispatch includes the exact live presentation and Home's current visibility/ownership.
    boolean canTrackPose() { return usesL3Activities() ? performer.canDispatch() : touchable(); }

    void refreshPresentation() { performer.refreshPresentation(); }

    void voicePolicyChanged() { performer.voicePolicyChanged(); }

    boolean usesL3Activities() { return shake != null; }

    void activityFrame(BooleanSupplier window) {
        if (!usesL3Activities()) return;
        BooleanSupplier live = () -> window.getAsBoolean() && performer.canDispatch();
        if (live.getAsBoolean()) home.returnInput.frame(home.getContext(), performer);
        shake.frame(live, performer::shake);
        network.frame(live, settings, performer);
        power.frame(live, action -> {
            if (CompanionVoiceControls.systemNoticesEnabled(settings)) performer.power(action);
        });
    }

    ClassicShake.Tilt tilt() { return shake == null ? null : shake.tilt(); }

    void stopActivities() {
        if (shake != null) shake.stop();
        if (power != null) power.stop();
        if (network != null) network.stop();
    }

    void hold() { if (touchable()) home.editPage(); }
}
