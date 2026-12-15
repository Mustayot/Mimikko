package org.mimikko.launcher.companion;

import android.content.SharedPreferences;
import android.media.AudioManager;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;

import java.time.LocalTime;
import java.util.List;

/** UI entry for a loaded surface. No production provider is selected by this build. */
final class ClassicHomePlayback {
    interface PreparedSurface extends ClassicPerformer.Surface {
        void bind(ClassicHomePlayback playback);
        View view();
        ClassicPack pack();
    }

    private final HomeCompanion home;
    private final ClassicPerformer performer;

    // On refusal the caller still owns the surface. On success Home owns its lifetime.
    static ClassicHomePlayback attach(HomeCompanion home, PreparedSurface surface,
            List<ClassicActionTiming.Band> schedule) {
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
        boolean attached = false;
        try {
            ClassicPerformer performer = new ClassicPerformer(pack.actions, timing, clock,
                    LocalTime::now, home::canDispatchClassic, home::isMuted,
                    () -> CompanionVoiceControls.touchEnabled(settings), surface, voice);
            ClassicHomePlayback playback = new ClassicHomePlayback(home, performer);
            surface.bind(playback);
            ClassicSession session = home.attachClassic(view, performer);
            if (session == null) return null;
            attached = true;
            performer.bind(session);
            return playback;
        } finally {
            if (!attached) voice.release();
        }
    }

    private ClassicHomePlayback(HomeCompanion home, ClassicPerformer performer) {
        this.home = home;
        this.performer = performer;
    }

    // Pass the presentation that received the original gesture, never a replacement.
    boolean hit(ClassicPerformer.Presentation source, int gesture, float x, float y) {
        return home.canUseClassicTouch() && performer.hit(source, gesture, x, y);
    }

    boolean touchable() { return home.canUseClassicTouch() && performer.canDispatch(); }

    void refreshPresentation() { performer.refreshPresentation(); }

    void voicePolicyChanged() { performer.voicePolicyChanged(); }

    void hold() { if (touchable()) home.editPage(); }
}
