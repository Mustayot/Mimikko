package org.mimikko.launcher.planner;

import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;

import com.android.launcher3.R;

import java.util.Objects;

/** P5’s shared stationery preference, not an entry attribute or launcher theme. */
enum NotebookPaper {
    DEFAULT("10000", 0xffffffff, 0xffdfdfdf, R.string.book_paper_default),
    PINK("10001", 0xffffe5e5, 0xffffc3c3, R.string.book_paper_pink),
    BLUE("10002", 0xffcae8fe, 0xff9cd6ff, R.string.book_paper_blue);

    static final String PREFERENCES = "mimikko_sp_note";
    static final String KEY = "letter_id";

    final String id;
    final int background, outline, label;

    NotebookPaper(String id, int background, int outline, int label) {
        this.id = id;
        this.background = background;
        this.outline = outline;
        this.label = label;
    }

    static SharedPreferences preferences(Context owner) {
        return owner.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
    }

    static NotebookPaper from(Object stored) {
        for (NotebookPaper paper : values()) if (paper.id.equals(stored)) return paper;
        return DEFAULT;
    }

    static void paint(SharedPreferences prefs, View surface) {
        surface.setBackgroundColor(from(prefs.getAll().get(KEY)).background);
    }

    enum Result { UNCHANGED, SAVED, STALE, FAILED, UNCERTAIN }

    /** A staged choice never writes before confirm or replaces a newer selection. */
    static final class Draft {
        private final Object opened;
        private NotebookPaper selected;

        Draft(SharedPreferences preferences) {
            opened = preferences.getAll().get(KEY);
            selected = from(opened);
        }

        NotebookPaper selected() {
            return selected;
        }

        void choose(NotebookPaper paper) {
            selected = Objects.requireNonNull(paper);
        }

        Result confirm(SharedPreferences prefs) {
            synchronized (NotebookPaper.class) {
                if (!Objects.equals(opened, prefs.getAll().get(KEY))) return Result.STALE;
                if (selected == from(opened)) return Result.UNCHANGED;
                if (opened != null && !(opened instanceof String)) return Result.STALE;
                if (prefs.edit().putString(KEY, selected.id).commit()) return Result.SAVED;
                // Android may publish the new in-memory value even if its disk write fails.
                SharedPreferences.Editor rollback = prefs.edit();
                if (opened == null) rollback.remove(KEY);
                else rollback.putString(KEY, (String) opened);
                return rollback.commit() ? Result.FAILED : Result.UNCERTAIN;
            }
        }
    }
}
