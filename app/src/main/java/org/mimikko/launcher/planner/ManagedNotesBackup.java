package org.mimikko.launcher.planner;

import android.content.Context;
import java.io.IOException;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;

/** Private managed copy bridge to the same ordinary Notes owner used by the Notes-only flow. */
public final class ManagedNotesBackup {
    private ManagedNotesBackup() {}

    /** One review visit. Retirement never blocks the Activity behind a file or DB operation. */
    public static final class Lease {
        private static final int OPEN = 0, RETIRED = 1, CLAIMED = 2;
        private final AtomicInteger state = new AtomicInteger(OPEN);
        private final AtomicBoolean bound = new AtomicBoolean();

        private void bind() throws IOException {
            check();
            if (!bound.compareAndSet(false, true)) throw new IOException("Notes owner already bound");
        }

        public void retire() { state.compareAndSet(OPEN, RETIRED); }

        public void check() throws IOException {
            if (state.get() != OPEN) throw new IOException("Notes owner retired");
        }

        /** At the exact private publication or transaction admission, never at review. */
        public void claim() throws IOException {
            if (!bound.get() || !state.compareAndSet(OPEN, CLAIMED)) {
                throw new IOException("Notes owner no longer admitted");
            }
        }

        void requireClaimed() throws IOException {
            if (state.get() != CLAIMED) throw new IOException("Notes copy was not published");
        }
    }

    public interface Publication {
        void write(ManagedNotesArchive archive, Lease owner) throws IOException;
    }

    /** Reviewed counts only until a fresh explicit save enters the private publication fence. */
    public static final class Capture {
        private final Planner planner;
        private final Planner.NotesExport offer;
        private final Lease owner;
        private final AtomicBoolean attempted = new AtomicBoolean();

        private Capture(Planner planner, Planner.NotesExport offer, Lease owner) {
            this.planner = planner;
            this.offer = offer;
            this.owner = owner;
        }

        public int folders() { return offer.archive.folders; }
        public int memos() { return offer.archive.memos; }
        public int checklists() { return offer.archive.checklists; }

        public void publish(Publication write) throws IOException {
            if (!attempted.compareAndSet(false, true)) throw new IOException("Notes review already consumed");
            try {
                planner.publishManagedNotes(offer, owner, write);
            } finally {
                owner.retire();
            }
        }
    }

    /** A reviewed, one-use additive restore. Nothing is written by inspecting or cancelling it. */
    public static final class Preview {
        private final Planner planner;
        private final NotebookBackupStore.Offer offer;
        private final Lease owner;
        private final AtomicBoolean attempted = new AtomicBoolean();

        private Preview(Planner planner, NotebookBackupStore.Offer offer, Lease owner) {
            this.planner = planner;
            this.offer = offer;
            this.owner = owner;
        }

        public int folders() { return offer.archive.folders; }
        public int memos() { return offer.archive.memos; }
        public int checklists() { return offer.archive.checklists; }
        public String memoFolder() { return offer.memoFolder; }
        public String checklistFolder() { return offer.checklistFolder; }

        public void restore() throws IOException {
            if (!attempted.compareAndSet(false, true)) throw new IOException("Notes review already consumed");
            try {
                planner.restoreManagedNotes(offer, owner);
            } finally {
                owner.retire();
            }
        }
    }

    public static Capture capture(Context context, Lease owner) throws IOException {
        owner.bind();
        try {
            Planner planner = Planner.get(context);
            Planner.NotesExport offer = planner.captureManagedNotes(owner);
            owner.check();
            return new Capture(planner, offer, owner);
        } catch (IOException | RuntimeException failed) {
            owner.retire();
            throw failed;
        }
    }

    public static Preview preview(Context context, ManagedNotesArchive archive, String label, Lease owner)
            throws IOException {
        owner.bind();
        try {
            Planner planner = Planner.get(context);
            NotebookBackupStore.Offer offer = planner.previewManagedNotes(archive.archive, label, owner);
            owner.check();
            return new Preview(planner, offer, owner);
        } catch (IOException | RuntimeException failed) {
            owner.retire();
            throw failed;
        }
    }
}
