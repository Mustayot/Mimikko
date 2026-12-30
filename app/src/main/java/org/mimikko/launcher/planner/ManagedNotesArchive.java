package org.mimikko.launcher.planner;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.util.Arrays;

/** Opaque ordinary Notes payload for a managed private backup. No database IDs or lock metadata. */
public final class ManagedNotesArchive {
    public static final int MAX_BYTES = NotebookArchive.MAX_BYTES;
    final NotebookArchive archive;

    ManagedNotesArchive(NotebookArchive archive) {
        this.archive = archive;
    }

    public int folders() { return archive.folders; }
    public int memos() { return archive.memos; }
    public int checklists() { return archive.checklists; }

    public byte[] encode() throws IOException { return archive.encode(); }

    /** The existing bounded MNB1 validator, not a legacy database/archive decoder. */
    public static ManagedNotesArchive decode(byte[] bytes) throws IOException {
        if (bytes == null || bytes.length > MAX_BYTES) throw new IOException("Invalid Notes payload");
        NotebookArchive archive = NotebookArchive.read(new ByteArrayInputStream(bytes));
        if (!Arrays.equals(bytes, archive.encode())) throw new IOException("Noncanonical Notes payload");
        return new ManagedNotesArchive(archive);
    }
}
