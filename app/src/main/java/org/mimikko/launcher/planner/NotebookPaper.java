package org.mimikko.launcher.planner;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.TypedArray;
import android.view.View;

import com.android.launcher3.R;

import java.util.Objects;

/** P5’s shared stationery preference, not an entry attribute or launcher theme. */
enum NotebookPaper {
    DEFAULT("10000", 0xffffffff, 0xffdfdfdf, R.string.book_paper_default),
    PINK("10001", 0xffffe5e5, 0xffffc3c3, R.string.book_paper_pink),
    BLUE("10002", 0xffcae8fe, 0xff9cd6ff, R.string.book_paper_blue),
    BILI_BLUE("1003", R.string.book_paper_bili_blue),
    BILI_PINK("1001", R.string.book_paper_bili_pink),
    BILI_YELLOW("1002", R.string.book_paper_bili_yellow),
    MILUKU("10012", R.string.book_paper_miluku),
    NAIMULI("10013", R.string.book_paper_naimuli),
    MENGMENGNAI("10014", R.string.book_paper_mengmengnai),
    ENERGY("10004", R.string.book_paper_energy),
    LOVE("10005", R.string.book_paper_love),
    HEALTH("10006", R.string.book_paper_health),
    LUCK("10007", R.string.book_paper_luck);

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

    NotebookPaper(String id, int label) {
        this(id, 0, 0, label); // Patterned entries have no substitute flat color.
    }

    static SharedPreferences preferences(Context owner) {
        return owner.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
    }

    /** The opt-in overlay is all-or-none: never publish an ID from a partial art set. */
    static final class Art {
        static final Art COLORS = new Art(null);
        private final int[] assets;

        private Art(int[] assets) {
            this.assets = assets;
        }

        static Art read(Context owner) {
            TypedArray rows = owner.getResources().obtainTypedArray(R.array.book_paper_art);
            try {
                NotebookPaper[] papers = values();
                if (rows.length() != 2 * papers.length + 2) return COLORS;
                int[] ids = new int[rows.length()];
                for (NotebookPaper paper : papers) {
                    int at = paper.ordinal() * 2;
                    ids[at] = rows.getResourceId(at, 0);
                    ids[at + 1] = rows.getResourceId(at + 1, 0);
                    if (ids[at] == 0 || (ids[at + 1] == 0) != (paper.background != 0)) {
                        return COLORS;
                    }
                }
                for (int at = ids.length - 2; at < ids.length; at++) {
                    ids[at] = rows.getResourceId(at, 0);
                    if (ids[at] == 0) return COLORS;
                }
                return new Art(ids);
            } finally {
                rows.recycle();
            }
        }

        boolean supports(NotebookPaper paper) {
            return paper.background != 0 || assets != null;
        }

        int thumbnail(NotebookPaper paper) {
            return assets[paper.ordinal() * 2];
        }

        int mark(boolean selected) {
            return assets[assets.length - (selected ? 1 : 2)];
        }

        private NotebookPaper resolve(Object stored) {
            for (NotebookPaper paper : values()) {
                if (paper.id.equals(stored) && supports(paper)) return paper;
            }
            return DEFAULT;
        }
    }

    static void paint(SharedPreferences prefs, View surface) {
        Art art = Art.read(surface.getContext());
        NotebookPaper paper = art.resolve(prefs.getAll().get(KEY));
        if (paper.background != 0) {
            surface.setBackgroundColor(paper.background);
            return;
        }
        // bbb returns the original nine-patch directly. Do not let its content
        // padding accumulate or displace an existing editor or nested folder.
        int start = surface.getPaddingStart(), top = surface.getPaddingTop();
        int end = surface.getPaddingEnd(), bottom = surface.getPaddingBottom();
        surface.setBackgroundResource(art.assets[paper.ordinal() * 2 + 1]);
        surface.setPaddingRelative(start, top, end, bottom);
    }

    enum Result { UNCHANGED, SAVED, STALE, FAILED, UNCERTAIN }

    /** A staged choice never writes before confirm or replaces a newer selection. */
    static final class Draft {
        private final Object opened;
        private final Art art;
        private NotebookPaper selected;

        Draft(SharedPreferences preferences) {
            this(preferences, Art.COLORS);
        }

        Draft(SharedPreferences preferences, Art art) {
            this.art = art;
            opened = preferences.getAll().get(KEY);
            selected = art.resolve(opened);
        }

        NotebookPaper selected() {
            return selected;
        }

        void choose(NotebookPaper paper) {
            if (art.supports(Objects.requireNonNull(paper))) selected = paper;
        }

        Result confirm(SharedPreferences prefs) {
            synchronized (NotebookPaper.class) {
                if (!Objects.equals(opened, prefs.getAll().get(KEY))) return Result.STALE;
                if (selected == art.resolve(opened)) return Result.UNCHANGED;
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
