package org.mimikko.launcher;

import java.time.LocalDate;
import java.util.Calendar;
import java.util.function.Consumer;

/** One-based civil fields. M143.3 publishes on release; M188 stages a private draft until OK. */
final class BirthdayWheel {
    private final Consumer<LocalDate> onSelection;
    private final int lastYear;
    private LocalDate date;
    private long revision;
    final boolean modal;

    BirthdayWheel(GuidePresenter guide, int lastYear) {
        Calendar initial = guide.birthday();
        date = LocalDate.of(initial.get(Calendar.YEAR), initial.get(Calendar.MONTH) + 1,
                initial.get(Calendar.DAY_OF_MONTH));
        this.lastYear = lastYear;
        onSelection = day -> guide.setBirthday(day.getYear(), day.getMonthValue() - 1,
                day.getDayOfMonth());
        modal = false;
    }

    BirthdayWheel(LocalDate initial, int lastYear) {
        date = initial;
        this.lastYear = lastYear;
        onSelection = day -> { };
        modal = true;
    }

    LocalDate date() {
        return date;
    }

    long revision() { return revision; }

    int rows() {
        return modal ? 7 : 5;
    }

    int value(int field) {
        if (field == Calendar.YEAR) return date.getYear();
        if (field == Calendar.MONTH) return date.getMonthValue();
        return date.getDayOfMonth();
    }

    int min(int field) {
        return field == Calendar.YEAR ? 1900 : 1;
    }

    int max(int field) {
        if (field == Calendar.YEAR) return lastYear;
        if (field == Calendar.MONTH) return 12;
        return date.lengthOfMonth();
    }

    void release(int field, int origin, int target, int step) {
        release(field, origin, target, step, date);
    }

    void release(int field, int origin, int target, int step, LocalDate base) {
        // A positive finger displacement scrolls toward a lower value.
        select(base, field, origin - target / step);
    }

    void select(int field, int number) {
        select(date, field, number);
    }

    private void select(LocalDate base, int field, int number) {
        number = Math.max(min(field), Math.min(max(field), number));
        // withYear/withMonth clamp the day to the last valid civil day without rollover.
        if (field == Calendar.YEAR) select(base.withYear(number));
        else if (field == Calendar.MONTH) select(base.withMonth(number));
        else select(base.withDayOfMonth(number));
    }

    void select(LocalDate day) {
        if (day.getYear() < min(Calendar.YEAR) || day.getYear() > lastYear) return;
        date = day;
        revision++;
        onSelection.accept(date);
    }

    static boolean useEditor(int desired, int available, boolean assisted,
            boolean hardwareKeys, boolean enlarged) {
        return assisted || hardwareKeys || enlarged || desired > available;
    }

    int height(int fontHeight, int gap, int limit) {
        int arc = rows() * fontHeight + (rows() - 1) * gap;
        return Math.min(limit, (int) (2 * arc / Math.PI));
    }

    static int snap(int drag, int projected, int step, int min, int max) {
        int remainder = projected % step;
        int result = projected - remainder;
        // L3 WheelPicker.o(I) uses the current drag sign even when a fling crosses zero.
        if (Math.abs(remainder) > step / 2) result += drag < 0 ? -step : step;
        return Math.max(min, Math.min(max, result));
    }

    static float angle(int offset, int baseline) {
        float fraction = (baseline - Math.abs(offset)) / (float) baseline;
        return -90f * Integer.signum(offset) * Math.min(1f, 1f - fraction);
    }

    static int rise(float angle, int radius) {
        return (int) (radius * Math.sin(Math.toRadians((int) angle)));
    }

    static int depth(float angle, int radius) {
        return (int) (radius - radius * Math.cos(Math.toRadians((int) angle)));
    }

    static int alpha(int offset, int baseline) {
        return (int) (Math.max(0, baseline - Math.abs(offset)) / (float) baseline * 255f);
    }
}
