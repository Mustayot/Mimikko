package org.mimikko.launcher;

import android.content.SharedPreferences;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.format.ResolverStyle;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;

/** M188 guest-local profile, including the three fields shared with M143. Never an account. */
final class LauncherInfo {
    enum Result { UNCHANGED, INVALID, STALE, SAVED, FAILED, UNCERTAIN }
    enum Gender { UNSET, MALE, FEMALE }

    static final int MAX_INTRODUCTION = 255;
    private static final String GENDER = "local_profile_gender";
    private static final String INTRODUCTION = "local_profile_introduction";

    private static final DateTimeFormatter STORAGE =
            DateTimeFormatter.ofPattern("uuuu年MM月dd日", Locale.ROOT)
                    .withResolverStyle(ResolverStyle.STRICT);
    private final String storedName;
    final String name;
    final GuidePresenter.Career career;
    final LocalDate date;

    private final String storedGender;
    private final String storedIntroduction;
    final Gender gender;
    final String introduction;

    private LauncherInfo(String name, GuidePresenter.Career career, LocalDate date,
            String storedGender, String storedIntroduction) {
        this.storedName = name;
        this.name = name.trim();
        this.career = career;
        this.date = date;
        this.storedGender = storedGender;
        this.storedIntroduction = storedIntroduction;
        this.gender = storedGender == null ? Gender.UNSET : Gender.valueOf(storedGender);
        this.introduction = storedIntroduction == null ? "" : storedIntroduction.trim();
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
        Object gender = fields.get(GENDER);
        Object introduction = fields.get(INTRODUCTION);
        if (!Boolean.TRUE.equals(fields.get(GuideProfile.INITIALIZED)) || !(name instanceof String)
                || !(role instanceof String) || !(day instanceof String)
                || (gender != null && !(gender instanceof String))
                || (introduction != null && (!(introduction instanceof String)
                        || ((String) introduction).length() > MAX_INTRODUCTION))) return null;
        try {
            LocalDate date = LocalDate.parse((String) day, STORAGE);
            GuidePresenter.Career career = GuidePresenter.Career.valueOf((String) role);
            if (!valid((String) name, date, currentYear)) return null;
            return new LauncherInfo((String) name, career, date, (String) gender, (String) introduction);
        } catch (IllegalArgumentException | DateTimeParseException malformed) {
            return null;
        }
    }

    // An in-flight editor has no authority over a newer snapshot. Preserve raw padding too.
    String revision() {
        return career.name() + '/' + date + '/' + part(storedName) + part(storedGender)
                + part(storedIntroduction);
    }

    private static String part(String value) {
        return value == null ? "-:" : value.length() + ":" + value;
    }

    static final int MAX_DRAFT_NAME = 256;
    static final int MAX_DRAFT_REVISION = MAX_DRAFT_NAME + MAX_INTRODUCTION + 64;

    Draft restoreDraft(String revision, String editing, int role, long day, int currentYear) {
        return restoreDraft(revision, editing, role, day, gender.ordinal(), introduction, currentYear);
    }

    Draft restoreDraft(String revision, String editing, int role, long day, int sex,
            String about, int currentYear) {
        GuidePresenter.Career[] careers = GuidePresenter.Career.values();
        Gender[] genders = Gender.values();
        if (!revision().equals(revision) || editing == null || editing.length() > MAX_DRAFT_NAME
                || role < 0 || role >= careers.length || day < LocalDate.of(1900, 1, 1).toEpochDay()
                || day > LocalDate.of(currentYear, 12, 31).toEpochDay()
                || sex < 0 || sex >= genders.length || about == null
                || about.length() > MAX_INTRODUCTION) return null;
        // An empty unfinished launcher name is allowed in a draft, not in a save.
        return new Draft(editing, careers[role], LocalDate.ofEpochDay(day), genders[sex], about);
    }

    static final class Draft {
        final String name;
        final GuidePresenter.Career career;
        final LocalDate date;

        final Gender gender;
        final String introduction;

        private Draft(String name, GuidePresenter.Career career, LocalDate date, Gender gender,
                String introduction) {
            this.name = name;
            this.career = career;
            this.date = date;
            this.gender = gender;
            this.introduction = introduction;
        }
    }

    boolean changed(String input, GuidePresenter.Career role, LocalDate day) {
        return changed(input, role, day, gender, introduction);
    }

    boolean changed(String input, GuidePresenter.Career role, LocalDate day, Gender sex, String about) {
        return !name.equals(input.trim()) || role != career || !day.equals(date)
                || gender != sex || !introduction.equals(about.trim());
    }

    // Editors opened through P9, settings and the companion can have different workers.
    // Serialize the compare/write/rollback sequence, without locking the UI reader.
    private static final Object EDITS = new Object();

    Result save(SharedPreferences prefs, String input, GuidePresenter.Career role,
            LocalDate day, int currentYear) {
        return save(prefs, input, role, day, gender, introduction, currentYear);
    }

    Result save(SharedPreferences prefs, String input, GuidePresenter.Career role,
            LocalDate day, Gender sex, String about, int currentYear) {
        synchronized (EDITS) {
            return update(prefs, input, role, day, sex, about, currentYear);
        }
    }

    private Result update(SharedPreferences prefs, String input, GuidePresenter.Career role,
            LocalDate day, Gender sex, String about, int currentYear) {
        if (!valid(input, day, currentYear) || sex == null || about == null
                || about.length() > MAX_INTRODUCTION) return Result.INVALID;
        if (!changed(input, role, day, sex, about)) return Result.UNCHANGED;
        LauncherInfo current = read(prefs, currentYear);
        if (current == null || !storedName.equals(current.storedName)
                || career != current.career || !date.equals(current.date)
                || !Objects.equals(storedGender, current.storedGender)
                || !Objects.equals(storedIntroduction, current.storedIntroduction)) return Result.STALE;
        String nextName = name.equals(input.trim()) ? storedName : input.trim();
        boolean genderChanged = gender != sex;
        boolean introChanged = !introduction.equals(about.trim());
        String nextGender = sex == Gender.UNSET ? null : sex.name();
        String nextIntro = about.trim().isEmpty() ? null : about.trim();
        if (write(prefs, nextName, role, day, genderChanged, nextGender, introChanged, nextIntro)) {
            return Result.SAVED;
        }
        // Android may publish in-memory values even on a failed commit. Undo added keys too.
        return write(prefs, storedName, career, date, genderChanged, storedGender,
                introChanged, storedIntroduction) ? Result.FAILED : Result.UNCERTAIN;
    }

    private static boolean write(SharedPreferences prefs, String name, GuidePresenter.Career career,
            LocalDate day, boolean changeGender, String gender, boolean changeIntro, String intro) {
        SharedPreferences.Editor editor = prefs.edit().putString(GuideProfile.NAME, name)
                .putString(GuideProfile.CAREER, career.name())
                .putString(GuideProfile.BIRTHDAY, STORAGE.format(day));
        if (changeGender) putOptional(editor, GENDER, gender);
        if (changeIntro) putOptional(editor, INTRODUCTION, intro);
        return editor.commit();
    }

    private static void putOptional(SharedPreferences.Editor editor, String key, String value) {
        if (value == null) editor.remove(key);
        else editor.putString(key, value);
    }
}
