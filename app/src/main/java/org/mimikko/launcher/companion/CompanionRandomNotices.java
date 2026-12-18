package org.mimikko.launcher.companion;

import android.content.SharedPreferences;

/** Shared original M126 preference contract for the settings UI and Home return reactions. */
final class CompanionRandomNotices {
    static final String ENABLED = "key_servant_random_notice";
    static final String FLAGS = "key_servant_random_notice_flag";
    private static final int DEFAULT_FLAGS = 59;

    private CompanionRandomNotices() {}

    static int effectiveFlags(SharedPreferences settings) {
        return enabled(settings) ? flags(settings) : 0;
    }

    static boolean enabled(SharedPreferences settings) { return settings.getBoolean(ENABLED, true); }

    static int flags(SharedPreferences settings) { return settings.getInt(FLAGS, DEFAULT_FLAGS); }
}
