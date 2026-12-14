package org.mimikko.launcher;

/** awi.kg and aX: throttleFirst on one bound guide control, not the entire wizard. */
final class GuideClickGate {
    private static final long WINDOW_MS = 1000;
    private long acceptedAt = -WINDOW_MS;

    boolean accept(long uptime) {
        if (uptime - acceptedAt < WINDOW_MS) return false;
        acceptedAt = uptime;
        return true;
    }
}
