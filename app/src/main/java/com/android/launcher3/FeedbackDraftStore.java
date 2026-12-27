package com.android.launcher3;

import android.content.SharedPreferences;

import java.util.Map;
import java.util.Objects;

/** An old or failed draft cannot silently replace the current local draft. */
final class FeedbackDraftStore {
    static final String FILE = "local_feedback";
    static final String KEY = "draft";
    private static final String REVISION = "draft_revision";
    enum Result { SAVED, UNCHANGED, STALE, FAILED, UNCERTAIN }

    /** The exact private draft/version seen at opening or last acknowledged by this visit. */
    static final class Visit {
        private Object value, revision;

        private Visit(Map<String, ?> current) {
            value = current.get(KEY);
            revision = current.get(REVISION);
        }

        FeedbackDraft draft() {
            return FeedbackDraft.from(valid() ? value : null);
        }

        private boolean valid() {
            return (value == null || value instanceof String)
                    && (revision == null || (revision instanceof Long && (long) revision > 0));
        }
    }

    private FeedbackDraftStore() {}

    static Visit read(SharedPreferences prefs) {
        return new Visit(prefs.getAll());
    }

    static synchronized Result commit(SharedPreferences prefs, Visit opened, FeedbackDraft next) {
        Visit current = read(prefs);
        if (!opened.valid() || !Objects.equals(opened.revision, current.revision)
                || !Objects.equals(opened.value, current.value)) return Result.STALE;
        String encoded = next == null ? null : next.encode();
        if (next != null && (Objects.equals(opened.value, encoded) || (opened.value == null
                && encoded.equals(FeedbackDraft.from(null).encode())))) return Result.UNCHANGED;

        // Even Discard leaves a new revision: an older visit cannot re-create a blank draft.
        long revision = opened.revision == null ? 0 : (long) opened.revision;
        if (revision == Long.MAX_VALUE) return Result.STALE;
        long replacement = revision + 1;
        if (editor(prefs, encoded, replacement).commit()) {
            opened.value = encoded;
            opened.revision = replacement;
            return Result.SAVED;
        }
        // SharedPreferences can publish data in memory even on a failed disk write.
        return editor(prefs, (String) opened.value, (Long) opened.revision).commit()
                ? Result.FAILED : Result.UNCERTAIN;
    }

    private static SharedPreferences.Editor editor(SharedPreferences prefs, String value, Long revision) {
        SharedPreferences.Editor change = prefs.edit();
        if (value == null) change.remove(KEY);
        else change.putString(KEY, value);
        return revision == null ? change.remove(REVISION) : change.putLong(REVISION, revision);
    }
}
