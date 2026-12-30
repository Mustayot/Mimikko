package com.android.launcher3;

import org.mimikko.launcher.planner.ManagedNotesBackup;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.file.FileAlreadyExistsException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;

/** Unified M159 list over the two fixed app-owned roots. Private Notes never enter the share root. */
final class ManagedBackupShelf {
    private final LocalBackupShelf desktop;
    private final LocalBackupShelf notes;

    ManagedBackupShelf(File files, File noBackupFiles) {
        desktop = new LocalBackupShelf(files);
        notes = LocalBackupShelf.notes(noBackupFiles);
    }

    LocalBackupShelf desktopShelf() { return desktop; }

    private static int notesHeader(InputStream input, long size) throws IOException {
        int declared = ManagedBackupCopy.declaredSections(input, size);
        return (declared & DesktopSnapshot.NOTES) != 0 ? declared : 0;
    }

    List<LocalBackupShelf.Entry> entries() throws IOException {
        synchronized (LocalBackupShelf.LOCK) {
            List<LocalBackupShelf.Entry> records = new ArrayList<>(desktop.entries());
            records.addAll(notes.entries(ManagedBackupShelf::notesHeader));
            records.sort(Comparator.comparingLong(LocalBackupShelf.Entry::modifiedMillis).reversed()
                    .thenComparing(record -> record.name));
            return records;
        }
    }

    private LocalBackupShelf location(LocalBackupShelf.Entry entry) throws IOException {
        if (desktop.owns(entry)) return desktop;
        if (notes.owns(entry)) return notes;
        throw new IOException("Backup record belongs to another shelf");
    }

    int availableSections(LocalBackupShelf.Entry entry) throws IOException {
        LocalBackupShelf shelf = location(entry);
        // A private Notes menu admits inspection only; no note payload is read merely
        // to offer its Restore/Delete actions. Full validation occurs on explicit open.
        return shelf == notes ? shelf.checkedHeader(entry, ManagedBackupShelf::notesHeader)
                : shelf.availableSections(entry);
    }

    void remove(LocalBackupShelf.Entry entry) throws IOException { location(entry).remove(entry); }

    ManagedBackupCopy read(LocalBackupShelf.Entry entry) throws IOException {
        return read(entry, open -> {
            try (InputStream in = open.open()) {
                return ManagedBackupCopy.read(in);
            }
        }, open -> {
            try (InputStream in = open.open()) {
                return new ManagedBackupCopy(DesktopSnapshot.read(in), null);
            }
        });
    }

    ManagedBackupCopy read(LocalBackupShelf.Entry entry, LocalBackupShelf.RecordAction<ManagedBackupCopy> privateRead,
            LocalBackupShelf.RecordAction<ManagedBackupCopy> desktopRead) throws IOException {
        LocalBackupShelf shelf = location(entry);
        ManagedBackupCopy result = shelf.readRecord(entry, shelf == notes ? privateRead : desktopRead);
        if (result != null && (result.notes != null) != (shelf == notes)) {
            throw new IOException("Managed copy is in the wrong private root");
        }
        return result;
    }

    private void requireNew(String title) throws IOException {
        if (desktop.contains(title) || notes.contains(title)) throw new FileAlreadyExistsException(title);
    }

    void save(LocalBackupRequest request, DesktopSnapshot snapshot) throws IOException {
        synchronized (LocalBackupShelf.LOCK) {
            requireNew(request.documentTitle);
            desktop.save(request, snapshot);
        }
    }

    void saveNotes(LocalBackupRequest request, DesktopSnapshot snapshot, ManagedNotesBackup.Capture capture)
            throws IOException {
        if ((request.sections & DesktopSnapshot.NOTES) == 0
                || (request.sections & ~DesktopSnapshot.NOTES) != (snapshot == null ? 0 : snapshot.sections)) {
            throw new IOException("Invalid private backup scope");
        }
        // The Planner lock revision remains fenced until the exact reviewed bytes are safely
        // published. Only this app-private directory is touched; no document provider I/O.
        capture.publish((archive, owner) -> {
            owner.check();
            ManagedBackupCopy copy = new ManagedBackupCopy(snapshot, archive);
            byte[] expected = copy.encode();
            try {
                synchronized (LocalBackupShelf.LOCK) {
                    owner.check();
                    requireNew(request.documentTitle);
                    notes.saveRecord(request.documentTitle, (output, readback) -> {
                        try (OutputStream out = output.open()) {
                            if (out == null) throw new IOException("No private output");
                            out.write(expected);
                        }
                        try (InputStream in = readback.open()) {
                            if (in == null || !Arrays.equals(expected, ManagedBackupCopy.read(in).encode())) {
                                throw new IOException("Private readback mismatch");
                            }
                        }
                    }, mutation -> {
                        owner.claim();
                        mutation.run();
                    });
                }
            } finally {
                Arrays.fill(expected, (byte) 0);
            }
        });
    }
}
