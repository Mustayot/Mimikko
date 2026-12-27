package org.mimikko.launcher;

import android.content.SharedPreferences;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.format.ResolverStyle;
import java.util.Locale;
import java.util.Map;
import java.util.Objects;

/** The M143 launcher fields and local M188 choices. Not an account or a character. */
final class LauncherInfo {
    enum Result { UNCHANGED, INVALID, STALE, SAVED, FAILED, UNCERTAIN }

    // Local-only preferences; the donor exposes region as a city name and sex as 1/2.
    static final String REGION = "key_launcher_region";
    static final String GENDER = "key_launcher_gender";
    static final String INTRODUCTION = "local_profile_introduction";
    static final int MAX_INTRODUCTION = 255;
    static final int MAX_REGION = 128;

    private static final DateTimeFormatter STORAGE =
            DateTimeFormatter.ofPattern("uuuu年MM月dd日", Locale.ROOT)
                    .withResolverStyle(ResolverStyle.STRICT);
    private final String storedName;
    final String name;
    final GuidePresenter.Career career;
    final LocalDate date;
    final String region;
    private final Integer storedGender;
    private final String storedIntroduction;

    String introduction() { return storedIntroduction == null ? "" : storedIntroduction; }

    private LauncherInfo(String name, GuidePresenter.Career career, LocalDate date,
            String region, Integer gender, String introduction) {
        this.storedName = name;
        this.name = name.trim();
        this.career = career;
        this.date = date;
        this.region = region;
        this.storedGender = gender;
        this.storedIntroduction = introduction;
    }

    int gender() {
        return storedGender != null && (storedGender == 1 || storedGender == 2) ? storedGender : 0;
    }

    // SharedPreferences stores XML 1.0 strings. Preserve ordinary Unicode, tabs and newlines,
    // but do not let a malformed pasted/draft value reach the preference writer.
    static boolean validIntroduction(String value) {
        if (value == null || value.length() > MAX_INTRODUCTION) return false;
        for (int i = 0; i < value.length();) {
            int cp = value.codePointAt(i);
            if ((cp < 0x20 && cp != '\t' && cp != '\n' && cp != '\r')
                    || (cp >= 0xd800 && cp <= 0xdfff) || cp == 0xfffe || cp == 0xffff) return false;
            i += Character.charCount(cp);
        }
        return true;
    }

    static boolean validRegion(String selection) {
        if (selection == null || selection.trim().isEmpty() || selection.length() > MAX_REGION) return false;
        for (int i = 0; i < selection.length(); i++) {
            if (Character.isISOControl(selection.charAt(i))) return false;
        }
        return true;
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
        Map<String, ?> fields = GuideProfile.committedFields(prefs);
        Object name = fields.get(GuideProfile.NAME);
        Object role = fields.get(GuideProfile.CAREER);
        Object day = fields.get(GuideProfile.BIRTHDAY);
        Object region = fields.get(REGION);
        Object gender = fields.get(GENDER);
        Object introduction = fields.get(INTRODUCTION);
        if (!Boolean.TRUE.equals(fields.get(GuideProfile.INITIALIZED)) || !(name instanceof String)
                || !(role instanceof String) || !(day instanceof String)
                || (region != null && !(region instanceof String))
                || (gender != null && !(gender instanceof Integer))
                || (introduction != null && (!(introduction instanceof String)
                        || !validIntroduction((String) introduction)))) return null;
        try {
            LocalDate date = LocalDate.parse((String) day, STORAGE);
            GuidePresenter.Career career = GuidePresenter.Career.valueOf((String) role);
            if (!valid((String) name, date, currentYear)) return null;
            return new LauncherInfo((String) name, career, date, (String) region,
                    (Integer) gender, (String) introduction);
        } catch (IllegalArgumentException | DateTimeParseException malformed) {
            return null;
        }
    }

    // An in-flight editor has no authority over a newer snapshot. Preserve raw padding too.
    String revision() {
        String rawRegion = region == null ? "-1:" : region.length() + ":" + region;
        String old = storedGender + "/" + rawRegion + "/" + career.name() + '/' + date + '/' + storedName;
        // Keep previous-version drafts valid only while this new optional field remains absent.
        return storedIntroduction == null ? old
                : "intro:" + storedIntroduction.length() + ":" + storedIntroduction + "/" + old;
    }

    static final int MAX_DRAFT_NAME = 256;

    Draft restoreDraft(String revision, String editing, int role, long day, int currentYear) {
        return restoreDraft(revision, editing, role, day, null, 0, currentYear);
    }

    Draft restoreDraft(String revision, String editing, int role, long day,
            String regionChoice, int genderChoice, int currentYear) {
        return restoreDraft(revision, editing, role, day, regionChoice, genderChoice, introduction(), currentYear);
    }

    Draft restoreDraft(String revision, String editing, int role, long day, String regionChoice, int genderChoice,
            String introduction, int currentYear) {
        GuidePresenter.Career[] careers = GuidePresenter.Career.values();
        if (!revision().equals(revision) || editing == null || editing.length() > MAX_DRAFT_NAME
                || role < 0 || role >= careers.length || day < LocalDate.of(1900, 1, 1).toEpochDay()
                || day > LocalDate.of(currentYear, 12, 31).toEpochDay()
                || !validIntroduction(introduction)
                || !validChoices(regionChoice, genderChoice)) return null;
        // An empty unfinished field is valid in a draft, but never valid for a save.
        return new Draft(editing, careers[role], LocalDate.ofEpochDay(day), regionChoice, genderChoice, introduction);
    }

    static final class Draft {
        final String name;
        final GuidePresenter.Career career;
        final LocalDate date;
        final String regionChoice;
        final int genderChoice;
        final String introduction;

        private Draft(String name, GuidePresenter.Career career, LocalDate date,
                String regionChoice, int genderChoice, String introduction) {
            this.introduction = introduction;
            this.name = name;
            this.career = career;
            this.date = date;
            this.regionChoice = regionChoice;
            this.genderChoice = genderChoice;
        }
    }

    boolean changed(String input, GuidePresenter.Career role, LocalDate day) {
        return changed(input, role, day, null, 0);
    }

    boolean changed(String input, GuidePresenter.Career role, LocalDate day,
            String regionChoice, int genderChoice) {
        return changed(input, role, day, regionChoice, genderChoice, introduction());
    }

    boolean changed(String input, GuidePresenter.Career role, LocalDate day,
            String regionChoice, int genderChoice, String introduction) {
        return !introduction().trim().equals(introduction.trim()) || !name.equals(input.trim())
                || role != career || !day.equals(date)
                || (regionChoice != null && !regionChoice.equals(region))
                || (genderChoice != 0 && genderChoice != gender());
    }

    boolean matches(LauncherInfo current) {
        return current != null && storedName.equals(current.storedName)
                && career == current.career && date.equals(current.date)
                && Objects.equals(storedIntroduction, current.storedIntroduction)
                && Objects.equals(region, current.region) && Objects.equals(storedGender, current.storedGender);
    }

    // Editors opened through P9, settings and the companion can have different workers.
    // Serialize the compare/write/rollback sequence, without locking the UI reader.
    private static final Object EDITS = new Object();

    Result save(SharedPreferences prefs, String input, GuidePresenter.Career role,
            LocalDate day, int currentYear) {
        return save(prefs, input, role, day, null, 0, currentYear);
    }

    Result save(SharedPreferences prefs, String input, GuidePresenter.Career role,
            LocalDate day, String regionChoice, int genderChoice, int currentYear) {
        return save(prefs, input, role, day, regionChoice, genderChoice, introduction(), currentYear);
    }

    Result save(SharedPreferences prefs, String input, GuidePresenter.Career role,
            LocalDate day, String regionChoice, int genderChoice, String introduction, int currentYear) {
        synchronized (EDITS) {
            return update(prefs, input, role, day, regionChoice, genderChoice, introduction, currentYear);
        }
    }

    private static boolean validChoices(String region, int gender) {
        return (region == null || validRegion(region)) && (gender >= 0 && gender <= 2);
    }

    private Result update(SharedPreferences prefs, String input, GuidePresenter.Career role,
            LocalDate day, String regionChoice, int genderChoice, String introduction, int currentYear) {
        if (!validIntroduction(introduction)) return Result.INVALID;
        if (!valid(input, day, currentYear) || !validChoices(regionChoice, genderChoice)) return Result.INVALID;
        if (!changed(input, role, day, regionChoice, genderChoice, introduction)) return Result.UNCHANGED;
        // Compare the raw fields. A concurrent edit to any field invalidates this draft.
        if (!matches(read(prefs, currentYear))) return Result.STALE;
        String nextName = name.equals(input.trim()) ? storedName : input.trim();
        boolean writeRegion = regionChoice != null && !regionChoice.equals(region);
        boolean writeGender = genderChoice != 0 && genderChoice != gender();
        SharedPreferences.Editor edit = edit(prefs, nextName, role, day);
        if (writeRegion) edit.putString(REGION, regionChoice);
        if (writeGender) edit.putInt(GENDER, genderChoice);
        String nextIntroduction = introduction.trim();
        boolean writeIntroduction = !introduction().trim().equals(nextIntroduction);
        if (writeIntroduction) {
            if (nextIntroduction.isEmpty()) edit.remove(INTRODUCTION);
            else edit.putString(INTRODUCTION, nextIntroduction);
        }
        if (edit.commit()) return Result.SAVED;

        // A failed commit may already have changed in-memory values. Preserve
        // absence as well as any opaque stored value on restoration.
        SharedPreferences.Editor restore = edit(prefs, storedName, career, date);
        if (writeRegion) {
            if (region == null) restore.remove(REGION);
            else restore.putString(REGION, region);
        }
        if (writeGender) {
            if (storedGender == null) restore.remove(GENDER);
            else restore.putInt(GENDER, storedGender);
        }
        if (writeIntroduction) {
            if (storedIntroduction == null) restore.remove(INTRODUCTION);
            else restore.putString(INTRODUCTION, storedIntroduction);
        }
        return restore.commit() ? Result.FAILED : Result.UNCERTAIN;
    }

    private static SharedPreferences.Editor edit(SharedPreferences prefs, String name,
            GuidePresenter.Career career, LocalDate day) {
        return prefs.edit().putString(GuideProfile.NAME, name)
                .putString(GuideProfile.CAREER, career.name())
                .putString(GuideProfile.BIRTHDAY, STORAGE.format(day));
    }
}
