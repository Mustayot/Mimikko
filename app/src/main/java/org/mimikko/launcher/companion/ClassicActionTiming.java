package org.mimikko.launcher.companion;

import java.time.LocalTime;
import java.util.Arrays;
import java.util.Collections;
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

        boolean matches(LocalTime local) {
            int hour = local.getHour(), minute = local.getMinute();
            int first = start.getHour(), last = end.getHour();
            // TimeCodeFinder tests endpoints independently, using hours and minutes only.
            return first < hour && hour < last
                    || first == hour && start.getMinute() < minute
                    || last == hour && minute < end.getMinute();
        }
    }

    /** Elapsed-time observation only. It holds no renderer, action, owner or timer. */
    static final class NightHistory {
        private long lastWakeOrEntry;
    }

    private final Band[] schedule;
    private final NightHistory night;

    ClassicActionTiming(List<Band> schedule) {
        this(schedule, new NightHistory());
    }

    ClassicActionTiming(List<Band> schedule, NightHistory night) {
        this.night = Objects.requireNonNull(night);
        this.schedule = schedule.toArray(new Band[0]);
        for (Band band : this.schedule) Objects.requireNonNull(band);
    }

    // L3 R.xml.times (0x7f15001c, archived res/xml/a2.xml). Keep source order and strict endpoints.
    // This is an explicit L3 selection, not a fallback for a missing or unknown L1 schedule.
    static List<Band> l3NamedActionBands() {
        return Collections.unmodifiableList(Arrays.asList(
                new Band(LocalTime.of(6, 0), LocalTime.of(9, 0), "morning"),
                new Band(LocalTime.of(11, 0), LocalTime.of(13, 0), "noon"),
                new Band(LocalTime.of(18, 0), LocalTime.of(20, 0), "night"),
                new Band(LocalTime.of(23, 0), LocalTime.of(6, 0), "latenight")));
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
        night.lastWakeOrEntry = elapsedMillis;
    }

    /** Called by the owner only when choosing a new idle action. Time is elapsed realtime, not UTC. */
    String idleAction(LocalTime local, long elapsedMillis) {
        if (!sleeping(local)) {
            night.lastWakeOrEntry = 0;
            return "idle";
        }
        if (night.lastWakeOrEntry != 0
                && elapsedMillis - night.lastWakeOrEntry >= SLEEP_DELAY_MILLIS) {
            return "sleep_idle";
        }
        if (night.lastWakeOrEntry == 0) night.lastWakeOrEntry = elapsedMillis;
        return "sleeping";
    }
}
