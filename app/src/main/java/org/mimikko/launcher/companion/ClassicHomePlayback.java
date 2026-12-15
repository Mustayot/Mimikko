package org.mimikko.launcher.companion;

import android.content.SharedPreferences;
import android.media.AudioManager;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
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
    }

    private final HomeCompanion home;
    private final ClassicPerformer performer;
    private final PreparedSurface surface;
    private final ClassicShakeInput shake;
    final View view;
    final ClassicSession session;

    // The caller keeps surface ownership on failure. Successful construction transfers it to session.
    static ClassicHomePlayback create(HomeCompanion home, PreparedSurface surface,
            List<ClassicActionTiming.Band> schedule, boolean l3Shake,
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
                    LocalTime::now, () -> home.canDispatchClassic(view), home::isMuted,
                    () -> CompanionVoiceControls.touchEnabled(settings),
                    () -> CompanionVoiceControls.shakeEnabled(settings), surface, voice);
            ClassicSession session = new ClassicSession(performer, clock, released);
            ClassicHomePlayback playback = new ClassicHomePlayback(home, performer, surface, view, session, l3Shake);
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
            View view, ClassicSession session, boolean l3Shake) {
        this.home = home;
        this.performer = performer;
        this.surface = surface;
        this.view = view;
        this.session = session;
        shake = l3Shake ? new ClassicShakeInput(home.getContext(), view) : null;
    }

    void holdPresentation() { surface.holdPresentation(); }

    void acceptPresentation(BooleanSupplier presented) { surface.acceptPresentation(presented); }

    // Keep the gesture's original window and, for flick, the action observed on MOVE.
    boolean hit(ClassicGesture.Hit input) {
        return home.canUseClassicTouch(view) && performer.hit(input);
    }

    boolean touchable() { return home.canUseClassicTouch(view) && performer.canDispatch(); }

    void refreshPresentation() { performer.refreshPresentation(); }

    void voicePolicyChanged() { performer.voicePolicyChanged(); }

    boolean usesL3Shake() { return shake != null; }

    void shakeFrame(BooleanSupplier window) {
        if (shake != null) {
            shake.frame(() -> window.getAsBoolean() && performer.canDispatch(), performer::shake);
        }
    }

    void stopShake() { if (shake != null) shake.stop(); }

    void hold() { if (touchable()) home.editPage(); }
}
