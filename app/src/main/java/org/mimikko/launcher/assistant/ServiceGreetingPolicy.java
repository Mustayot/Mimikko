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
    private Clipped clipped;
    private long detachedAt = -1;
    private long returnDeadline;

    private static final class Clipped {
        final boolean welcoming;
        final long deadline;

        Clipped(boolean welcoming, long deadline) {
            this.welcoming = welcoming;
            this.deadline = deadline;
        }

        boolean expired(long now) {
            return deadline != 0 && now >= deadline;
        }
    }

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

    /** True only when this entry starts a new greeting, not when it restores a face. */
    boolean enter(int hour, boolean original, long now) {
        if (active) return false;
        active = true;
        Clipped sameFace = clipped;
        discardClipped();
        this.original = original;
        updateHour(hour);
        long resumeUntil = returnDeadline;
        returnDeadline = 0;
        if (sameFace != null) {
            // Clipping an attached row is not a new Services visit.
            if (!sameFace.expired(now)) {
                welcoming = sameFace.welcoming;
                deadline = sameFace.deadline;
            }
            return false;
        }
        if (original && pending) {
            show(now);
            return true;
        }
        if (resumeUntil > now) {
            welcoming = true;
            deadline = resumeUntil;
        }
        return false;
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
        if (welcoming) {
            welcoming = false;
            deadline = 0;
        } else show(now);
    }

    void manualPage(boolean welcome, long now) {
        if (!active) return;
        // In L3 only presenter tap/entry starts the delayed return, not a native page selection.
        welcoming = welcome;
        if (deadline <= now) deadline = 0;
    }

    private void show(long now) {
        pending = false;
        welcoming = true;
        deadline = now + WelcomeTime.DURATION_MS;
    }

    void leave() {
        active = false;
        welcoming = false;
        deadline = 0;
        discardClipped();
        detachedAt = -1;
        returnDeadline = 0;
    }

    void clip() {
        Clipped sameFace = new Clipped(welcoming, deadline);
        leave();
        clipped = sameFace;
    }

    void discardClipped() {
        clipped = null;
    }

    void detach(long now, long elapsed) {
        // A second RecyclerView detach can occur before the retained face has
        // ever drawn. It is still the same face until its first return expires.
        boolean returnToGreeting = (active && welcoming && (deadline == 0 || now < deadline))
                || (clipped != null && clipped.welcoming && !clipped.expired(now))
                || now < returnDeadline;
        leave();
        if (returnToGreeting) detachedAt = elapsed;
    }

    void reattach(long now, long elapsed) {
        if (detachedAt < 0) return;
        // UserCardPresenter.ajF restarts the return delay at attachment, less the
        // elapsed (not UI uptime) spent detached. Waiting to become visible does
        // not replenish it.
        long away = Math.max(0, elapsed - detachedAt);
        detachedAt = -1;
        if (away < WelcomeTime.DURATION_MS) returnDeadline = now + WelcomeTime.DURATION_MS - away;
    }

    boolean expire(long now) {
        if (!timed() || now < deadline) return false;
        deadline = 0;
        boolean changed = welcoming;
        welcoming = false;
        return changed;
    }

    boolean active() { return active; }
    boolean welcoming() { return welcoming; }
    int period() { return period; }
    boolean timed() { return active && deadline > 0; }
    long remaining(long now) { return timed() ? Math.max(0, deadline - now) : 0; }
}
