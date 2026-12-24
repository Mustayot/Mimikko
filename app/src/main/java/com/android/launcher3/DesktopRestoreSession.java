package com.android.launcher3;

import java.io.IOException;

/** UI-owned options, preview and acknowledgement for one verified M160 source. */
final class DesktopRestoreSession {
    enum Step { LOADING, OPTIONS, CHECKING, REVIEW, APPLYING, COMPLETE, PARTIAL, UNREADABLE }
    enum Back { OPTIONS, LEAVE, STAY }

    static final class Plan {
        final DesktopSnapshot desired, desktop;
        private boolean desktopCommitted;
        private DesktopStore.Preview prior;
        private int restorable;
        private Integer wallpaperId;

        private Plan(DesktopSnapshot desired) throws IOException {
            this.desired = desired;
            int scope = desired.sections & DesktopSnapshot.BOTH;
            desktop = scope == 0 ? null : desired.select(scope);
        }
        int committedSections() { return desktopCommitted ? restorable & DesktopSnapshot.BOTH : 0; }
        DesktopStore.Preview prior() { return prior; }
        int wallpaperId() {
            if (wallpaperId == null) throw new IllegalStateException("Wallpaper was not reviewed");
            return wallpaperId;
        }
        int sections() { return restorable; }
        boolean needsWidgets() {
            return (restorable & DesktopSnapshot.HOME) != 0 && desired.needsWidgets;
        }
    }

    private Step step = Step.LOADING;
    private DesktopSnapshot source;
    private int selected;
    private Plan current;
    private boolean retry;

    Step step() { return step; }
    int available() { return source == null ? 0 : source.sections; }
    int selected() { return selected; }
    Plan plan() { return current; }
    boolean retry() { return retry; }

    boolean loaded(DesktopSnapshot validated) {
        if (step != Step.LOADING || validated == null) return false;
        source = validated;
        selected = available();
        step = Step.OPTIONS;
        return true;
    }

    boolean unreadable() {
        if (step != Step.LOADING) return false;
        step = Step.UNREADABLE;
        return true;
    }

    boolean select(int section, boolean checked) {
        if (step != Step.OPTIONS || (section != DesktopSnapshot.HOME
                && section != DesktopSnapshot.SETTINGS && section != DesktopSnapshot.WALLPAPER)
                || (available() & section) == 0) return false;
        selected = checked ? selected | section : selected & ~section;
        return true;
    }

    Plan review() {
        if (step != Step.OPTIONS || selected == 0) return null;
        try {
            current = new Plan(source.select(selected));
        } catch (IOException invalid) {
            return null;
        }
        retry = false;
        step = Step.CHECKING;
        return current;
    }

    boolean reviewed(Plan plan, DesktopStore.Preview prior) {
        if (step != Step.CHECKING || plan == null || plan != current || prior == null
                || plan.desktop == null || plan.prior != null) return false;
        plan.prior = prior;
        plan.restorable |= plan.desktop.restorableSections(prior.matches.keySet());
        if (!plan.desired.includes(DesktopSnapshot.WALLPAPER) || plan.wallpaperId != null) step = Step.REVIEW;
        return true;
    }

    boolean reviewedWallpaper(Plan plan, int systemId) {
        if (step != Step.CHECKING || plan == null || plan != current
                || !plan.desired.includes(DesktopSnapshot.WALLPAPER) || plan.wallpaperId != null) return false;
        plan.wallpaperId = systemId;
        plan.restorable |= DesktopSnapshot.WALLPAPER;
        if (plan.desktop == null || plan.prior != null) step = Step.REVIEW;
        return true;
    }

    boolean checkFailed(Plan plan) {
        if (step != Step.CHECKING || plan == null || plan != current) return false;
        retryOptions();
        return true;
    }

    Plan authorize() {
        if (step != Step.REVIEW || current.sections() == 0) return null;
        step = Step.APPLYING;
        return current;
    }

    boolean desktopCommitted(Plan plan) {
        if (step != Step.APPLYING || plan != current || plan == null || plan.desktopCommitted
                || (plan.sections() & DesktopSnapshot.BOTH) == 0) return false;
        plan.desktopCommitted = true;
        return true;
    }

    boolean applied(Plan plan, boolean success) {
        if (step != Step.APPLYING || plan == null || plan != current) return false;
        if (success) step = Step.COMPLETE;
        else if (plan.desktopCommitted) step = Step.PARTIAL;
        else retryOptions();
        return true;
    }

    Back back() {
        if (step == Step.APPLYING) return Back.STAY;
        if (step == Step.CHECKING || step == Step.REVIEW) {
            current = null;
            step = Step.OPTIONS;
            return Back.OPTIONS;
        }
        return Back.LEAVE;
    }

    private void retryOptions() {
        current = null;
        retry = true;
        step = Step.OPTIONS;
    }
}
