package org.mimikko.launcher;

import android.content.SharedPreferences;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.format.ResolverStyle;
import java.util.Locale;
import java.util.Map;

/** The three M188 launcher fields shared with M143. Not an account or a character. */
final class LauncherInfo {
    enum Result { UNCHANGED, INVALID, STALE, SAVED, FAILED, UNCERTAIN }

    private static final DateTimeFormatter STORAGE =
            DateTimeFormatter.ofPattern("uuuu年MM月dd日", Locale.ROOT)
                    .withResolverStyle(ResolverStyle.STRICT);
    private final String storedName;
    final String name;
    final GuidePresenter.Career career;
    final LocalDate date;

    private LauncherInfo(String name, GuidePresenter.Career career, LocalDate date) {
        this.storedName = name;
        this.name = name.trim();
        this.career = career;
        this.date = date;
    }

    /** The local editor starts with the guide label. A confirmed selection uses M188's format. */
    static final class Birthday {
        final LocalDate date;
        final String label;

        Birthday(LocalDate date, String label) {
            this.date = date;
            this.label = label;
        }

        Birthday confirm(LocalDate selected, Locale locale) {
            if (selected == null || selected.equals(date)) return this;
            // UserInfoPresenter.g(Date) uses bgs.cSX. Keep the civil fields, not an instant.
            return new Birthday(selected, String.format(locale, "%04d-%02d-%02d",
                    selected.getYear(), selected.getMonthValue(), selected.getDayOfMonth()));
        }
    }

    private static boolean valid(String name, LocalDate date, int currentYear) {
        return !name.trim().isEmpty() && date.getYear() >= 1900 && date.getYear() <= currentYear;
    }

    static LauncherInfo read(SharedPreferences prefs, int currentYear) {
        Map<String, ?> fields = prefs.getAll();
        Object name = fields.get(GuideProfile.NAME);
        Object role = fields.get(GuideProfile.CAREER);
        Object day = fields.get(GuideProfile.BIRTHDAY);
        if (!Boolean.TRUE.equals(fields.get(GuideProfile.INITIALIZED)) || !(name instanceof String)
                || !(role instanceof String) || !(day instanceof String)) return null;
        try {
            LocalDate date = LocalDate.parse((String) day, STORAGE);
            GuidePresenter.Career career = GuidePresenter.Career.valueOf((String) role);
            if (!valid((String) name, date, currentYear)) return null;
            return new LauncherInfo((String) name, career, date);
        } catch (IllegalArgumentException | DateTimeParseException malformed) {
            return null;
        }
    }

    // An in-flight editor has no authority over a newer snapshot. Preserve raw padding too.
    String revision() {
        return career.name() + '/' + date + '/' + storedName;
    }

    static final int MAX_DRAFT_NAME = 256;

    Draft restoreDraft(String revision, String editing, int role, long day, int currentYear) {
        GuidePresenter.Career[] careers = GuidePresenter.Career.values();
        if (!revision().equals(revision) || editing == null || editing.length() > MAX_DRAFT_NAME
                || role < 0 || role >= careers.length || day < LocalDate.of(1900, 1, 1).toEpochDay()
                || day > LocalDate.of(currentYear, 12, 31).toEpochDay()) return null;
        // An empty unfinished field is valid in a draft, but never valid for a save.
        return new Draft(editing, careers[role], LocalDate.ofEpochDay(day));
    }

    static final class Draft {
        final String name;
        final GuidePresenter.Career career;
        final LocalDate date;

        private Draft(String name, GuidePresenter.Career career, LocalDate date) {
            this.name = name;
            this.career = career;
            this.date = date;
        }
    }

    boolean changed(String input, GuidePresenter.Career role, LocalDate day) {
        return !name.equals(input.trim()) || role != career || !day.equals(date);
    }

    // Editors opened through P9, settings and the companion can have different workers.
    // Serialize the compare/write/rollback sequence, without locking the UI reader.
    private static final Object EDITS = new Object();

    Result save(SharedPreferences prefs, String input, GuidePresenter.Career role,
            LocalDate day, int currentYear) {
        synchronized (EDITS) {
            return update(prefs, input, role, day, currentYear);
        }
    }

    private Result update(SharedPreferences prefs, String input, GuidePresenter.Career role,
            LocalDate day, int currentYear) {
        if (!valid(input, day, currentYear)) return Result.INVALID;
        if (!changed(input, role, day)) return Result.UNCHANGED;
        LauncherInfo current = read(prefs, currentYear);
        // Compare the raw snapshot, not the trimmed field shown to the user. A role or date
        // edit must neither undo a concurrent padding change nor silently normalize old data.
        if (current == null || !storedName.equals(current.storedName)
                || career != current.career || !date.equals(current.date)) return Result.STALE;
        String nextName = name.equals(input.trim()) ? storedName : input.trim();
        if (write(prefs, nextName, role, day)) return Result.SAVED;
        // Android can expose changed in-memory values even after a failed disk commit.
        return write(prefs, storedName, career, date) ? Result.FAILED : Result.UNCERTAIN;
    }

    private static boolean write(SharedPreferences prefs, String name, GuidePresenter.Career career,
            LocalDate day) {
        return prefs.edit().putString(GuideProfile.NAME, name)
                .putString(GuideProfile.CAREER, career.name())
                .putString(GuideProfile.BIRTHDAY, STORAGE.format(day)).commit();
    }
}
