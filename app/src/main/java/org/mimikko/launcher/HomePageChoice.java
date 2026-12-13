package org.mimikko.launcher;

import android.content.SharedPreferences;

import org.mimikko.launcher.companion.HomePages;

import java.util.function.LongPredicate;
import java.util.function.LongToIntFunction;

/** Workspace screen identity, independent of screen order and temporary Activity state. */
public final class HomePageChoice {
    public static final long NO_RESTORED_SCREEN = Long.MIN_VALUE;
    private static final String KEY = "sp_key_home_id";

    private final SharedPreferences prefs;

    public HomePageChoice(SharedPreferences prefs) {
        this.prefs = prefs;
    }

    public long preferred() {
        try {
            long id = prefs.getLong(KEY, HomePages.COMPANION);
            return id >= 0 ? id : HomePages.COMPANION;
        } catch (ClassCastException invalidPreference) {
            return HomePages.COMPANION;
        }
    }

    public boolean choose(long id, LongToIntFunction indexOf) {
        if (id < 0 || indexOf.applyAsInt(id) < 0 || id == preferred()) return false;
        prefs.edit().putLong(KEY, id).apply();
        return true;
    }

    public int defaultIndex(LongToIntFunction indexOf, int fallback) {
        int preferredIndex = indexOf.applyAsInt(preferred());
        if (preferredIndex >= 0) return preferredIndex;
        int companionIndex = indexOf.applyAsInt(HomePages.COMPANION);
        return companionIndex >= 0 ? companionIndex : fallback;
    }

    public long bindScreenId(long restoredId, LongPredicate available) {
        if ((restoredId >= 0 || restoredId == HomePages.SERVICE) && available.test(restoredId)) {
            return restoredId;
        }
        long id = preferred();
        return available.test(id) ? id : HomePages.COMPANION;
    }

    public int bindIndex(long restoredId, LongToIntFunction indexOf, int fallback) {
        long id = bindScreenId(restoredId, screenId -> indexOf.applyAsInt(screenId) >= 0);
        int index = indexOf.applyAsInt(id);
        return index >= 0 ? index : fallback;
    }

    /** Call only against the complete newly bound screen list, not before or during removal. */
    public void forgetMissing(LongToIntFunction indexOf) {
        long id = preferred();
        if (id != HomePages.COMPANION && indexOf.applyAsInt(id) < 0) {
            prefs.edit().remove(KEY).apply();
        }
    }
}
