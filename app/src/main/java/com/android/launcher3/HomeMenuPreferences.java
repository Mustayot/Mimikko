package com.android.launcher3;

import android.content.SharedPreferences;

/** Current Home settings only; never read or write the archived preference store. */
final class HomeMenuPreferences {
    private static final String SPEED = "home.menu.speed.v1";
    private static final String LABELS = "home.menu.labels.v1";
    private final SharedPreferences prefs;

    HomeMenuPreferences(SharedPreferences prefs) {
        this.prefs = prefs;
    }

    HomeMenuVersion version() {
        return HomeMenuVersion.read(prefs);
    }

    boolean hasShortcutOptions() {
        return version() == HomeMenuVersion.SHORTCUT;
    }

    boolean showsLabels() {
        if (!hasShortcutOptions()) return true;
        try {
            return prefs.getBoolean(LABELS, true);
        } catch (ClassCastException invalid) {
            return true;
        }
    }

    int speed() {
        if (!hasShortcutOptions()) return 0;
        try {
            int speed = prefs.getInt(SPEED, 0);
            return speed >= 0 && speed <= 2 ? speed : 0;
        } catch (ClassCastException invalid) {
            return 0;
        }
    }

    void setLabels(boolean show) {
        if (hasShortcutOptions()) prefs.edit().putBoolean(LABELS, show).apply();
    }

    void setSpeed(int speed) {
        if (hasShortcutOptions() && speed >= 0 && speed <= 2) prefs.edit().putInt(SPEED, speed).apply();
    }
}
