package org.mimikko.launcher.assistant;

/** L3 GreetingHelper.mb buckets and UserCardPresenter's entry/tap/date cycle. */
final class ServiceGreetingPolicy {
    private static final int[] START = {23, 6, 8, 11, 13, 17, 19};
    private static final int[] END = {6, 8, 11, 13, 17, 19, 23};
    static final int BUCKETS = START.length;

    private int period = -1;
    private boolean pending;
    private boolean active;
    private boolean welcoming;
    private boolean original;
    private long deadline;

    static int periodAt(int hour) {
        if (hour < 0 || hour > 23) throw new IllegalArgumentException("Hour outside local clock");
        for (int i = 0; i < BUCKETS; i++) {
            if (START[i] < END[i] ? hour >= START[i] && hour < END[i]
                    : hour >= START[i] || hour < END[i]) return i;
        }
        throw new AssertionError("Unmapped greeting hour");
    }

    static boolean matchesBucket(int type, int start, int end) {
        return type >= 0 && type < BUCKETS && START[type] == start && END[type] == end;
    }

    /** Uniform draw over all but the last index; original valid default index is zero. */
    static int choose(int size, int previous, int draw) {
        if (size < 1) throw new IllegalArgumentException("Empty greeting group");
        if (size == 1) return 0;
        int last = previous >= 0 && previous < size ? previous : 0;
        if (draw < 0 || draw >= size - 1) throw new IllegalArgumentException("Invalid greeting draw");
        return draw >= last ? draw + 1 : draw;
    }

    void enter(int hour, boolean original, long now) {
        if (active) return;
        active = true;
        this.original = original;
        updateHour(hour);
        if (original && pending) show(now);
    }

    void updateHour(int hour) {
        if (!active) return;
        int next = original ? periodAt(hour) : WelcomeTime.period(hour);
        if (next == period) return;
        period = next;
        // The source arms the new period on clock change, but consumes it
        // on the next settled Services entry, not during the date view.
        pending = original;
    }

    void tap(long now) {
        if (!active) return;
        if (welcoming) welcoming = false;
        else show(now);
    }

    private void show(long now) {
        pending = false;
        welcoming = true;
        deadline = now + WelcomeTime.DURATION_MS;
    }

    void leave() {
        active = false;
        welcoming = false;
    }

    boolean expire(long now) {
        if (!active || !welcoming || now < deadline) return false;
        welcoming = false;
        return true;
    }

    boolean active() { return active; }
    boolean welcoming() { return welcoming; }
    int period() { return period; }
    long remaining(long now) { return welcoming ? Math.max(0, deadline - now) : 0; }
}
