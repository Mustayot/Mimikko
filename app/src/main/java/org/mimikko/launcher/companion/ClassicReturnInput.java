package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;

import java.time.ZonedDateTime;
import java.util.Random;

/** One UI-thread owner across surface restarts, page changes and outfit swaps. */
final class ClassicReturnInput {
    private static final String PAUSE = "key_pause_time";
    private static final String RESUME = "key_resume_time";
    private final SharedPreferences settings;
    private final ClassicReturn returns = new ClassicReturn(new Random());

    ClassicReturnInput(SharedPreferences settings) {
        this.settings = settings;
    }

    void setResumed(boolean value) {
        long elapsed = SystemClock.elapsedRealtime();
        if (value) {
            returns.resume(elapsed, CompanionVoiceControls.muted(settings));
        } else if (returns.pause(elapsed)) {
            settings.edit().putLong(PAUSE, System.currentTimeMillis()).apply();
        }
    }

    void frame(Context context, ClassicPerformer performer) {
        if (!returns.takeFrame() || CompanionVoiceControls.muted(settings)) return;
        // GuideProfile saves the user's selections here. Do not infer them from the active skin.
        SharedPreferences profile = context.getSharedPreferences("first_run", Context.MODE_PRIVATE);
        ZonedDateTime now = ZonedDateTime.now();
        String action;
        try {
            int flags = settings.getBoolean("key_servant_random_notice", true)
                    ? settings.getInt("key_servant_random_notice_flag", 59) : 0;
            action = returns.choose(now, settings.getLong(RESUME, 0L), settings.getLong(PAUSE, 0L),
                    profile.getString("key_birthday", null), profile.getString("key_career", "STUDENT"),
                    flags, SystemClock.elapsedRealtime());
        } catch (ClassCastException invalidPreference) {
            return;
        }
        // Even a sleeping return advances the day marker. Missing media is never synthesized.
        settings.edit().putLong(RESUME, now.toInstant().toEpochMilli()).apply();
        if (action != null) performer.request(action);
    }
}
