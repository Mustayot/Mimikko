package com.android.launcher3;

import android.content.Context;
import org.mimikko.launcher.planner.ManagedNotesBackup;
import java.io.IOException;

/** One M161 Notes-inclusive visit; prepare cannot publish and only reviewed explicit Save admits a commit. */
final class ManagedBackupCreate {
    enum Step { PREPARING, REVIEW, SAVING, RETIRED }
    final LocalBackupRequest request;
    final ManagedNotesBackup.Lease owner = new ManagedNotesBackup.Lease();
    private Step step = Step.PREPARING;
    private Prepared prepared;

    static final class Prepared {
        private final ManagedBackupCreate job;
        private final DesktopSnapshot desktop;
        private final ManagedNotesBackup.Capture notes;
        private Prepared(ManagedBackupCreate job, DesktopSnapshot desktop, ManagedNotesBackup.Capture notes) {
            this.job = job;
            this.desktop = desktop;
            this.notes = notes;
        }
        int folders() { return notes.folders(); }
        int memos() { return notes.memos(); }
        int checklists() { return notes.checklists(); }
    }

    static final class Commit {
        private final Prepared reviewed;
        private Commit(Prepared reviewed) { this.reviewed = reviewed; }
        void save(ManagedBackupShelf shelf) throws IOException {
            shelf.saveNotes(reviewed.job.request, reviewed.desktop, reviewed.notes);
        }
    }

    ManagedBackupCreate(LocalBackupRequest request) {
        if ((request.sections & DesktopSnapshot.NOTES) == 0) throw new IllegalArgumentException();
        this.request = request;
    }

    Step step() { return step; }

    Prepared prepare(Context app, DesktopSnapshot copy) throws IOException {
        owner.check();
        if ((request.sections & ~DesktopSnapshot.NOTES) != (copy == null ? 0 : copy.sections)) {
            throw new IOException("Backup scope changed");
        }
        return new Prepared(this, copy, ManagedNotesBackup.capture(app, owner));
    }

    boolean reviewed(Prepared result) {
        if (step != Step.PREPARING || result == null || result.job != this) return false;
        try { owner.check(); } catch (IOException retired) { return false; }
        prepared = result;
        step = Step.REVIEW;
        return true;
    }

    Commit authorize() {
        if (step != Step.REVIEW) return null;
        try { owner.check(); } catch (IOException retired) { return null; }
        step = Step.SAVING;
        Commit commit = new Commit(prepared);
        prepared = null;
        return commit;
    }

    void retire() {
        owner.retire();
        prepared = null;
        step = Step.RETIRED;
    }
}
