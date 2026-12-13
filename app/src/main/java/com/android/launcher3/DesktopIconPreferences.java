package com.android.launcher3;

import android.content.Context;
import android.content.SharedPreferences;

/** Local visual preferences, intentionally outside layout rows and snapshot import/export. */
final class DesktopIconPreferences {
    private static final String ICON = "desktop.icon-scale.v1";
    private static final String LABEL = "desktop.label-scale.v1";

    private DesktopIconPreferences() {}

    static DesktopIconSizing read(Context context) {
        SharedPreferences prefs = Utilities.getPrefs(context);
        return new DesktopIconSizing(read(prefs, ICON), read(prefs, LABEL));
    }

    static void write(Context context, DesktopIconSizing sizing) {
        Utilities.getPrefs(context).edit().putInt(ICON, sizing.iconPercent)
                .putInt(LABEL, sizing.labelPercent).apply();
    }

    private static int read(SharedPreferences prefs, String key) {
        try {
            return prefs.getInt(key, 100);
        } catch (ClassCastException invalid) {
            return 100;
        }
    }
}
