package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;

import java.time.ZonedDateTime;
import java.util.Random;

/** One Launcher activity's return cues, independent of workspace and renderer attachment. */
public final class ClassicReturnInput {
    private static final String PAUSE = "key_pause_time";
    private static final String RESUME = "key_resume_time";
    private final ClassicReturn returns = new ClassicReturn(new Random());
    private SharedPreferences settings;
    private Long lastPauseWallTime;
    private long generation;

    public void resume(Context context) {
        if (settings != null) return;
        // Capture the visit before a cold preferences load can straddle a time boundary.
        long elapsed = SystemClock.elapsedRealtime();
        ZonedDateTime wallTime = ZonedDateTime.now();
        SharedPreferences current = CompanionVoiceControls.preferences(context);
        returns.resume(elapsed, muted(current), () -> wallTime);
        settings = current;
        generation++;
    }

    public void pause() {
        SharedPreferences previous = settings;
        if (previous == null) return;
        settings = null;
        generation++;
        // ResumeUtils measures from the last real Launcher pause, even if its
        // character did not draw in that visit. Keep that observation local to
        // this Activity; only a visit that presented the role can write the pause record.
        long wallTime = System.currentTimeMillis();
        lastPauseWallTime = wallTime;
        if (returns.pause(SystemClock.elapsedRealtime())) {
            previous.edit().putLong(PAUSE, wallTime).apply();
        }
    }

    void frame(Context context, ClassicPerformer performer) {
        SharedPreferences current = settings;
        if (current == null) return;
        long epoch = generation;
        Long actualPause = lastPauseWallTime;
        ClassicReturn.Visit visit = returns.takeFrame();
        if (visit == null || muted(current)) return;
        String action;
        try {
            long savedResume = current.getLong(RESUME, 0L);
            long savedPause = current.getLong(PAUSE, 0L);
            action = returns.choose(visit.wallTime, savedResume, actualPause != null ? actualPause : savedPause,
                    () -> profile(context).getString("key_birthday", null),
                    () -> profile(context).getString("key_career", "STUDENT"),
                    () -> CompanionRandomNotices.effectiveFlags(current), visit.elapsed);
        } catch (ClassCastException invalidPreference) {
            return;
        }
        if (epoch != generation) return;
        // Even a sleeping return advances the day marker. Missing media is never synthesized.
        current.edit().putLong(RESUME, visit.wallTime.toInstant().toEpochMilli()).apply();
        if (action != null && epoch == generation) performer.requestReturn(action, visit.wallTime.toLocalTime());
    }

    private static boolean muted(SharedPreferences preferences) {
        try {
            return CompanionVoiceControls.muted(preferences);
        } catch (ClassCastException invalidPreference) {
            return true;
        }
    }

    private static SharedPreferences profile(Context context) {
        // Read the guide/editor's private selections for the matching cue, not the current skin.
        return context.getSharedPreferences("first_run", Context.MODE_PRIVATE);
    }
}
