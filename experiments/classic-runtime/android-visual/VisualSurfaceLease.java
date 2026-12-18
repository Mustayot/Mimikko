package org.mimikko.launcher.companion;

import java.io.IOException;
import java.util.Arrays;

/** One TextureView surface lifetime. Only beforeSwap runs on the worker. */
final class VisualSurfaceLease {
    static final int COPY_START_A = 0xffdb136f;
    static final int COPY_START_B = 0xff1685c7;

    private volatile boolean swapStarted;
    private boolean updateQueued, frameReady, returned, destroyed;
    private long initialTimestamp;

    void begin(long timestamp) { initialTimestamp = timestamp; }
    void beforeSwap() { swapStarted = true; }

    void updated() {
        if (!destroyed && swapStarted) updateQueued = true;
    }

    boolean inspectable(boolean current, long latchedTimestamp) {
        return current && !destroyed && frameReady && updateQueued
                && latchedTimestamp > 0 && latchedTimestamp > initialTimestamp;
    }

    /** Differently initialized destinations must contain the same frame, including alpha. */
    static int copiedVisible(int[] first, int[] second) throws IOException {
        if (!Arrays.equals(first, second)) throw new IOException("TextureView copy did not write the same frame");
        int visible = 0;
        for (int pixel : first) if ((pixel >>> 24) != 0) visible++;
        return visible;
    }

    /** True means TextureView may release now. False transfers release to returnedOnUi. */
    boolean destroyed() {
        destroyed = true;
        return returned;
    }

    /** A persistent GL owner may finish the first swap before releasing its texture lease. */
    void frameReadyOnUi() { frameReady = true; }

    /** True exactly once if TextureView transferred ownership before the worker returned. */
    boolean returnedOnUi() {
        if (returned) return false;
        returned = true;
        frameReadyOnUi();
        return destroyed;
    }
}
