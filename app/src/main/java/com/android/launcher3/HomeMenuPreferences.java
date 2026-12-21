package com.android.launcher3;

import android.content.SharedPreferences;

/** Current Home settings only; never read or write the archived preference store. */
final class HomeMenuPreferences {
    private static final String SPEED = "home.menu.speed.v1";
    private static final String LABELS = "home.menu.labels.v1";
    // Private flags for the two New editor tips; never import or modify the archived store.
    private static final String TIPS = "home.menu.edit-tips.v1";
    enum Tip {
        ENTER_EDIT(1), ARRANGE(2);
        final int bit;
        Tip(int bit) { this.bit = bit; }
    }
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

    private int seenTips() {
        try {
            return prefs.getInt(TIPS, 0);
        } catch (ClassCastException invalid) {
            return 0;
        }
    }

    boolean needsTip(Tip tip) {
        return hasShortcutOptions() && (seenTips() & tip.bit) == 0;
    }

    void retireTip(Tip tip) {
        if (!hasShortcutOptions()) return;
        int old = seenTips();
        if ((old & tip.bit) == 0) prefs.edit().putInt(TIPS, old | tip.bit).apply();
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

    enum Pick { VERSION, SPEED }
    enum Result { KEEP, CLOSE, CHANGED }

    int selected(Pick pick) {
        return pick == Pick.VERSION ? (version() == HomeMenuVersion.QUICK ? 0 : 1) : speed();
    }

    Result choose(Pick pick, int before, int index) {
        if ((pick == Pick.SPEED && !hasShortcutOptions()) || selected(pick) != before) {
            return Result.CLOSE;
        }
        int count = pick == Pick.VERSION ? 2 : 3;
        if (index < 0 || index >= count) return Result.KEEP;
        if (index == before) return pick == Pick.VERSION ? Result.CLOSE : Result.KEEP;
        if (pick == Pick.VERSION) {
            (index == 0 ? HomeMenuVersion.QUICK : HomeMenuVersion.SHORTCUT).save(prefs);
        } else {
            setSpeed(index);
        }
        return Result.CHANGED;
    }
}
