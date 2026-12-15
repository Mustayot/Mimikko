package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;

/** One local master voice bit, shared by Home and the optional floating voice control. */
public final class CompanionVoicePreference {
    private static final String MASTER_MUTED = "muted";

    private CompanionVoicePreference() {}

    public static SharedPreferences open(Context context) {
        return context.getSharedPreferences("home_bird", Context.MODE_PRIVATE);
    }

    public static boolean affectsMaster(String changedKey) {
        return changedKey == null || MASTER_MUTED.equals(changedKey);
    }

    public static boolean isMuted(SharedPreferences prefs) {
        return prefs.getBoolean(MASTER_MUTED, false);
    }

    public static void setMuted(SharedPreferences prefs, boolean muted) {
        if (isMuted(prefs) != muted) prefs.edit().putBoolean(MASTER_MUTED, muted).apply();
    }

    public static void toggle(SharedPreferences prefs) {
        setMuted(prefs, !isMuted(prefs));
    }
}
