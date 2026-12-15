package org.mimikko.launcher.companion;

import java.time.LocalTime;
import java.util.List;
import java.util.Objects;

/** The L3 character session's time-code and idle choices. No scheduler or system clock reads. */
final class ClassicActionTiming {
    private static final long SLEEP_DELAY_MILLIS = 20_000;

    static final class Band {
        private final LocalTime start;
        private final LocalTime end;
        private final String code;

        Band(LocalTime start, LocalTime end, String code) {
            this.start = Objects.requireNonNull(start);
            this.end = Objects.requireNonNull(end);
            this.code = Objects.requireNonNull(code);
        }

        private boolean matches(LocalTime local) {
            int hour = local.getHour(), minute = local.getMinute();
            int first = start.getHour(), last = end.getHour();
            // TimeCodeFinder tests endpoints independently, using hours and minutes only.
            return first < hour && hour < last
                    || first == hour && start.getMinute() < minute
                    || last == hour && minute < end.getMinute();
        }
    }

    private final Band[] schedule;
    private long lastWakeOrEntry;

    ClassicActionTiming(List<Band> schedule) {
        this.schedule = schedule.toArray(new Band[0]);
        for (Band band : this.schedule) Objects.requireNonNull(band);
    }

    static boolean sleeping(LocalTime local) {
        return local.getHour() < 6 || local.getHour() >= 23;
    }

    String timeCode(LocalTime local) {
        for (Band band : schedule) {
            if (band.matches(local)) return band.code;
        }
        return "";
    }

    /** Record an L3 wake redirect request even if the action later fails admission. */
    void noteWakeRequest(long elapsedMillis) {
        lastWakeOrEntry = elapsedMillis;
    }

    /** Called by the owner only when choosing a new idle action. Time is elapsed realtime, not UTC. */
    String idleAction(LocalTime local, long elapsedMillis) {
        if (!sleeping(local)) {
            lastWakeOrEntry = 0;
            return "idle";
        }
        if (lastWakeOrEntry != 0 && elapsedMillis - lastWakeOrEntry >= SLEEP_DELAY_MILLIS) {
            return "sleep_idle";
        }
        if (lastWakeOrEntry == 0) lastWakeOrEntry = elapsedMillis;
        return "sleeping";
    }
}
