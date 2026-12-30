package com.android.launcher3;

import java.io.IOException;

/** UI-owned options, preview and acknowledgement for one verified M160 source. */
final class DesktopRestoreSession {
    enum Step { LOADING, OPTIONS, CHECKING, REVIEW, APPLYING, COMPLETE, PARTIAL, UNREADABLE }
    enum Back { OPTIONS, LEAVE, STAY }

    // The session owns one opaque, cancelable Notes preview; the data/store bridge stays outside
    // this pure desktop state machine. No preview is an authorization to write.
    interface NotesSource { NotesWork begin(); }
    interface NotesWork {
        NotesReview review() throws IOException;
        void retire();
    }
    interface NotesReview {
        int folders();
        int memos();
        int checklists();
        String memoFolder();
        String checklistFolder();
        void restore() throws IOException;
    }

    static final class Plan {
        final DesktopSnapshot desired, desktop;
        final NotesWork notes;
        private int committed;
        private boolean dispatched, notesRetired;
        private NotesReview notesPreview;
        private DesktopStore.Preview prior;
        private int restorable;
        private Integer wallpaperId;

        private Plan(DesktopSnapshot desired, NotesWork notes) throws IOException {
            this.desired = desired;
            this.notes = notes;
            int scope = desired == null ? 0 : desired.sections & DesktopSnapshot.BOTH;
            desktop = scope == 0 ? null : desired.select(scope);
        }
        boolean includes(int section) {
            return section == DesktopSnapshot.NOTES ? notes != null
                    : desired != null && desired.includes(section);
        }
        int committedSections() { return committed; }
        NotesReview notesPreview() { return notesPreview; }
        void retireNotes() {
            if (notes != null && !notesRetired) {
                notesRetired = true;
                notes.retire();
            }
        }
        DesktopStore.Preview prior() { return prior; }
        int wallpaperId() {
            if (wallpaperId == null) throw new IllegalStateException("Wallpaper was not reviewed");
            return wallpaperId;
        }
        int sections() { return restorable; }
        boolean needsWidgets() {
            return (restorable & DesktopSnapshot.HOME) != 0 && desired != null && desired.needsWidgets;
        }
    }

    private Step step = Step.LOADING;
    private DesktopSnapshot source;
    private NotesSource sourceNotes;
    private int selected;
    private Plan current;
    private boolean retry;

    Step step() { return step; }
    int available() { return (source == null ? 0 : source.sections) | (sourceNotes == null ? 0 : DesktopSnapshot.NOTES); }
    int selected() { return selected; }
    Plan plan() { return current; }
    boolean retry() { return retry; }

    boolean loaded(DesktopSnapshot validated) {
        return loaded(validated, null);
    }

    boolean loaded(DesktopSnapshot validated, NotesSource notes) {
        if (step != Step.LOADING || validated == null && notes == null) return false;
        source = validated;
        sourceNotes = notes;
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
                && section != DesktopSnapshot.SETTINGS && section != DesktopSnapshot.WALLPAPER
                && section != DesktopSnapshot.NOTES)
                || (available() & section) == 0) return false;
        selected = checked ? selected | section : selected & ~section;
        return true;
    }

    Plan review() {
        if (step != Step.OPTIONS || selected == 0) return null;
        try {
            int desktopScope = selected & ~DesktopSnapshot.NOTES;
            DesktopSnapshot projected = desktopScope == 0 ? null : source.select(desktopScope);
            current = new Plan(projected, (selected & DesktopSnapshot.NOTES) == 0 ? null : sourceNotes.begin());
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
        completeReview(plan);
        return true;
    }

    boolean reviewedWallpaper(Plan plan, int systemId) {
        if (step != Step.CHECKING || plan == null || plan != current
                || !plan.includes(DesktopSnapshot.WALLPAPER) || plan.wallpaperId != null) return false;
        plan.wallpaperId = systemId;
        plan.restorable |= DesktopSnapshot.WALLPAPER;
        completeReview(plan);
        return true;
    }

    boolean reviewedNotes(Plan plan, NotesReview preview) {
        if (step != Step.CHECKING || plan == null || plan != current
                || plan.notes == null || preview == null || plan.notesPreview != null) return false;
        plan.notesPreview = preview;
        plan.restorable |= DesktopSnapshot.NOTES;
        completeReview(plan);
        return true;
    }

    private void completeReview(Plan plan) {
        if ((plan.desktop == null || plan.prior != null)
                && (!plan.includes(DesktopSnapshot.WALLPAPER) || plan.wallpaperId != null)
                && (plan.notes == null || plan.notesPreview != null)) step = Step.REVIEW;
    }

    boolean interruptNotes() {
        if (current == null || current.notes == null) return false;
        current.retireNotes();
        if (step == Step.CHECKING || step == Step.REVIEW) {
            retryOptions();
            return true;
        }
        return false; // An already admitted transaction may report its actual outcome.
    }

    void retire() { if (current != null) current.retireNotes(); }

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

    boolean beginApply(Plan plan) {
        if (step != Step.APPLYING || plan == null || plan != current || plan.dispatched) return false;
        plan.dispatched = true;
        return true;
    }

    boolean desktopCommitted(Plan plan) {
        return committed(plan, DesktopSnapshot.BOTH);
    }

    boolean wallpaperCommitted(Plan plan) { return committed(plan, DesktopSnapshot.WALLPAPER); }
    boolean notesCommitted(Plan plan) { return committed(plan, DesktopSnapshot.NOTES); }

    private boolean committed(Plan plan, int category) {
        if (step != Step.APPLYING || plan != current || plan == null) return false;
        int selected = plan.sections() & category;
        if (selected == 0 || (plan.committed & selected) != 0) return false;
        plan.committed |= selected;
        return true;
    }

    boolean applied(Plan plan, boolean success) {
        if (step != Step.APPLYING || plan == null || plan != current) return false;
        if (success && plan.notes != null && plan.committed != plan.restorable) return false;
        plan.retireNotes();
        if (success) step = Step.COMPLETE;
        else if (plan.committed != 0) step = Step.PARTIAL;
        else retryOptions();
        return true;
    }

    Back back() {
        if (step == Step.APPLYING) return Back.STAY;
        if (step == Step.CHECKING || step == Step.REVIEW) {
            current.retireNotes();
            current = null;
            step = Step.OPTIONS;
            return Back.OPTIONS;
        }
        return Back.LEAVE;
    }

    private void retryOptions() {
        if (current != null) current.retireNotes();
        current = null;
        retry = true;
        step = Step.OPTIONS;
    }
}
