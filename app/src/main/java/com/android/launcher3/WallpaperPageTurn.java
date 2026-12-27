package com.android.launcher3;

/** Own an explicit native page turn until its exact target settles. */
final class WallpaperPageTurn {
    private final Runnable revokePrior;
    private Object origin, target;
    private boolean releasing;
    private Navigation navigation;

    static final class Navigation {
        private final Object from, to;
        private boolean matched;

        private Navigation(Object from, Object to) {
            this.from = from;
            this.to = to;
        }
    }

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

    void expect(Object current, Object next, boolean immediate) {
        revokePrior.run();
        target = releasing && current == origin && next != origin ? next : null;
        if (navigation != null) {
            navigation.matched = !immediate && current == navigation.from && next == navigation.to;
        }
    }

    Navigation beginNavigation(Object from, Object to) {
        if (origin != null || releasing || navigation != null || from == null || to == null || from == to) {
            return null;
        }
        return navigation = new Navigation(from, to);
    }

    void finishNavigation(Navigation receipt, boolean handled) {
        if (receipt == null || navigation != receipt) return;
        navigation = null;
        if (handled && receipt.matched) target = receipt.to;
    }

    void finishRelease() {
        releasing = false;
        origin = null;
    }

    boolean take(Object current, Object next, boolean moving, boolean allowed) {
        if (target == null || releasing || navigation != null) return false;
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
        navigation = null;
        releasing = false;
    }
}
