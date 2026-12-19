package org.mimikko.launcher.bangumi;

import android.content.Context;
import android.content.SharedPreferences;

import java.util.Collections;
import java.util.Set;

/** Bangumi only. No profile, planner, wallpaper or remote-account history is consulted or altered. */
final class BangumiShelf implements BangumiHistory.Store {
    private static final String HISTORY = "key_bgm_search_history";
    private final SharedPreferences prefs;
    BangumiShelf(Context context) {
        prefs = context.getSharedPreferences("bangumi", Context.MODE_PRIVATE);
    }
    private Set<String> rows(String key) {
        try {
            return prefs.getStringSet(key, Collections.emptySet());
        } catch (ClassCastException malformed) {
            return null;
        }
    }
    @Override public Set<String> read() { return rows(HISTORY); }
    @Override public void write(Set<String> rows) {
        SharedPreferences.Editor edit = prefs.edit();
        if (rows.isEmpty()) edit.remove(HISTORY); else edit.putStringSet(HISTORY, rows);
        edit.apply();
    }
    boolean noLocalFollows() {
        // The maintained planner has no BAN schedule type. Do not infer a remote/account total.
        Set<String> ids = rows("key_bgm_local_followed_ids");
        return ids != null && ids.isEmpty();
    }
}
