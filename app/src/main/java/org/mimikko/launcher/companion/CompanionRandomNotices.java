package org.mimikko.launcher.companion;

import android.content.SharedPreferences;

/** Read the original random-notice preference for return reactions. No settings UI owns it yet. */
final class CompanionRandomNotices {
    private static final String ENABLED = "key_servant_random_notice";
    private static final String FLAGS = "key_servant_random_notice_flag";
    private static final int DEFAULT_FLAGS = 59;

    private CompanionRandomNotices() {}

    static int effectiveFlags(SharedPreferences settings) {
        return settings.getBoolean(ENABLED, true) ? settings.getInt(FLAGS, DEFAULT_FLAGS) : 0;
    }
}
