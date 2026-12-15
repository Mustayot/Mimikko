package org.mimikko.launcher.companion;

import android.content.Context;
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
        View view();
        ClassicPack pack();
    }

    private final HomeCompanion home;
    private final ClassicSession session;
    private final ClassicPerformer performer;

    // On refusal the caller still owns the surface. On success Home owns its lifetime.
    static ClassicHomePlayback attach(HomeCompanion home, PreparedSurface surface,
            List<ClassicActionTiming.Band> schedule) {
        if (Looper.myLooper() != Looper.getMainLooper()) throw new IllegalStateException("UI only");
        ClassicPack pack = surface.pack();
        View view = surface.view();
        ClassicActionTiming timing = new ClassicActionTiming(schedule);
        SharedPreferences settings = home.getContext()
                .getSharedPreferences("home_bird", Context.MODE_PRIVATE);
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
                    LocalTime::now, home::isMuted, () -> settings.getBoolean("touch_voice", true),
                    surface, voice);
            ClassicSession session = home.attachClassic(view, performer);
            if (session == null) return null;
            attached = true;
            performer.bind(session);
            return new ClassicHomePlayback(home, session, performer);
        } finally {
            if (!attached) voice.release();
        }
    }

    private ClassicHomePlayback(HomeCompanion home, ClassicSession session,
            ClassicPerformer performer) {
        this.home = home;
        this.session = session;
        this.performer = performer;
    }

    // Pass the presentation that received the original gesture, never a replacement.
    boolean hit(ClassicPerformer.Presentation source, int gesture, float x, float y) {
        return home.canUseClassicTouch() && performer.hit(source, gesture, x, y);
    }

    void close() { session.release(); }
}
