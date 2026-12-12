package org.mimikko.launcher.companion;

import java.time.Clock;
import java.time.LocalDate;
import java.util.HashSet;
import java.util.Set;

/** Independent v1 rules. A day is a civil date, not a 24-hour interval or a zone ID. */
final class Journal {
    static final int WINDOW = 7;
    static final int STEP = 3;

    enum Kind { STAMP, VISITS, PLAYS }

    static final class Entry {
        final Kind kind;
        final long target;

        Entry(Kind kind, long target) {
            this.kind = kind;
            this.target = target;
        }
    }

    final LocalDate today;
    final Set<Long> stamped = new HashSet<>();
    final long visits, plays;
    final Entry visitGoal, playGoal;

    Journal(Clock clock, long visits, long plays, long visitClaims, long playClaims) {
        today = LocalDate.now(clock);
        this.visits = visits;
        this.plays = plays;
        visitGoal = new Entry(Kind.VISITS, STEP * (visitClaims + 1));
        playGoal = new Entry(Kind.PLAYS, STEP * (playClaims + 1));
    }

    Entry stamp(int daysAgo) {
        return new Entry(Kind.STAMP, today.minusDays(daysAgo).toEpochDay());
    }

    boolean eligible(Entry entry) {
        switch (entry.kind) {
            case STAMP:
                long age = today.toEpochDay() - entry.target;
                return age >= 0 && age < WINDOW && !stamped.contains(entry.target);
            case VISITS: return entry.target == visitGoal.target && visits >= entry.target;
            case PLAYS: return entry.target == playGoal.target && plays >= entry.target;
            default: throw new AssertionError();
        }
    }
}
