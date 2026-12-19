package org.mimikko.launcher.companion;

import java.util.Arrays;

/** Measurements on one uninterrupted presentation; audio position is not audible output. */
final class PlaybackEvidence {
    private int[] before;
    private long priorStamp;
    private Object request;
    private int firstPosition;
    boolean changed, advanced;

    void before(long stamp, int[] pixels) {
        if (stamp <= 0 || pixels == null) return;
        priorStamp = stamp;
        before = pixels.clone();
    }

    void during(long stamp, int[] pixels) {
        if (before != null && pixels != null && stamp > priorStamp && !Arrays.equals(before, pixels)) changed = true;
    }

    void position(Object token, int ms) {
        if (token == null || ms < 0) return;
        if (request != token) {
            request = token;
            firstPosition = ms;
        } else if (ms > firstPosition) advanced = true;
    }
}
