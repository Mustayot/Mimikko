package com.android.launcher3;

/** Own an explicit native page turn until its exact target settles. */
final class WallpaperPageTurn {
    private final Runnable revokePrior;
    private Object origin, target;
    private boolean releasing;
    private Navigation navigation;

    static final class Navigation {
        private final Object from, to, alternate;
        private Object matched;

        private Navigation(Object from, Object to, Object alternate) {
            this.from = from;
            this.to = to;
            this.alternate = alternate;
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
            navigation.matched = !immediate && current == navigation.from && next != null
                    && (next == navigation.to || next == navigation.alternate) ? next : null;
        }
    }

    Navigation beginNavigation(Object from, Object to) {
        return beginNavigation(from, to, null);
    }

    Navigation beginNavigation(Object from, Object to, Object alternate) {
        if (from == to) to = null;
        if (from == alternate) alternate = null;
        if (origin != null || releasing || navigation != null || from == null
                || (to == null && alternate == null)) return null;
        return navigation = new Navigation(from, to, alternate);
    }

    void finishNavigation(Navigation receipt, boolean handled) {
        finishNavigation(receipt, handled && receipt != null ? receipt.to : null);
    }

    void finishNavigation(Navigation receipt, Object selected) {
        if (receipt == null || navigation != receipt) return;
        navigation = null;
        if (selected != null && selected == receipt.matched) target = selected;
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
