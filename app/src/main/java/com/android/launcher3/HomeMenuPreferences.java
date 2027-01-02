package com.android.launcher3;

import android.content.Context;
import android.content.SharedPreferences;

/** Current Home settings only; never read or write the archived preference store. */
final class HomeMenuPreferences {
    // Private flags for the two New editor tips; never import or modify the archived store.
    private static final String TIPS = "home.menu.edit-tips.v1";
    enum Tip {
        ENTER_EDIT(1), ARRANGE(2);
        final int bit;
        Tip(int bit) { this.bit = bit; }
    }
    private final Context context;
    private final SharedPreferences prefs;

    HomeMenuPreferences(Context context) {
        this.context = context;
        prefs = Utilities.getPrefs(context);
    }

    HomeMenuVersion version() {
        return HomeMenuVersion.read(context);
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
        DesktopSnapshot.Options options = DesktopStore.visual(context, DesktopSnapshot.Options.MENU);
        return options.value(DesktopSnapshot.Options.MENU_VERSION, 1) == 0
                || options.value(DesktopSnapshot.Options.MENU_LABELS, 1) == 1;
    }

    int speed() {
        DesktopSnapshot.Options options = DesktopStore.visual(context, DesktopSnapshot.Options.MENU);
        return options.value(DesktopSnapshot.Options.MENU_VERSION, 1) == 0 ? 0
                : options.value(DesktopSnapshot.Options.MENU_SPEED, 0);
    }

    boolean setLabels(boolean show) {
        return DesktopStore.changeMenuOption(context, DesktopSnapshot.Options.MENU_LABELS,
                showsLabels() ? 1 : 0, show ? 1 : 0);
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
        int field = pick == Pick.VERSION ? DesktopSnapshot.Options.MENU_VERSION
                : DesktopSnapshot.Options.MENU_SPEED;
        return DesktopStore.changeMenuOption(context, field, before, index)
                ? Result.CHANGED : Result.CLOSE;
    }
}
