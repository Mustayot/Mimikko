package org.mimikko.launcher.planner;

/** Recovered WeekRepeatPicker.e/onTouch. Only UP publishes a swept selection. */
final class WeekSweep {
    private final int[] left = new int[7];
    private final int[] right = new int[7];
    private int committed;
    private int preview;
    private int origin = -1;
    private int direction;
    private float startX;
    private float startY;

    WeekSweep(int week) {
        if ((week & ~Recurrence.EVERY_DAY) != 0) throw new IllegalArgumentException();
        committed = preview = week;
    }

    int committed() {
        return committed;
    }

    int preview() {
        return preview;
    }

    void bounds(int index, int start, int end) {
        left[index] = start;
        right[index] = end;
    }

    void down(int index, float x, float y) {
        preview = committed ^ Recurrence.bit(index);
        origin = index;
        direction = 0;
        startX = x;
        startY = y;
    }

    void move(float x, float y, int height) {
        if (origin < 0) return;
        int next = x > startX ? 1 : x < startX ? -1 : 0;
        if (direction != 0 && direction != next) preview ^= Recurrence.bit(origin);
        direction = next;

        // RectF.intersect uses strict edge comparisons, even for a horizontal sweep.
        // For non-origin cells the two XORs reduce to initial state XOR current overlap.
        int changed = 0;
        for (int i = 0; i < 7; i++) {
            if (i == origin) continue;
            if (left[i] < Math.max(x, startX) && Math.min(x, startX) < right[i]
                    && 0 < Math.max(y, startY) && Math.min(y, startY) < height) changed |= Recurrence.bit(i);
        }
        int anchor = Recurrence.bit(origin);
        preview = (preview & anchor) | ((committed ^ changed) & ~anchor);
    }

    void up() {
        committed = preview;
        origin = -1;
    }

    void cancel() {
        preview = committed;
        origin = -1;
    }

    void toggle(int index) {
        cancel();
        committed = preview = committed ^ Recurrence.bit(index);
    }
}
