package org.mimikko.launcher;

import java.util.Calendar;
import java.util.GregorianCalendar;
import java.util.Locale;
import java.util.TimeZone;
import java.util.function.BooleanSupplier;

/** Recovered L3 M143 state and decisions. No view, process-global profile or Android clock. */
final class GuidePresenter {
    enum Page { WELCOME, AGREEMENT, CAREER, BIRTHDAY, NAME, DEFAULT, CONFIRM, LAST }
    enum Career { STUDENT, OFFICE, SOHO }
    enum Action { SHOW, ASK_HOME, OPEN_HOME_SETTINGS, EMPTY_NAME, WAIT }
    enum Entry { GUIDE, PREPARE, HOME }

    interface Profile {
        void save(String name, Career career, String birthday);
    }

    static final int NAME_LIMIT = 8;
    static final int TRANSITION_MS = 800;
    static final int FINISH_MS = 5000;
    static final int LOGO_FRAME_MS = 40;
    static final int LOGO_MS = logoDuration(LOGO_FRAME_MS, 18);

    private Page page = Page.WELCOME;
    private Career career = Career.STUDENT;
    private Calendar birthday;
    private String name;
    private boolean wantsHome = true;
    private boolean choiceAtEntry;
    private boolean visitedConfirmation;
    private boolean pickerPending;
    private boolean pickerReturned;
    private boolean disposed;
    private boolean saving;
    private long finishAt;

    GuidePresenter(Calendar today, String initialName) {
        setBirthday(today.get(Calendar.YEAR), today.get(Calendar.MONTH),
                today.get(Calendar.DAY_OF_MONTH));
        name = initialName;
    }

    // c.aiL and servant_library.utils.b.fA. A stale version alone is never proof of content.
    static Entry entry(boolean initialized, int version, BooleanSupplier verified) {
        if (!initialized) return Entry.GUIDE;
        return version == Preparation.VERSION && verified.getAsBoolean() ? Entry.HOME : Entry.PREPARE;
    }

    // awq.adm: the decompiler lost the frame-count receiver; qk.xml supplies the frame list.
    static int logoDuration(int millisPerFrame, int frameCount) {
        return millisPerFrame * frameCount;
    }

    // Match a single-line field's eight UTF-16 units without leaving a dangling high surrogate.
    static String fieldValue(String input) {
        if (input.length() <= NAME_LIMIT) return input;
        int end = Character.isHighSurrogate(input.charAt(NAME_LIMIT - 1)) ? NAME_LIMIT - 1 : NAME_LIMIT;
        return input.substring(0, end);
    }

    // GuideActivity.a(View, float). Both boundaries are transparent, only one is visible.
    static boolean visible(float offset) { return offset >= -0.5f && offset < 0.5f; }
    static float alpha(float offset) { return visible(offset) ? 1f - 2f * Math.abs(offset) : 0f; }
    static float lift(float offset) { return -100f * Math.abs(offset); }

    Page page() { return page; }
    Career career() { return career; }
    Calendar birthday() { return (Calendar) birthday.clone(); }
    String name() { return name; }
    boolean wantsHome() { return wantsHome; }
    boolean pickerPending() { return pickerPending; }

    void select(Career value) { career = value; }
    void select(boolean value) { wantsHome = value; }
    void setBirthday(int year, int month, int day) {
        // Carry fields, not an instant or today's clock. Some local dates skip even midnight
        // or an entire day. Validate a separate value before replacing the last valid choice.
        Calendar selected = new GregorianCalendar(TimeZone.getTimeZone("UTC"), Locale.ROOT);
        selected.clear();
        selected.setLenient(false);
        selected.set(year, month, day);
        selected.get(Calendar.DAY_OF_MONTH);
        birthday = selected;
    }

    private void enterDefault() {
        page = Page.DEFAULT;
        choiceAtEntry = wantsHome;
        pickerReturned = false;
    }

    // awp.cZ ignores the callback value. Only awl.ZQ samples the actual default.
    void pickerReturned() {
        if (pickerPending) {
            pickerPending = false;
            pickerReturned = true;
        }
    }

    // No Android picker launched. Returning to the question may try again.
    void pickerAborted() { pickerPending = false; }

    boolean canGoBack() {
        return !disposed && !pickerPending && page != Page.WELCOME && page != Page.LAST;
    }

    boolean back() {
        if (!canGoBack()) return false;
        if (page == Page.CONFIRM) enterDefault();
        else page = Page.values()[page.ordinal() - 1];
        return true;
    }

    Action next(String input, boolean isHome, long now) {
        if (disposed || pickerPending || page == Page.LAST) return Action.WAIT;
        switch (page) {
            case NAME:
                String trimmed = fieldValue(input).trim();
                if (trimmed.isEmpty()) return Action.EMPTY_NAME;
                name = trimmed;
                enterDefault();
                break;
            case DEFAULT:
                boolean ask = visitedConfirmation ? choiceAtEntry != wantsHome : wantsHome;
                if (ask && !pickerReturned) {
                    pickerPending = true;
                    // awp.au returns after dispatch, even if the launcher already holds Home.
                    // A held role cannot be requested again; use the public Settings route.
                    return wantsHome && !isHome ? Action.ASK_HOME : Action.OPEN_HOME_SETTINGS;
                }
                wantsHome = isHome;
                visitedConfirmation = true;
                page = Page.CONFIRM;
                break;
            case CONFIRM:
                page = Page.LAST;
                finishAt = now + FINISH_MS;
                break;
            default:
                page = Page.values()[page.ordinal() + 1];
        }
        return Action.SHOW;
    }

    boolean finish(long now, Profile profile) {
        if (disposed || saving || page != Page.LAST || now < finishAt) return false;
        String date = String.format(java.util.Locale.ROOT, "%04d年%02d月%02d日",
                birthday.get(Calendar.YEAR), birthday.get(Calendar.MONTH) + 1,
                birthday.get(Calendar.DAY_OF_MONTH));
        saving = true;
        try {
            profile.save(name, career, date);
            disposed = true;
            return true;
        } finally {
            saving = false;
        }
    }

    void retryConfirmation() {
        if (!disposed && !saving && page == Page.LAST) {
            page = Page.CONFIRM;
            finishAt = 0;
        }
    }

    // Only this owner may finish its timer. If Android recreates it before the profile
    // write, preserve the user's fields but require a fresh confirmation and countdown.
    int[] draft() { return draft(true); }

    int[] draft(boolean awaitingSystemPicker) {
        if (disposed) return null;
        Page checkpoint = page == Page.LAST ? Page.CONFIRM : page;
        return new int[]{checkpoint.ordinal(), career.ordinal(), birthday.get(Calendar.YEAR),
                birthday.get(Calendar.MONTH), birthday.get(Calendar.DAY_OF_MONTH),
                wantsHome ? 1 : 0, choiceAtEntry ? 1 : 0, visitedConfirmation ? 1 : 0,
                (awaitingSystemPicker && pickerPending) || pickerReturned ? 1 : 0};
    }

    boolean restore(int[] state, String savedName) {
        if (disposed || state == null || state.length != 9 || savedName == null
                || savedName.length() > NAME_LIMIT || savedName.trim().isEmpty()
                || state[0] < 0 || state[0] >= Page.LAST.ordinal()
                || state[1] < 0 || state[1] >= Career.values().length
                || state[2] < 1900 || state[2] > 9999) return false;
        for (int i = 5; i < state.length; i++) {
            if (state[i] != 0 && state[i] != 1) return false;
        }
        try {
            setBirthday(state[2], state[3], state[4]);
        } catch (IllegalArgumentException invalidDate) {
            return false;
        }
        page = Page.values()[state[0]];
        career = Career.values()[state[1]];
        name = savedName;
        wantsHome = state[5] != 0;
        choiceAtEntry = state[6] != 0;
        visitedConfirmation = state[7] != 0;
        pickerPending = false;
        // Android may deliver a result before onResume or none after recreation.
        // The next explicit Next samples the platform instead of launching a second picker.
        pickerReturned = page == Page.DEFAULT && state[8] != 0;
        return true;
    }

    void dispose() { disposed = true; }
}
