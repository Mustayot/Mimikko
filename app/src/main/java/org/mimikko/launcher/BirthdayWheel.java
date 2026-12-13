package org.mimikko.launcher;

import java.util.Calendar;

/** M143.3: one-based wheel values; no conversion of a chosen date to an instant. */
final class BirthdayWheel {
    static final int ROWS = 5;
    private final GuidePresenter guide;
    private final Calendar date;
    private final int lastYear;

    BirthdayWheel(GuidePresenter guide, int lastYear) {
        this.guide = guide;
        this.date = guide.birthday();
        this.lastYear = lastYear;
    }

    int value(int field) {
        return date.get(field) + (field == Calendar.MONTH ? 1 : 0);
    }

    int min(int field) {
        return field == Calendar.YEAR ? 1900 : 1;
    }

    int max(int field) {
        if (field == Calendar.YEAR) return lastYear;
        if (field == Calendar.MONTH) return 12;
        return date.getActualMaximum(Calendar.DAY_OF_MONTH);
    }

    void release(int field, int origin, int target, int step) {
        // A positive finger displacement scrolls toward a lower value.
        select(field, origin - target / step);
    }

    void select(int field, int number) {
        number = Math.max(min(field), Math.min(max(field), number));
        int day = field == Calendar.DAY_OF_MONTH ? number : value(Calendar.DAY_OF_MONTH);
        // Set day one before changing the month: Calendar would roll Jan 31 into March.
        date.set(Calendar.DAY_OF_MONTH, 1);
        if (field == Calendar.YEAR) date.set(field, number);
        if (field == Calendar.MONTH) date.set(field, number - 1);
        date.set(Calendar.DAY_OF_MONTH, Math.min(day, max(Calendar.DAY_OF_MONTH)));
        guide.setBirthday(date.get(Calendar.YEAR), date.get(Calendar.MONTH),
                date.get(Calendar.DAY_OF_MONTH));
    }

    static boolean useEditor(int desired, int available, boolean assisted,
            boolean hardwareKeys, boolean enlarged) {
        return assisted || hardwareKeys || enlarged || desired > available;
    }

    static int height(int fontHeight, int gap, int limit) {
        int arc = ROWS * fontHeight + (ROWS - 1) * gap;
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
