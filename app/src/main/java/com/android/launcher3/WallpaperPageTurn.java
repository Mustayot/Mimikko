package com.android.launcher3;

/** Own a single finger release that the native pager commits to an exact different page. */
final class WallpaperPageTurn {
    private final Runnable revokePrior;
    private Object origin, target;
    private boolean releasing;

    WallpaperPageTurn(Runnable revokePrior) {
        this.revokePrior = revokePrior;
    }

    void begin(Object page) {
        // Retire the old turn before a new finger can move the native pager,
        // not only once its eventual release requests another snap.
        revokePrior.run();
        cancel();
        origin = page;
    }

    void beginRelease() {
        releasing = origin != null;
    }

    void expect(Object current, Object next) {
        revokePrior.run();
        target = releasing && current == origin && next != origin ? next : null;
    }

    void finishRelease() {
        releasing = false;
        origin = null;
    }

    boolean take(Object current, Object next, boolean moving, boolean allowed) {
        if (target == null || releasing) return false;
        if (target != next) {
            cancel();
            return false;
        }
        if (moving || current != target) return false;
        cancel();
        return allowed;
    }

    void cancel() {
        origin = target = null;
        releasing = false;
    }
}
