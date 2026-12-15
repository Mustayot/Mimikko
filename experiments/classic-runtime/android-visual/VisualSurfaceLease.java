package org.mimikko.launcher.companion;

/** One TextureView surface lifetime. Only beforeSwap runs on the worker. */
final class VisualSurfaceLease {
    private volatile boolean swapStarted;
    private boolean updated, returned, destroyed;

    void beforeSwap() { swapStarted = true; }

    void updated(long producerTimestamp) {
        if (!destroyed && swapStarted && producerTimestamp > 0) updated = true;
    }

    boolean inspectable() { return !destroyed && returned && updated; }

    /** True means TextureView may release now. False transfers release to returnedOnUi. */
    boolean destroyed() {
        destroyed = true;
        return returned;
    }

    /** True exactly once if TextureView transferred ownership before the worker returned. */
    boolean returnedOnUi() {
        if (returned) return false;
        returned = true;
        return destroyed;
    }
}
