package com.android.launcher3;

import android.content.SharedPreferences;

import java.util.Objects;

/** An old or failed draft cannot silently replace the current local draft. */
final class FeedbackDraftStore {
    static final String FILE = "local_feedback";
    static final String KEY = "draft";
    enum Result { SAVED, UNCHANGED, STALE, FAILED, UNCERTAIN }

    private FeedbackDraftStore() {}

    static Object read(SharedPreferences prefs) {
        return prefs.getAll().get(KEY);
    }

    static synchronized Result commit(SharedPreferences prefs, Object opened, FeedbackDraft next) {
        if (!Objects.equals(opened, read(prefs))) return Result.STALE;
        if (opened != null && !(opened instanceof String)) return Result.STALE;
        String encoded = next == null ? null : next.encode();
        if (Objects.equals(opened, encoded) || (opened == null && next != null
                && encoded.equals(FeedbackDraft.from(null).encode()))) return Result.UNCHANGED;
        if (editor(prefs, encoded).commit()) return Result.SAVED;
        // SharedPreferences can publish data in memory even on a failed disk write.
        return editor(prefs, (String) opened).commit() ? Result.FAILED : Result.UNCERTAIN;
    }

    private static SharedPreferences.Editor editor(SharedPreferences prefs, String value) {
        SharedPreferences.Editor change = prefs.edit();
        return value == null ? change.remove(KEY) : change.putString(KEY, value);
    }
}
