package org.mimikko.launcher.assistant;

/** L3 bap.eM: six fallback periods, not the seven buckets of GreetingHelper.mb. */
final class WelcomeTime {
    static final long DURATION_MS = 5000;

    static int period(int hour) {
        if (hour < 4) return 0;
        if (hour < 6) return 1;
        if (hour < 11) return 2;
        if (hour < 13) return 3;
        if (hour < 16) return 4;
        return 5;
    }

    static long remaining(long detachedMillis) {
        return Math.max(0, DURATION_MS - detachedMillis);
    }
}
